# STIX codec

## Goal

Parse and serialise STIX 2.1 objects and bundles with unknown-property
round-trip via a raw JSON envelope.

## Invariants

| Invariant | Meaning |
| :--- | :--- |
| Core type | `StixObject` |
| Spec version | `SPEC_VERSION_21` |
| Media | `MEDIA_STIX` |
| IDs | `new_id`, `id_valid`, `id_type_prefix`, `id_check_type` |
| Extras | `object_with_extra` / `parse_stix` preserve unknown properties |

## Objects

```kya
import csti::parse_object;
import csti::serialize_object;
import csti::object_get_string;
import csti::object_has;

let obj = parse_object(wire)?;
let again = serialize_object(&obj);
```

| API | Role |
| :--- | :--- |
| `parse_object` / `serialize_object` | Single STIX object |
| `object_get_string` / `object_has` | Field access helpers |
| `object_with_extra` / `parse_stix` | Envelope / unknown-property path |

## Bundles and envelopes

| API | Role |
| :--- | :--- |
| `bundle_new` / `bundle_add` | Build a `Bundle` |
| `parse_bundle` / `serialize_bundle` | Bundle codec |
| `parse_envelope_objects` / `serialize_envelope` | TAXII envelope object lists |

## Kind helpers

`is_sdo` / `is_sro` / `is_smo` classify by type string. Constants such as
`TYPE_INDICATOR`, `TYPE_MALWARE`, `TYPE_RELATIONSHIP` are exported for
comparisons.

## Pitfalls

- Hand-editing `id` strings without `new_id` / `id_valid`.
- Dropping unknown properties by round-tripping through a too-narrow builder — use the extra/envelope path when needed.
- Assuming parse success implies semantic ATT&CK validity — this is a codec, not a content pack.

## Related

- [SDO / SRO / SMO builders](sdo-sro-smo.md) · [Errors](errors.md)
