# csti — STIX 2.1 + TAXII 2.1 for Kyanos

Package source of truth for integrating **`csti`** (**0.1.0**): enterprise
**OASIS STIX 2.1** codec and **TAXII 2.1** client plus in-process server
`dispatch` / `CollectionStore` surface.

Aimed at Kyanos **developers**, **programmers**, and **architects** wiring
threat-intel ingest and partner share (Palantir-class CTI flows).

Pure Kya over `std::json` and `std::net::client`. Requires toolchain
**Kyanos 1.0.105**. Every fallible call returns `Result<T, CstiError>`.
Does **not** implement Ontology/Funnel mapping — applications map Indicators /
Observations into OG Ontology separately.

## What you will be able to do

- Build and round-trip STIX SDOs / SROs / SMOs and Bundles (unknown properties via raw JSON envelope).
- Call a remote TAXII 2.1 server over HTTPS (discover, collections, objects, status).
- Mount `dispatch` + in-memory `CollectionStore` behind your own HTTPS stack.
- Configure Basic/Bearer auth and env-driven endpoints.

## Contents

- [Overview and boundaries](overview.md)
- [Getting started](getting-started.md)
- [STIX codec](stix-codec.md)
- [SDO / SRO / SMO builders](sdo-sro-smo.md)
- [TAXII client](taxii-client.md)
- [TAXII server surface](taxii-server.md)
- [Config and auth](config-and-auth.md)
- [Errors](errors.md)
- [Reference cheat sheet](reference.md)

## Related reading

| Need | Go here |
| :--- | :--- |
| Package stub / pins | [../readme.md](../readme.md) |
| JSON / HTTPS primitives | Toolchain `std::json`, `std::net::client` |
| Registry catalogue | [Packages](https://kyanoslang.org/packages) |
