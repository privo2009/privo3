"""Roblox 상품(게임패스 · 개발자 상품) 등록 · 가격 · 판매 여부 맞추기 — Open Cloud API (지시서 #51).

쓰는 법(docs/DASHBOARD_PRODUCTS.md "7. API 도구"):
    python -I tools/roblox_products.py                  비교만 — 바꿀 목록을 출력(아무것도 바꾸지 않는다)
    python -I tools/roblox_products.py --plan-out F     비교 결과를 파일 F에도 쓴다
    python -I tools/roblox_products.py --apply          비교 결과대로 만들기 · 바꾸기 → 받은 ID를 products.json에 적기 → 다시 읽어 확인
    python -I tools/roblox_products.py --apply --only bigBag,gymUnlock9   그 키만 적용

규칙
- 목록 원본: tools/products.json(가격 원본은 ShopConfig · 이름 · 설명 원본은 Strings shop.<key> en — 손으로 맞춘다).
- 바꾸는 것은 가격 · 판매 여부뿐이다. 이름 · 설명이 다르면 "참고"로만 보고한다(--sync-text를 줄 때만 바꾸고, 다시 읽기에서 이름 · 설명도 잰다).
- Roblox 텍스트 필터가 이름 · 설명을 가리면(# 만 남음) 요청은 성공해도 글이 바뀌지 않는다 — 비교 [필터] 줄 · 다시 읽기 실패로 알린다(#52).
- id가 null인 줄: 같은 이름의 상품이 이미 있으면 그 ID를 쓴다(새로 만들지 않는다 — 두 번 돌려도 하나). 없으면 만든다.
- 목록에 없는 대시보드 상품은 건드리지 않고 보고만 한다.
- 키: 환경 변수 ROBLOX_API_KEY에서만 읽고 요청 헤더 x-api-key로만 보낸다. 어디에도 출력 · 저장하지 않는다
  (오류 출력은 redact()를 지난다. 파일에 쓰는 곳은 products.json · --plan-out 두 곳뿐이고 둘 다 키를 받지 않는다).
- 429는 쉬고 다시 시도한다. 그 밖의 오류(401 · 403 · 415 · 409 ...)는 다시 시도하지 않고 멈춘다.
- 표준 라이브러리만 쓴다.
"""

from __future__ import annotations

import argparse
import json
import os
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
import uuid
from pathlib import Path

ROOT = Path(__file__).resolve().parent
PRODUCTS_FILE = ROOT / "products.json"
API = "https://apis.roblox.com"
KIND_PASS = "gamePasses"
KIND_PRODUCT = "developerProducts"
KIND_LABEL = {KIND_PASS: "game pass", KIND_PRODUCT: "developer product"}
WRITE_GAP_SEC = 0.5  # 쓰기 한도(게임패스 5/s · 개발자 상품 3/s)보다 느리게
MAX_429_RETRIES = 6


class ApiError(Exception):
    pass


def _api_key() -> str:
    key = os.environ.get("ROBLOX_API_KEY", "")
    if not key.strip():
        print("ROBLOX_API_KEY 환경 변수가 비어 있다 — 아무것도 하지 않는다.", file=sys.stderr)
        sys.exit(2)
    return key.strip()


def redact(text: str) -> str:
    key = os.environ.get("ROBLOX_API_KEY", "").strip()
    if key and key in text:
        text = text.replace(key, "[REDACTED]")
    return text


def _multipart(fields: dict) -> tuple[bytes, str]:
    boundary = "----privo3" + uuid.uuid4().hex
    parts = []
    for name, value in fields.items():
        if isinstance(value, bool):
            value = "true" if value else "false"
        parts.append(
            f"--{boundary}\r\nContent-Disposition: form-data; name=\"{name}\"\r\n\r\n{value}\r\n".encode("utf-8")
        )
    parts.append(f"--{boundary}--\r\n".encode("utf-8"))
    return b"".join(parts), f"multipart/form-data; boundary={boundary}"


