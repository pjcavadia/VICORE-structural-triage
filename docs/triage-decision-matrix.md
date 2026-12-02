# VICORE Triage Decision Matrix — v0.1 (draft)

> **Status: initial proposal for expert review.** The thresholds and rules below have not been validated in the field. They will be reviewed by structural pathology experts and tested in the Q3 blind validation (Dec 2027 – Feb 2028). Do not use this matrix as the sole basis for safety decisions.
>
> **Citation convention:** author–date citations refer to Section 7. Items marked **†** are the author's own proposal, with no external source.

## 1. Purpose

This document describes the deterministic logic of Layer 3 of VICORE: how a crack-width measurement from the calibrated photo and the answers to a guided questionnaire are combined into a **probable cause**, a **risk level** (Green, Yellow or Red) and a **neutral recommended action**. Every output must be traceable to a written rule in this document †.

Crack evaluation needs both the crack and its cause: cracks may affect appearance only or indicate significant structural distress or lack of durability, and a lasting repair must address the cause (ACI Committee 224, 2007). The questionnaire exists to supply that context †.

## 2. Risk levels and who acts

The three colour levels mirror the three postings of the ATC-20 post-earthquake safety evaluation: INSPECTED, RESTRICTED USE and UNSAFE (Applied Technology Council, 2005). VICORE results are not official postings †. Each level also tells the user **who should act** †, because most of the people using VICORE live in or build these homes themselves:

| Level | Meaning † | Who acts † | General action † |
|---|---|---|---|
| 🟢 **Green — Preventive maintenance** | Damage appears non-structural or minor; no signs of active deterioration | **1. The family** (monitoring, leaks, drainage, ventilation) or **2. a maestro de obra** (non-structural repairs such as finishes, sealing or repointing) | Document, monitor, carry out basic maintenance |
| 🟡 **Yellow — Professional evaluation / strengthening** | Damage may affect durability or capacity, or its cause is unclear | **3. A structural engineer**; any strengthening is carried out by a maestro de obra under the engineer's design and supervision | Evaluation by a qualified structural engineer before repair or strengthening (ACI Committee 364, 2019); avoid adding loads |
| 🔴 **Red — Immediate evacuation** | Signs of possible loss of capacity or instability | **4. Leave the house**; a licensed structural engineer decides between strengthening and demolition | Leave the area, keep others away, contact civil protection and a licensed structural engineer; temporary shoring only by qualified personnel |

VICORE never recommends demolition by itself: that decision requires an engineer's assessment on site †.

## 3. Safety rules applied before the matrix

These rules override every row of the matrix. All are the author's proposal † unless a citation is given.

1. **Immediate Red flags †.** Any of the following yields Red regardless of crack width: X-shaped cracking in columns or walls; crushed concrete or masonry, or buckled bars; visible tilt or out-of-plumb elements, or marked sagging; partial collapse or falling debris. These criteria will be checked against the ATC-20-1 field manual (Applied Technology Council, 2005) and FEMA 306 component damage guides (Applied Technology Council, 1998) during expert review.
2. **Conservative default †.** If image quality is low, the card is not detected, or answers conflict, the engine assigns the higher possible level.
3. **Progression raises the level †.** A new or growing crack raises the level by one step.
4. **Corrosion is judged on its own signs.** Surface crack width at service loads is not clearly correlated with reinforcement corrosion (ACI 318-08 Commentary R10.6.4, as cited in ASCC, 2011). Rust staining, cracking along bars and exposed bars are therefore evaluated directly, not inferred from width †.
5. **Railway or traffic vibration is context, not a diagnosis.** Railway-induced ground vibration is generally far too low to cause structural or cosmetic damage to buildings (Thompson et al., 2019); cracks near tracks are diagnosed by their actual cause †.
6. **Coastal exposure tightens the Green limit.** For reinforced concrete under seawater spray, the guide value of reasonable crack width is 0.15 mm, against 0.30 mm for humid air or soil and 0.41 mm for dry air (ACI Committee 224, 2001, Table 4.1). VICORE therefore lowers the Green upper limit for RC from 0.2 mm to 0.15 mm in coastal exposure, and treats any coastal case with corrosion signs as at least Yellow †.

## 4. Crack width bands

