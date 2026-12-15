# TAXII client

## Goal

Call a remote TAXII 2.1 server over HTTPS using `CstiConfig` / auth helpers.

## Invariants

| Invariant | Meaning |
| :--- | :--- |
| Transport | HTTPS via `std::net::client` |
| Media | `MEDIA_TAXII` |
| Local twins | `local_*` helpers exercise the same flows against an in-process store |

## Remote APIs

| API | Role |
| :--- | :--- |
| `discover` | TAXII discovery document |
| `get_api_root` | API root metadata |
| `list_collections` / `get_collection` | Collections |
| `get_objects` / `get_object` / `add_objects` | Object I/O |
| `get_status` | Async add status |

Parsed shapes: `Discovery`, `ApiRoot`, `Collection`, `ManifestRecord`, `Status`
(`parse_discovery`, `parse_collection`, …).

## Local (in-process) twins

`local_discover`, `local_list_collections`, `local_get_objects`,
`local_get_object`, `local_add_objects` — useful with `CollectionStore` without
leaving the process (see loopback script).

## Pitfalls

- Hitting HTTP without configuring auth when the peer requires Basic/Bearer.
- Ignoring `CstiError.http_status` / `taxii_code` on `ERR_HTTP` / `ERR_AUTH`.
- Confusing client calls with `dispatch` (server) — different direction.

## Related

- [Config and auth](config-and-auth.md) · [TAXII server surface](taxii-server.md) · [Errors](errors.md)