def request(method: str, url: str, fields: dict | None = None, auth: bool = True):
    body = None
    headers = {"Accept": "application/json", "User-Agent": "privo3-products-tool"}
    if fields is not None:
        body, ctype = _multipart(fields)
        headers["Content-Type"] = ctype
    if auth:
        headers["x-api-key"] = _api_key()
    for attempt in range(MAX_429_RETRIES + 1):
        req = urllib.request.Request(url, data=body, method=method, headers=headers)
        try:
            with urllib.request.urlopen(req, timeout=30) as resp:
                raw = resp.read()
                return json.loads(raw) if raw else None
        except urllib.error.HTTPError as e:
            if e.code == 429 and attempt < MAX_429_RETRIES:
                wait = e.headers.get("Retry-After")
                sec = float(wait) if wait and wait.replace(".", "", 1).isdigit() else 2.0 * (attempt + 1)
                print(f"  429 — {sec:.1f}초 쉬고 다시 시도", file=sys.stderr)
                time.sleep(sec)
                continue
            detail = e.read().decode("utf-8", "replace")[:500]
            raise ApiError(redact(f"{method} {url} → HTTP {e.code}: {detail}")) from None
        except urllib.error.URLError as e:
            raise ApiError(redact(f"{method} {url} → 연결 실패: {e.reason}")) from None
    raise ApiError(f"{method} {url} → 429가 {MAX_429_RETRIES}번 이어졌다")


def find_universe(cfg: dict) -> int:
    if cfg.get("universeId"):
        return int(cfg["universeId"])
    # 공개 API — 키를 보내지 않는다
    data = request("GET", f"{API}/universes/v1/places/{int(cfg['placeId'])}/universe", auth=False)
    return int(data["universeId"])


def _list_url(kind: str, universe: int) -> str:
    if kind == KIND_PASS:
        return f"{API}/game-passes/v1/universes/{universe}/game-passes/creator"
    return f"{API}/developer-products/v2/universes/{universe}/developer-products/creator"


def _item_url(kind: str, universe: int, item_id: int | None = None) -> str:
    if kind == KIND_PASS:
        base = f"{API}/game-passes/v1/universes/{universe}/game-passes"
    else:
        base = f"{API}/developer-products/v2/universes/{universe}/developer-products"
    return base if item_id is None else f"{base}/{item_id}"


def _norm(kind: str, item: dict) -> dict:
    price_info = item.get("priceInformation") or {}
    return {
        "id": int(item["gamePassId"] if kind == KIND_PASS else item["productId"]),
        "name": item.get("name"),
        "description": item.get("description"),
        "price": price_info.get("defaultPriceInRobux"),
        "forSale": bool(item.get("isForSale")),
        "managed": bool(item.get("isManagedPricingEnabled")),
    }


def list_remote(kind: str, universe: int) -> list[dict]:
    out, token = [], None
    while True:
        q = {"pageSize": 100}
        if token:
            q["pageToken"] = token
        data = request("GET", _list_url(kind, universe) + "?" + urllib.parse.urlencode(q)) or {}
        out.extend(_norm(kind, it) for it in data.get(kind, []))
        token = data.get("nextPageToken")
        if not token:
            return out


