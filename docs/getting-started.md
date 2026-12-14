# Getting started

## Goal

Depend on the package, round-trip an Indicator, and run smoke / loopback.

## Invariants

| Invariant | Meaning |
| :--- | :--- |
| Pin | Package **0.1.0** expects toolchain **Kyanos 1.0.105** |
| Import | `mod csti;` |
| Verify | `./scripts/build_smoke.sh` → `csti_smoke_ok`; `./scripts/check-loopback.sh` → `csti_loopback_ok` |

## Dependency

```toml
[dependencies.csti]
path = "../../../kpkgs/csti"
```

## First STIX round-trip

```kya
mod csti;
import csti::indicator_simple;
import csti::serialize_object;
import csti::parse_object;

fn main() {
    let ind = indicator_simple("[ipv4-addr:value = '1.2.3.4']", "malicious-activity");
    let wire = serialize_object(&ind);
    match parse_object(wire.as_str()) {
        Ok(again) => { /* again.id */ }
        Err(e) => { /* e.code, e.message */ }
    };
}
```

## In-process TAXII once

```kya
import csti::store_new;
import csti::store_add_collection;
import csti::taxii_request;
import csti::dispatch;

fn serve_once() {
    let mut store = store_new("/api1");
    store_add_collection(&mut store, "indicators", "Indicators", true, true);
    let req = taxii_request("GET", "/taxii2", "", "");
    let resp = dispatch(&mut store, &req);
    // resp.status, resp.content_type, resp.body
}
```

## Verify

```bash
cd /data/repos/kpkgs/csti
./scripts/build_smoke.sh       # csti_smoke_ok
./scripts/check-loopback.sh    # csti_loopback_ok
```

## Pitfalls

- Expecting Ontology / Funnel mapping from this package — map in the application.
- Forgetting to mount `dispatch` behind TLS; the store is protocol logic, not a full HTTPS server.
- Using STIX 1.x / TAXII 1.x payloads — out of scope for v0.1.

## Related

- [STIX codec](stix-codec.md) · [TAXII server surface](taxii-server.md) · [Errors](errors.md)