Bands in v0.1 †: **< 0.2 mm**, **0.2 – 1.0 mm**, **1.0 – 3.0 mm**, **> 3.0 mm**. They match the comparator printed on the VICORE scale card.

Basis:
- **Reinforced concrete.** ACI 224R-01 Table 4.1 gives reasonable crack widths under service loads between 0.10 and 0.41 mm depending on exposure (ACI Committee 224, 2001). These are design and durability guide values, not damage classes, and ACI notes that with time a significant portion of cracks can exceed them (ACI, n.d.). The 0.2 mm lower band sits inside that range and is an author's choice †.
- **Masonry.** BRE Digest 251 classifies visible damage in low-rise buildings by ease of repair: category 0 below about 0.1 mm, category 1 up to 1 mm, category 2 up to 5 mm, category 3 from 5 to 15 mm, category 4 from 15 to 25 mm, and category 5 above 25 mm, the last implying stability issues (Driscoll, 1995). That classification was developed for damage from foundation movement, not earthquakes. VICORE deliberately uses tighter masonry thresholds (Red above 3 mm) because it targets seismic regions †.

## 5. Decision matrix (initial)

The levels and thresholds in this table are the author's proposal †. Repair methods are generic, with sources in the right-hand column.

| Structural element | Crack width (mm) | Associated symptoms | Risk level † | Who acts † | Recommended action (neutral) | Source of action |
|---|---|---|---|---|---|---|
| RC column | < 0.2 (< 0.15 coastal) | Fine surface cracks, no corrosion signs | 🟢 Green | Family | Record with photo and date; repeat periodically †; protect surface from moisture | † |
| RC column | 0.2 – 1.0 | Crack along bar line, rust staining | 🟡 Yellow | Engineer | Professional evaluation of corrosion and cover; repair typically involves removing damaged concrete, cleaning and protecting the steel, and patching with repair mortar | ACI Committee 546 (2023) |
| RC column | Any | Horizontal or diagonal crack, or crack at beam-column joint | 🟡 Yellow (🔴 Red if > 1.0 mm or progressing) | Engineer (leave the area if Red) | Structural evaluation of capacity; strengthening only under a design | ACI Committee 364 (2019) |
| RC column | Any | Spalling with exposed, corroded bars and visible section loss | 🔴 Red | Leave; engineer decides | Evacuate the surroundings; temporary shoring by qualified personnel; professional repair design | † |
| RC beam | < 0.2 (< 0.15 coastal) | Fine vertical cracks near mid-span, no deflection | 🟢 Green | Family | Monitor; check for overload or water leaks above | † |
| RC beam | 0.2 – 1.0 | Vertical flexural cracks at mid-span, or longitudinal cracks with rust stains | 🟡 Yellow | Engineer | Professional evaluation; reduce loads; if corrosion is confirmed, repair as for columns | ACI Committee 546 (2023) |
| RC beam | > 0.2 | Diagonal cracks near supports (possible shear cracking) | 🔴 Red if > 1.0 mm or with deflection; otherwise 🟡 Yellow | Engineer (leave the area if Red) | Do not load; shore if Red; structural evaluation and strengthening design | ACI Committee 364 (2019) |
| RC slab | < 0.2 (< 0.15 coastal) | Random map cracking, no deflection, no leaks | 🟢 Green | Family; maestro de obra for sealing | Monitor; seal surface against water ingress | ACI Committee 224 (2007) |
| RC slab | 0.2 – 1.0 | Cracks with dampness, efflorescence or rust stains on the underside | 🟡 Yellow | Engineer | Find and stop the water source; professional evaluation of corrosion | ACI Committee 228 (2023) |
| RC slab | > 1.0 | Visible sagging, spalling of the underside, exposed bars | 🔴 Red | Leave; engineer decides | Clear the area below; temporary shoring; professional repair design | † |
| Confined masonry wall | < 1.0 | Fine cracks in plaster or along joints; tie-columns intact | 🟢 Green | Family monitors; maestro de obra repairs finishes | Monitor; repair finishes; control moisture | Driscoll (1995), cat. 1 |
| Confined masonry wall | 1.0 – 3.0 | Diagonal (stair-step) cracks in the panel; tie-columns and bond beams intact | 🟡 Yellow | Engineer; maestro de obra executes under supervision | Professional evaluation; possible crack repair and wall strengthening with welded wire mesh and mortar overlay, under design | Tipacti & Rivas (2025) |
| Confined masonry wall | > 3.0, or any width with the listed symptoms | X-shaped cracking, cracks entering tie-columns, displaced units | 🔴 Red | Leave; engineer decides | Evacuate; temporary shoring; structural evaluation | † |
| Unreinforced masonry wall | < 1.0 | Fine vertical or stair-step cracks; wall plumb | 🟡 Yellow | Engineer | Professional evaluation even for minor cracking, given the higher seismic vulnerability of URM | Yekrangnia (2023) |
| Unreinforced masonry wall | ≥ 1.0 | Cracks at corners or wall intersections, separation between walls, out-of-plane bulging | 🔴 Red | Leave; engineer decides | Evacuate; temporary bracing by qualified personnel; strengthening design | † |
| RC element (inland) | Any | Rust staining or cracking along bars with no coastal exposure (possible carbonation-induced corrosion) | 🟡 Yellow | Engineer | Professional evaluation of cover depth and corrosion extent; repair as for coastal corrosion | ACI Committee 222 (2019); ACI Committee 546 (2023) |
| Masonry wall | Any | Damp band and efflorescence at wall base, crumbling units or mortar (possible rising damp with salts) | 🟢 Green if surface only; 🟡 Yellow if units or mortar are losing section | Family or maestro de obra (drainage); engineer if material loss | Identify water source; improve drainage; professional evaluation if material loss | Delgado et al. (2016) |
| Any element | No crack | Dampness or salt efflorescence only | 🟢 Green (🟡 Yellow if coastal with rust stains) | Family; maestro de obra for drainage works | Identify and stop the moisture source; improve drainage and ventilation | ACI Committee 228 (2023) |

