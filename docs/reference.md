# Reference cheat sheet

## Package

| Field | Value |
| :--- | :--- |
| Import name | `csti` |
| Source | [github.com/kyanos-lang/csti](https://github.com/kyanos-lang/csti) |
| Version | **0.1.1** (`version()`) |
| Toolchain | **Kyanos 1.0.105** |
| Entry | `src/lib.kya` |

## Public exports (summary)

| Area | Symbols |
| :--- | :--- |
| Codec | `StixObject`, `parse_object`, `serialize_object`, `object_*`, `object_with_extra`, `parse_stix` |
| Bundle | `Bundle`, `bundle_new`, `bundle_add`, `parse_bundle`, `serialize_bundle`, envelope helpers |
| SDO / SRO / SMO | builders listed in [sdo-sro-smo](sdo-sro-smo.md) |
| IDs / types | `new_id`, `id_*`, `MEDIA_*`, `SPEC_VERSION_21`, `TYPE_*`, `is_sdo` / `is_sro` / `is_smo` |
| TAXII client | `discover`, `get_api_root`, `list_collections`, `get_collection`, `get_objects`, `get_object`, `add_objects`, `get_status`, `local_*` |
| TAXII server | `CollectionStore`, `store_*`, `dispatch`, `taxii_request`, `TaxiiRequest`, `TaxiiResponse` |
| Config / auth | `CstiConfig`, `config_*`, `AuthConfig`, `auth_*`, `authorization_header` |
| Errors | `CstiError`, `describe`, `err_*`, `ERR_*` |

## Verify

| Script | Marker |
| :--- | :--- |
| `scripts/build_smoke.sh` | `csti_smoke_ok` |
| `scripts/check-loopback.sh` | `csti_loopback_ok` |

## Related docs in this tree

[Index](index.md) · [Overview](overview.md) · [Getting started](getting-started.md) ·
[STIX codec](stix-codec.md) · [SDO/SRO/SMO](sdo-sro-smo.md) · [TAXII client](taxii-client.md) ·
[TAXII server](taxii-server.md) · [Config and auth](config-and-auth.md) · [Errors](errors.md)
