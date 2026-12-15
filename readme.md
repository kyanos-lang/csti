# csti

Enterprise **STIX 2.1 + TAXII 2.1** connector for Kyanos. CyberSecurity Threat
and Intelligence — pure Kya over `std::json` and `std::net::client`. Codec,
TAXII HTTPS client, and in-process `dispatch` / `CollectionStore` server
surface. Does **not** map CTI objects into your application data model.

| | |
|---|---|
| Package | **`csti` 0.1.1** |
| Requires Kyanos | **1.0.105** |
| Docs | [docs/index.md](docs/index.md) |

## Documentation

Field notes: [docs/index.md](docs/index.md) — STIX codec,
builders, TAXII client/server, config/auth, and errors.

## Usage

```toml
[dependencies.csti]
version = "0.1.1"
```

```bash
kyanos pkg add csti@0.1.1
```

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

## Verify

```bash
./scripts/build_smoke.sh       # csti_smoke_ok
./scripts/check-loopback.sh    # csti_loopback_ok
```

Non-goals (v0.1): STIX/TAXII 1.x, pattern DSL evaluator, ATT&CK content pack,
application ontology mapping, MISP/OpenCTI native connectors, OpenC2.

Catalogue: [Packages](https://kyanoslang.org/packages).
