# Field protocol and clinical record (draft)

> **Status: pre-launch.** No visit has taken place and the record has no data. This protocol is a plan that still needs the approval of the author's supervisors. The author's position is that no ethics committee review applies, because the work is training for maestros de obra and families and the community is not the object of study †; the supervisors and the university confirm this. Items marked **†** are the author's own proposal; author and year citations refer to the end of the page.

The target of the field work is 300 or more pathology records and 3,000 or more labelled photos. These are targets, not results. The sampling logic is in [field-sampling-plan.md](field-sampling-plan.md). The record has one row per element and symptom, and the empty header is in [`data/clinical-record-template.csv`](../data/clinical-record-template.csv).

## 1. Before the visit

- **Consent.** The owner or resident signs a consent form in Spanish before any photo is taken. It says that taking part is voluntary, that photos will not show faces, house numbers or GPS location, that anonymised photos and records will be published openly under CC BY 4.0, and that the owner can withdraw at any time †. The form is not drafted yet.
- **Maestros de obra** take part in the visit and in wording the questions; they are credited in the dataset †.
- **Card.** The scale card is printed at 100 % scale. A ruler held against the printed card confirms the size before use.

## 2. At the house

1. Record the house and element fields, using the same value codes as [`matrix.yaml`](../rules/co-nsr10/matrix.yaml) so that the engine can run on the record later.
2. Place the card flat against the wall, beside the mark and in the same plane. Hold the camera square to the wall. Take one wide photo that shows the element and one close photo with the card. Avoid flash glare and shadows that cross the mark †.
3. Read the width with the printed comparator. In Q1 there is no app, so the photo width is read by hand at the office, as a second measurement. Where a crack gauge is available, record its reading as well; paired readings allow the error of the card method to be estimated †.
4. Ask the questions as written in the matrix. "I do not know" is recorded as `unknown`.
5. If any immediate danger sign is present, stop the study and refer the household to the local risk-management office. The referral is recorded without personal data †.

## 3. At the office

- A structural pathology expert labels the case, naming the agents involved and a level, **without seeing the engine result** †.
- The engine result is added only after the expert label is closed. Agreement and critical false negatives are computed from both.
- Photo files have their EXIF data removed before storage. A table that links record codes to addresses is kept privately by the author and is never published †.

## 4. Data dictionary