def make_plan(cfg: dict, remote: dict, sync_text: bool) -> tuple[list[dict], list[str]]:
    """actions: {op: create|adopt|update, kind, key, id?, fields}. notes: 보고만 하는 줄."""
    actions, notes = [], []
    for kind in (KIND_PASS, KIND_PRODUCT):
        by_id = {r["id"]: r for r in remote[kind]}
        listed_ids = set()
        for e in cfg[kind]:
            key = e["key"]
            r = None
            if e.get("id"):
                r = by_id.get(int(e["id"]))
                if r is None:
                    notes.append(f"[없음] {KIND_LABEL[kind]} {key} id={e['id']} — 대시보드에 없다(손대지 않음)")
                    continue
            else:
                same = [x for x in remote[kind] if x["name"] == e["name"]]
                if len(same) > 1:
                    notes.append(f"[중복 이름] {KIND_LABEL[kind]} {key} '{e['name']}' {len(same)}개 — 고를 수 없어 멈춤")
                    actions.append({"op": "blocked", "kind": kind, "key": key})
                    continue
                if same:
                    r = same[0]
                    actions.append({"op": "adopt", "kind": kind, "key": key, "id": r["id"], "fields": {}})
                else:
                    fields = {"name": e["name"], "isForSale": e["forSale"], "isManagedPricingEnabled": False}
                    if e.get("description"):
                        fields["description"] = e["description"]
                    if e["forSale"]:
                        fields["price"] = int(e["price"])
                    actions.append({"op": "create", "kind": kind, "key": key, "fields": fields})
                    continue
            listed_ids.add(r["id"])
            fields = {}
            if r["forSale"] != e["forSale"]:
                fields["isForSale"] = e["forSale"]
            if e["forSale"] and r["price"] != e["price"]:
                fields["price"] = int(e["price"])
            if e["forSale"] and r["managed"]:
                fields["isManagedPricingEnabled"] = False
            text_diff = []
            if r["name"] != e["name"]:
                text_diff.append(("name", r["name"], e["name"]))
            if e.get("description") is not None and (r["description"] or "") != e["description"]:
                text_diff.append(("description", r["description"], e["description"]))
            for field, now, want in text_diff:
                if filtered(now):
                    notes.append(f"[필터] {KIND_LABEL[kind]} {key} {field}: 대시보드 {now!r} — Roblox 텍스트 필터가 가렸다(문구를 바꿔야 한다)")
                if sync_text:
                    fields[field] = want
                else:
                    notes.append(f"[참고 · 안 바꿈] {KIND_LABEL[kind]} {key} {field}: 대시보드 {now!r} / 목록 {want!r}")
            if fields:
                was = {"price": r["price"], "forSale": r["forSale"], "managed": r["managed"]}
                actions.append({"op": "update", "kind": kind, "key": key, "id": r["id"], "fields": fields, "was": was})
        for r in remote[kind]:
            if r["id"] not in listed_ids and not any(a.get("id") == r["id"] for a in actions):
                notes.append(f"[목록 밖] {KIND_LABEL[kind]} id={r['id']} '{r['name']}' {r['price']} R$ forSale={r['forSale']}")
    return actions, notes


def describe(a: dict) -> str:
    label = KIND_LABEL[a["kind"]]
    f = a.get("fields", {})
    if a["op"] == "create":
        return f"CREATE {label} {a['key']} '{f['name']}' price={f.get('price')} forSale={f['isForSale']}"
    if a["op"] == "adopt":
        return f"ADOPT  {label} {a['key']} — 같은 이름이 이미 있다 → id={a['id']} 사용(만들지 않음)"
    if a["op"] == "blocked":
        return f"BLOCK  {label} {a['key']}"
    was = a.get("was", {})
    parts = []
    for k, v in f.items():
        old = {"price": was.get("price"), "isForSale": was.get("forSale"), "isManagedPricingEnabled": was.get("managed")}.get(k)
        parts.append(f"{k} {old!r}→{v!r}" if old is not None else f"{k}→{v!r}")
    return f"UPDATE {label} {a['key']} id={a['id']} " + " · ".join(parts)


