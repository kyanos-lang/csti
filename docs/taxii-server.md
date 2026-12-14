# TAXII server surface

## Goal

Serve TAXII 2.1 protocol responses from an in-memory `CollectionStore` via
`dispatch` — mount behind your own HTTPS stack.

## Invariants

| Invariant | Meaning |
| :--- | :--- |
| Store | `store_new(api_root)` + `store_add_collection` |
| Request | `taxii_request(method, path, query, body)` → `TaxiiRequest` |
| Response | `TaxiiResponse { status, content_type, body }` |
| Auth | Optional `store_set_auth` |

## How to

```kya
import csti::store_new;
import csti::store_add_collection;
import csti::taxii_request;
import csti::dispatch;

let mut store = store_new("/api1");
store_add_collection(&mut store, "indicators", "Indicators", true, true);
let req = taxii_request("GET", "/taxii2", "", "");
let resp = dispatch(&mut store, &req);
```

`store_add_collection` flags control can-read / can-write style permissions for
the collection entry.

## Pitfalls

- Expecting `dispatch` to bind a TCP port — you supply TLS/HTTP.
- Leaving the store unauthenticated on a public listener.
- Mixing remote `taxii_client` URLs with local store paths carelessly in tests.

## Related

- [TAXII client](taxii-client.md) · [Config and auth](config-and-auth.md) · [Getting started](getting-started.md)