Materials are specified by performance class, never by product: for example, cement-based repair mortar class R3 or R4 per EN 1504-3, whose classes set minimum compressive strength (R3 ≥ 25 MPa, R4 ≥ 45 MPa) and adhesive bond (CEN, 2005) †.

Crack repair techniques that the engineer may consider include routing and sealing, stitching, additional reinforcement, drilling and plugging, gravity filling, grouting and drypacking (ACI Committee 224, 2007). VICORE does not prescribe them; it only points to professional evaluation †.

## 6. Decision flow †

```mermaid
flowchart TD
    S["Start inspection"] --> Q0{"Immediate Red flags?<br/>X-cracks, crushing, buckled bars,<br/>tilt, sagging, partial collapse"}
    Q0 -- "Yes" --> R["🔴 RED<br/>Leave the house; call civil protection.<br/>An engineer decides: strengthen or demolish"]
    Q0 -- "No" --> C{"Scale card detected<br/>and image quality OK?"}
    C -- "No" --> C2["Retake photo"]
    C2 --> C3{"Still not OK?"}
    C3 -- "Yes" --> Y["🟡 YELLOW<br/>Structural engineer:<br/>evaluation before any repair"]
    C3 -- "No" --> M
    C -- "Yes" --> M["Measure crack width (mm)<br/>and orientation"]
    M --> QE["Questionnaire:<br/>element, material, environment,<br/>progression"]
    QE --> T["Look up base level<br/>in the decision matrix"]
    T --> P{"Crack new<br/>or growing?"}
    P -- "Yes" --> UP["Raise one level"]
    P -- "No" --> E
    UP --> E{"Coastal environment<br/>with corrosion signs?"}
    E -- "Yes" --> MIN["Level at least Yellow"]
    E -- "No" --> F
    MIN --> F{"Final level"}
    F -- "Green" --> G["🟢 GREEN<br/>Family or maestro de obra:<br/>maintenance and monitoring"]
    F -- "Yellow" --> Y
    F -- "Red" --> R
```

## 7. References