| Field | Group | Meaning | Allowed values |
|---|---|---|---|
| `record_id` | Identification and consent | Unique code of the record | text, assigned by the team |
| `house_id` | Identification and consent | Code of the house; all records of one house share it | text, assigned by the team |
| `visit_date` | Identification and consent | Date of the visit | YYYY-MM-DD |
| `consent_form_signed` | Identification and consent | Written consent signed before any photo | yes, no |
| `consent_open_publication` | Identification and consent | Owner accepts anonymised publication under CC BY 4.0 | yes, no |
| `municipality` | Location | Municipality, without street or house number | text |
| `setting` | Location | Urban or rural setting | urban, rural |
| `coastal_exposure` | Location | Same coding as question q_coast in matrix.yaml | coastal, inland, unknown |
| `seismic_hazard_zone` | Location | Zone from NSR-10 Appendix A-4 for the municipality | low, intermediate, high, unknown |
| `construction_system` | House | Main building system | confined_masonry, unconfined_masonry, reinforced_concrete, timber_and_nails, mixed, other |
| `storeys` | House | Same coding as q_storeys | one, two, three_or_more |
| `built_in_stages` | House | House was extended over time | yes, no, unknown |
| `columns_present` | House | Same coding as q_columns | all, some, none, unknown |
| `tie_beam` | House | Same coding as q_tiebeam | continuous, partial, none, unknown |
| `soil_behind_wall` | House | Same coding as q_soil_behind | none, up_to_waist, above_waist, unknown |
| `soil_level_difference_m` | House | Height of retained soil above the floor, measured when a wall retains soil | number in metres, empty if none |
| `element_type` | Element and symptom | Same coding as q_element | wall_load_bearing, wall_divisory, column, beam, slab, timber_structure |
| `symptom_class` | Element and symptom | Layer 1 class as judged by the field team | fissure, crack, damp_salt, rust_spalling |
| `width_mm_card` | Element and symptom | Width read from the photo with the card, at the office | number in mm, empty if not measurable |
| `width_mm_comparator` | Element and symptom | Width read in the field with the printed comparator | number in mm, empty if not measurable |
| `width_mm_reference` | Element and symptom | Optional gauge reading, used to estimate the error of the card | number in mm |
| `pattern` | Element and symptom | Same coding as q_pattern | vertical, horizontal, diagonal, stair_step, map_or_craze, along_bar, at_opening_corner, at_wall_junction, at_beam_column_joint, unknown |
| `progression` | Element and symptom | Same coding as q_progression | new_or_growing, stable, unknown |
| `settlement_signs` | Element and symptom | Same coding as q_settlement_signs | none_seen, seen, unknown |
| `load_added` | Element and symptom | Same coding as q_load_added | none, extra_storey, roof_tank, heavy_storage, unknown |
| `wall_movement` | Element and symptom | Same coding as q_wall_movement | none_seen, seen, unknown |
| `immediate_signs` | Element and symptom | Same coding as q_immediate_signs; several values separated by semicolons | x_cracks, crushed_or_bent, leaning_or_sagging, falling_pieces, tiecolumn_cracks_or_shifted_units, none |
| `water_source` | Element and symptom | Same coding as q_water_source | tank_or_pipe, downspout_or_roof_edge, rain_on_wall, ground_moisture, none_found, unknown |
| `damp_pattern` | Element and symptom | Same coding as q_damp_pattern | base_band, upper_wall_or_ceiling, around_pipe_or_tank, scattered |
| `material_loss` | Element and symptom | Same coding as q_material_loss | none_seen, seen, unknown |
| `rebar` | Element and symptom | Same coding as q_rebar | stains_only, visible_surface_rust, visible_thin_or_flaking, unknown |
| `photo_wide` | Photos | File name of the wide photo | text |
| `photo_close_card` | Photos | File name of the close-up with the card | text |
| `photo_extra` | Photos | Other file names, separated by semicolons | text |
| `expert_id` | Blind expert label | Code of the expert; the name is not stored here | text |
| `expert_agents` | Blind expert label | Pathology agents the expert finds involved, separated by semicolons | mechanical_geotechnical, seismic_unconfined, chemical_coastal, hydraulic_climatic |
| `expert_level` | Blind expert label | Level the expert assigns, without seeing the engine result | 1, 2, 3, 4 |
| `expert_cause_notes` | Blind expert label | Short free text on the probable cause | text |
| `engine_level` | Engine result | Level from the rules, filled after the expert label is closed | 1, 2, 3, 4 |
| `engine_agents` | Engine result | Agents of the matching rules | as expert_agents |
| `engine_rules` | Engine result | Identifiers of the matching rules, separated by semicolons | text |
| `coverage_gap` | Engine result | No rule matched | yes, no |
| `agreement` | Engine result | Engine level equals expert level | yes, no |
| `critical_false_negative` | Engine result | Expert level 3 or 4 and engine level 1 or 2 | yes, no |
| `field_referral` | Follow-up | A Level 4 case was referred to local risk management | yes, no, not_applicable |
| `field_referral_notes` | Follow-up | Date and office of the referral; no personal data | text |
| `retrofit_pilot` | Follow-up | House is part of a supervised retrofit pilot | yes, no |
| `notes` | Follow-up | Other observations | text |

## 5. Limits of the protocol

The width read from a photo depends on the card lying flat and on image resolution; its error is not known and is one of the quantities the field work aims to estimate. Records come from houses that agree to be visited, which may differ from the housing stock in general. The expert label is a judgement, not a measurement, so agreement between two experts on a subset will be reported when more than one expert takes part †.

## 6. References

- ACI Committee 364. (2019). *Guide for Assessment of Concrete Structures before Rehabilitation* (ACI 364.1R-19). American Concrete Institute. https://www.concrete.org/publications/internationalconcreteabstractsportal/m/details/id/51716822
- AIS — Asociación Colombiana de Ingeniería Sísmica. (2010). *Reglamento colombiano de construcción sismo resistente NSR-10: Título E, Casas de uno y dos pisos*. https://www.idrd.gov.co/sites/default/files/documentos/Construcciones/5titulo-e-nsr-100.pdf