def save_ids(cfg: dict, ids: dict) -> None:
    changed = False
    for kind in (KIND_PASS, KIND_PRODUCT):
        for e in cfg[kind]:
            new = ids.get((kind, e["key"]))
            if new and e.get("id") != new:
                e["id"] = new
                changed = True
    if changed:
        PRODUCTS_FILE.write_text(json.dumps(cfg, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def filtered(text) -> bool:
    """Roblox 텍스트 필터가 가린 글(# 만 남음)."""
    return bool(text) and set(text.replace(" ", "")) == {"#"}


def verify(cfg: dict, remote: dict, check_text: bool = False) -> list[str]:
    bad = []
    for kind in (KIND_PASS, KIND_PRODUCT):
        by_id = {r["id"]: r for r in remote[kind]}
        for e in cfg[kind]:
            r = by_id.get(int(e["id"])) if e.get("id") else None
            if r is None:
                bad.append(f"{e['key']}: 대시보드에서 못 찾음")
                continue
            if r["forSale"] != e["forSale"]:
                bad.append(f"{e['key']}: forSale {r['forSale']} ≠ {e['forSale']}")
            if e["forSale"] and r["price"] != e["price"]:
                bad.append(f"{e['key']}: price {r['price']} ≠ {e['price']}")
            for field in ("name", "description"):
                if filtered(r[field]):
                    bad.append(f"{e['key']}: {field}가 Roblox 텍스트 필터에 가려졌다({r[field]!r}) — 문구를 바꿔야 한다")
                elif check_text and e.get(field) is not None and (r[field] or "") != e[field]:
                    bad.append(f"{e['key']}: {field} {r[field]!r} ≠ {e[field]!r}")
    return bad


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--apply", action="store_true", help="실제로 만들기 · 바꾸기")
    ap.add_argument("--only", default="", help="쉼표로 나눈 키 — 그 키의 행동만 적용")
    ap.add_argument("--sync-text", action="store_true", help="이름 · 설명 차이도 바꾼다(기본: 보고만)")
    ap.add_argument("--plan-out", default="", help="비교 결과를 이 파일에도 쓴다")
    args = ap.parse_args()
    for stream in (sys.stdout, sys.stderr):
        if hasattr(stream, "reconfigure"):
            stream.reconfigure(encoding="utf-8", errors="replace")

    _api_key()  # 비어 있으면 여기서 끝
    cfg = json.loads(PRODUCTS_FILE.read_text(encoding="utf-8"))
    try:
        universe = find_universe(cfg)
        remote = {k: list_remote(k, universe) for k in (KIND_PASS, KIND_PRODUCT)}
    except ApiError as e:
        print(f"멈춤: {e}", file=sys.stderr)
        return 1

    actions, notes = make_plan(cfg, remote, args.sync_text)
    only = {s.strip() for s in args.only.split(",") if s.strip()}
    lines = [
        f"universeId={universe} · 대시보드 게임패스 {len(remote[KIND_PASS])}개 · 개발자 상품 {len(remote[KIND_PRODUCT])}개",
        f"바꿀 목록 {len(actions)}줄" + (f" (--only {len(only)}키)" if only else ""),
    ]
    lines += ["  " + describe(a) for a in actions]
    lines.append(f"보고만 {len(notes)}줄")
    lines += ["  " + n for n in notes]
    text = "\n".join(lines)
    print(text)
    if args.plan_out:
        Path(args.plan_out).parent.mkdir(parents=True, exist_ok=True)
        Path(args.plan_out).write_text(text + "\n", encoding="utf-8")

    if not args.apply:
        return 0
    if any(a["op"] == "blocked" for a in actions):
        print("멈춤: BLOCK 줄이 있다 — 이름이 같은 상품을 정리한 뒤 다시 돌린다.", file=sys.stderr)
        return 1

    ids = {}
    try:
        for a in actions:
            if only and a["key"] not in only:
                continue
            if a["op"] == "adopt":
                ids[(a["kind"], a["key"])] = a["id"]
                continue
            if a["op"] == "create":
                made = request("POST", _item_url(a["kind"], universe), a["fields"])
                new_id = _norm(a["kind"], made)["id"]
                ids[(a["kind"], a["key"])] = new_id
                print(f"  만들었다 {a['key']} → id={new_id}")
                save_ids(cfg, ids)  # 하나 만들 때마다 적는다 — 도중에 멈춰도 다시 돌리면 ADOPT
            elif a["op"] == "update":
                request("PATCH", _item_url(a["kind"], universe, a["id"]), a["fields"])
                print(f"  바꿨다 {a['key']} id={a['id']}")
            time.sleep(WRITE_GAP_SEC)
    except ApiError as e:
        save_ids(cfg, ids)
        print(f"멈춤: {e}", file=sys.stderr)
        return 1
    save_ids(cfg, ids)

    try:
        remote = {k: list_remote(k, universe) for k in (KIND_PASS, KIND_PRODUCT)}
    except ApiError as e:
        print(f"다시 읽기 실패: {e}", file=sys.stderr)
        return 1
    bad = verify(cfg, remote, args.sync_text)
    what = "가격 · 판매 여부 · ID" + (" · 이름 · 설명" if args.sync_text else "")
    print("다시 읽기 확인: " + (f"목록 파일과 같다({what})" if not bad else f"다른 곳 {len(bad)}"))
    for b in bad:
        print("  " + b)
    return 0 if not bad else 1


if __name__ == "__main__":
    sys.exit(main())
