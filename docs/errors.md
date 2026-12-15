# Errors

## Goal

Interpret `CstiError` from parse, transport, auth, and TAXII status failures.

## Invariants

| Invariant | Meaning |
| :--- | :--- |
| Shape | `CstiError { code, message, http_status, taxii_code }` |
| Describe | `describe(&e)` → `csti:<kind>` style summary |
| Result | Fallible APIs return `Result<T, CstiError>` |

## Codes

| `code` | Constant | Meaning |
| ---: | :--- | :--- |
| 1 | `ERR_PARSE` | Malformed STIX/TAXII JSON |
| 2 | `ERR_IO` | Transport failure |
| 3 | `ERR_CONFIG` | Bad env / config |
| 4 | `ERR_ARG` | Caller argument |
| 5 | `ERR_AUTH` | Authentication required / failed (often HTTP 401) |
| 6 | `ERR_HTTP` | Non-success HTTP/TAXII status |
| 7 | `ERR_NOT_FOUND` | Missing collection / object / status (often HTTP 404) |

Helpers: `err_parse`, `err_io`, `err_config`, `err_arg`, `err_auth`, `err_http`,
`err_not_found`.

## Pitfalls

- Matching only on `message` — prefer `code`, and for HTTP paths also
  `http_status` / `taxii_code`.
- Treating parse errors as transport failures (wrong remediation).

## Related

- [Getting started](getting-started.md) · [TAXII client](taxii-client.md)
