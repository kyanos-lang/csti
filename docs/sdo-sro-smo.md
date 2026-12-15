# SDO / SRO / SMO builders

## Goal

Construct first-class STIX domain, relationship, and meta objects without
hand-writing JSON.

## Invariants

| Invariant | Meaning |
| :--- | :--- |
| SDO | Domain objects (indicator, malware, …) |
| SRO | `relationship`, `sighting` |
| SMO | Marking / language / extension meta |
| Simple helpers | `*_simple` variants for common Indicator / Identity / Malware / Threat Actor shapes |

## SDO builders

`indicator`, `indicator_simple`, `malware`, `malware_simple`, `threat_actor`,
`threat_actor_simple`, `identity`, `identity_simple`, `attack_pattern`,
`campaign`, `intrusion_set`, `tool`, `vulnerability`, `infrastructure`,
`observed_data`, `report`, `course_of_action`, `location`, `note`, `grouping`,
`malware_analysis`, `opinion`.

```kya
import csti::indicator_simple;
import csti::serialize_object;

let ind = indicator_simple("[ipv4-addr:value = '1.2.3.4']", "malicious-activity");
let wire = serialize_object(&ind);
```

## SRO / SMO

| API | Role |
| :--- | :--- |
| `relationship` / `sighting` | Relationship objects |
| `marking_tlp` / `marking_tlp_white` | TLP marking definitions |
| `language_content` | Language content SMO |
| `extension_definition` | Extension definition SMO |

## Pitfalls

- Treating builders as a pattern DSL evaluator — patterns are opaque strings here.
- Forgetting to add objects to a Bundle before TAXII `add_objects`.
- Expecting MITRE ATT&CK IDs to be validated by builders — content packs are out of scope.

## Related

- [STIX codec](stix-codec.md) · [TAXII client](taxii-client.md)