- ACI — American Concrete Institute. (n.d.). *Technical questions: crack widths in reinforced concrete* (FAQ 906). Retrieved December 2026 from https://www.concrete.org/tools/frequentlyaskedquestions.aspx?faqid=906
- ACI Committee 222. (2019). *Guide to Protection of Reinforcing Steel in Concrete against Corrosion* (ACI 222R-19). American Concrete Institute. https://www.concrete.org/publications/internationalconcreteabstractsportal/m/details/id/51716841
- ACI Committee 224. (2001). *Control of Cracking in Concrete Structures* (ACI 224R-01). American Concrete Institute. https://www.concrete.org/publications/internationalconcreteabstractsportal/m/details/id/10632
- ACI Committee 224. (2007). *Causes, Evaluation, and Repair of Cracks in Concrete Structures* (ACI 224.1R-07). American Concrete Institute. https://www.concrete.org/publications/internationalconcreteabstractsportal/m/details/id/18555
- ACI Committee 228. (2023). *Visual Condition Survey of Concrete—Guide* (ACI PRC-228.4-23). American Concrete Institute. https://www.concrete.org/Portals/0/Files/PDF/Previews/228.4-23_preview.pdf
- ACI Committee 364. (2019). *Guide for Assessment of Concrete Structures before Rehabilitation* (ACI 364.1R-19). American Concrete Institute. https://www.concrete.org/publications/internationalconcreteabstractsportal/m/details/id/51716822
- ACI Committee 546. (2023). *Concrete Repair—Guide* (ACI PRC-546-23). American Concrete Institute.
- Applied Technology Council. (1998). *Evaluation of Earthquake Damaged Concrete and Masonry Wall Buildings: Basic Procedures Manual* (FEMA 306). Federal Emergency Management Agency. https://www.atcouncil.org/files/FEMA306.pdf
- Applied Technology Council. (2005). *Field Manual: Postearthquake Safety Evaluation of Buildings* (ATC-20-1, 2nd ed.). Applied Technology Council. https://store.atcouncil.org/products/field-manual-postearthquake-safety-evaluation-of-buildings-2nd-edition
- ASCC — American Society of Concrete Contractors. (2011). *Cracks in Structural Concrete* (Position Statement #33). https://ascconline.org/Portals/ASCC/Files/Position%20Statements/PS-33_CracksInStructuralConcrete_09-11_Web_SC.pdf
- CEN. (2005). *EN 1504-3: Products and systems for the protection and repair of concrete structures — Part 3: Structural and non-structural repair*. European Committee for Standardization.
- Delgado, J. M. P. Q., Guimarães, A. S., de Freitas, V. P., Antepara, I., Kočí, V., & Černý, R. (2016). Salt damage and rising damp treatment in building structures. *Advances in Materials Science and Engineering*, 2016, 1280894. https://doi.org/10.1155/2016/1280894
- Driscoll, R. (1995). *Assessment of Damage in Low-Rise Buildings, with Particular Reference to Progressive Foundation Movement* (BRE Digest 251, rev. ed.). Building Research Establishment. https://bregroup.com/store/bookshop/assessment-of-damage-in-low-rise-buildings-progressive-foundation-movement-revised-1995-dg-251
- Thompson, D. J., Kouroussis, G., & Ntotsios, E. (2019). Modelling, simulation and evaluation of ground vibration caused by rail vehicles. *Vehicle System Dynamics*, 57(7), 936–983. https://doi.org/10.1080/00423114.2019.1602274
- Tipacti, D., & Rivas, G. Y. (2025). Seismic vulnerability analysis using qualitative and quantitative methods and structural strengthening proposal for self-built dwellings in Latin American informal settlements. In *Proceedings of the International Conference on Civil, Structural and Transportation Engineering (ICCSTE 2025)*, Paper 324. Avestia Publishing. https://doi.org/10.11159/iccste25.324
- Yekrangnia, M. (2023). Seismic vulnerability assessment of masonry residential buildings in the older parts of Tehran through fragility curves and basic RVS scores. *Buildings*, 13(2), 302. https://doi.org/10.3390/buildings13020302

## 8. Open questions for reviewers

1. Are the width bands appropriate for confined masonry built with hollow clay units common in the region?
2. Should unreinforced masonry in high-seismic zones default to Yellow even without visible damage?
3. What monitoring interval should Green results recommend?
4. Which questionnaire items most reduce critical false negatives?

Please send comments through a GitHub issue. See [CONTRIBUTING.md](../CONTRIBUTING.md).
