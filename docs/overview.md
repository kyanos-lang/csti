# Overview and boundaries

## Goal

Use one package for STIX object codec and TAXII transport without inventing a
parallel CTI stack in tip std or in Ontology.

## Invariants

| Invariant | Meaning |
| :--- | :--- |
| Specs | OASIS STIX 2.1 + TAXII 2.1 |
| Media types | `application/stix+json;version=2.1`, `application/taxii+json;version=2.1` |
| Typed errors | `Result<T, CstiError>` on fallible calls |
| Pure Kya | Built on `std::json` and `std::net::client` |
| No Ontology | Apps map CTI objects into OG Ontology / Funnel themselves |

## Topology

```text
Partner TAXII / MISP-class share (HTTPS)
        ^
        |  taxii_client (discover / collections / objects)
        |
Your Kyanos service  -- csti STIX codec --  Bundles / Indicators / …
        |
        +-- CollectionStore + dispatch  (mount behind your HTTPS)
```

## When to use

- Ingesting or emitting STIX 2.1 JSON.
- Talking to a TAXII 2.1 API root / collection.
- Standing up a minimal TAXII protocol surface in-process for tests or partner share.

## Non-goals (v0.1)

STIX 1.x / TAXII 1.x; pattern DSL evaluator; MITRE ATT&CK content pack;
Ontology mapping; MISP/OpenCTI native connectors; OpenC2.

## Related

- [Getting started](getting-started.md) · [STIX codec](stix-codec.md) · [TAXII client](taxii-client.md)
