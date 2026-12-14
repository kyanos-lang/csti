# Config and auth

## Goal

Load TAXII endpoints and credentials from environment or explicit structs.

## Invariants

| Invariant | Meaning |
| :--- | :--- |
| Config | `CstiConfig` via `config_default`, `config_from_env`, `config_from_env_checked`, `config_validate` |
| Auth | `AuthConfig` via `auth_none`, `auth_basic`, `auth_bearer`, `authorization_header` |

## Environment

| Variable | Role |
| :--- | :--- |
| `CSTI_TAXII_URL` | Server base URL |
| `CSTI_API_ROOT` | API root path |
| `CSTI_COLLECTION` | Default collection id |
| `CSTI_AUTH_USER` / `CSTI_AUTH_PASS` | Basic auth |
| `CSTI_AUTH_BEARER` | Bearer token |
| `CSTI_TLS_INSECURE` | Insecure TLS (lab only) |
| `CSTI_LISTEN` | Listen hint for app-owned servers |

Prefer `config_from_env_checked` when missing required fields should fail fast
(`ERR_CONFIG`).

## Pitfalls

- Enabling `CSTI_TLS_INSECURE` outside controlled labs.
- Shipping passwords in process env without secret hygiene.
- Skipping `config_validate` before client calls.

## Related

- [TAXII client](taxii-client.md) · [Errors](errors.md)
