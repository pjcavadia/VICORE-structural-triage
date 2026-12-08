# VICORE Triage Decision Matrix, v0.1 (draft)

> **Status: pre-launch, unreviewed proposal.** VICORE has no active users and no validated results yet. Every level and threshold below is the author's proposal and has not been checked in the field. The matrix will go to structural pathology experts for review and to the blind validation planned for Q3 of the fellowship year (December 2027 to February 2028). Do not use it as the sole basis for a safety decision.
>
> **Citation convention.** Author and year citations refer to Section 12. Items marked **†** are the author's own proposal, with no external source. The rules themselves live in [`rules/co-nsr10/matrix.yaml`](../rules/co-nsr10/matrix.yaml); the tables in Section 6 are generated from that file.

## 1. Purpose and changes since the preliminary table

The matrix turns a photo, a crack width and a few quick questions into one of four levels of action. Crack evaluation needs both the mark and its cause: cracks may affect appearance only or may point to structural distress or lack of durability, and a lasting repair has to address the cause (ACI Committee 224, 2007). The questions exist to supply that cause †.

The preliminary table had three colours and 18 table rows. This version replaces them with four levels, four pathology agents and 37 rules that a program can read. The main changes:

- Level 4 (leave the house) is separate from Level 3 (engineer must inspect).
- The 18 rows became rules with identifiers, a stated reason and a trace to their origin. Section 7 maps each old row to its rules and lists where the new rules differ.
- A wall that retains the neighbour's higher soil or fill is treated as a retaining wall, never as simple damp or as an ordinary divisory wall.
- A fissure (a surface mark) is told apart from a structural crack before any rule runs.
- Country values (width bands, clause numbers, seismic zones) moved to a profile file, so another country can be added without touching the rules.

## 2. Levels and who acts

The four levels follow the three postings of the ATC-20 post-earthquake evaluation by analogy: INSPECTED, RESTRICTED USE and UNSAFE (Applied Technology Council, 2005). Levels 1 and 2 correspond to INSPECTED, Level 3 to RESTRICTED USE and Level 4 to UNSAFE. VICORE results are not official postings †. Each level also names who acts †, because many users live in these houses or build them.

| Level † | Name | Who acts † | General action † |
|---|---|---|---|
| 1 | Minor, safe home repair | The family | Document, monitor, fix the cause (leaks, drainage, ventilation), then repair the finish |
| 2 | Job for a maestro de obra | A maestro de obra | Non-structural repair, sealing or drainage works, with monitoring |
| 3 | Structural engineer must inspect | A structural engineer; any strengthening is built by a maestro de obra under the engineer's design and supervision | Engineer's evaluation before any repair or strengthening (ACI Committee 364, 2019); do not add load |
| 4 | Evacuate; immediate shoring decision | The family leaves; qualified personnel under an engineer shore | Leave the area, keep others away, call local risk management and a licensed engineer |

At Level 4 the family evacuates first. Shoring is done only by qualified personnel under an engineer, never by the household †. VICORE never recommends demolition: that decision belongs to an engineer who has seen the structure †.

## 3. Safety rules that act before the rest

| Rule | What it does | Basis |
|---|---|---|
| G-01 | Any immediate danger sign (X-shaped cracks, crushed or bent bars, leaning or sagging, falling pieces, cracks in tie-columns or shifted units) gives Level 4 whatever the width | List to be checked against ATC-20-1 and FEMA 306 in expert review (Applied Technology Council, 1998, 2005) |
| G-02 | A mark whose width could not be measured gives at least Level 3, so a missing or unreadable card never lowers the result | Author's proposal † |
| M-01 | A new or growing mark raises the level by one step, up to Level 4 | Author's proposal †, carried over from the preliminary table |
| G-03 | Three or more storeys gives at least Level 3, because the matrix is calibrated for one and two storey houses | Scope of NSR-10 Title E (AIS, 2010) |
| G-04 | A wall that bulges or has opened a gap gives at least Level 3 | Author's proposal † |
| CC-03 | A crack that follows a bar line is judged as a corrosion sign, not by its width. Surface width at service load is not clearly correlated with corrosion (ACI 318-08 Commentary R10.6.4, as cited in ASCC, 2011) | ASCC (2011) |
| CC-04 | A wall with rust stains in a coastal setting gives at least Level 3 | Author's proposal † |
| DN-01 | Railway or traffic vibration is context only: ground vibration from trains is generally far too low to cause structural or cosmetic damage (Thompson et al., 2019), so cracks near tracks are read by their own pattern and width | Thompson et al. (2019) |

Questions marked as safety critical cannot be skipped. If the user answers "I do not know", the engine uses the cautious value. Progression, signs of settlement and added load resolve to the neutral value on purpose; whether that is right is open question 2 in Section 11.

## 4. Fissures, cracks and width bands

A **fissure** is a fine mark in the finish with no sign of going through the element. A **crack** goes deeper and often runs diagonally, in steps or along joints. The literature places the boundary near 1 mm: Broto (2006), cited in Callejas et al. (2018), which is the only route by which this guide value was read, so the citation is secondary. Two normalisation steps apply before the rules. N-01 turns a fissure with a structural pattern (diagonal, stair-step, at an opening corner, at a wall junction or at a beam-column joint) into a crack. N-02 turns a fissure measured at 1.0 mm or more into a crack.

Width bands, set in the country profile (author's choices †):

| Band | Width in mm | Note |
|---|---|---|
| B1 | below 0.2 | Below 0.15 for reinforced concrete in coastal exposure |
| B2 | 0.2 to below 1.0 | From 0.15 in coastal reinforced concrete |
| B3 | 1.0 to below 3.0 | |
| B4 | 3.0 or more | |
| Unmeasured | card not detected | Triggers G-02 |

A width equal to an edge goes to the higher band. The edges match the comparator marks printed on the scale card (0.2, 0.5, 1.0, 2.0, 3.0 and 5.0 mm), with one exception: the 0.15 mm coastal edge is finer than the smallest mark, so photo resolution will decide whether it can be read.

Basis. For reinforced concrete, ACI 224R-01 Table 4.1 gives reasonable crack widths under service loads of 0.10 to 0.41 mm depending on exposure: 0.41 mm in dry air, 0.30 mm in humid air or soil and 0.15 mm under seawater spray (ACI Committee 224, 2001). These are durability guide values, not damage classes, and a significant portion of cracks can exceed them over time (ACI, n.d.). For masonry, BRE Digest 251 grades visible damage by ease of repair, from about 0.1 mm in category 0 to more than 25 mm in category 5 (Driscoll, 1995). That scale was built for foundation movement, not earthquakes, and VICORE's masonry edges are deliberately tighter because the target is a seismic region †.

## 5. The four pathology agents

An agent is a group of rules that reasons about one family of causes. All four read the same case and the highest level among matches wins.

| Agent | Looks at | Typical cases |
|---|---|---|
| mechanical_geotechnical | Soil pushing on walls, settlement, overload, reinforced concrete elements | A divisory wall that holds back a neighbour's higher fill; settlement signs; an added storey or roof tank |
| seismic_unconfined | Confinement, wall type, typology | Load-bearing and divisory walls with or without tie-columns and tie-beams; columns, beams and timber |
| chemical_coastal | Carbonation, chlorides, efflorescence, bar corrosion | Rust stains, cover that has chipped, bars that show |
| hydraulic_climatic | Tanks, pipes, downspouts, rain, rising damp | Damp at the base of a wall, leaks from a roof tank |

**Retaining walls.** A divisory wall that holds back soil or fill on the neighbour's side carries a lateral load it was probably not built for, and the load grows quickly with the height of retained soil. MG-01 therefore sets a floor of Level 3 for any wall with soil behind it, and MG-02 sends it to Level 4 if it also moves, cracks horizontally or opens wide. Damp on such a wall is routed to MG-01, not to the moisture rules. The retaining-wall method comes from USACE (1989), which covers retaining and flood walls; applying it to masonry and the waist-height split are the author's hypotheses †.

**Confinement.** A load-bearing wall counts as fully confined only if the user reports tie-columns at all required points and a continuous tie-beam. Anything less is "incomplete", which includes partial confinement. NSR-10 Title E sets the clauses for confined masonry (AIS, 2010; clauses E.4.3 for confining columns and E.4.4 for confining beams). The matrix cites them by clause number only; no rule reads the seismic zone yet †.

## 6. Rules at a glance

Levels are the author's proposals †. The Basis column shows the sources behind the reasoning; "Author's proposal †" means no source supports the level itself.

### Global rules

| ID | Case | Level † | Reason | Basis |
|---|---|---|---|---|
| G-01 | Any immediate danger sign reported | 4 | Signs of possible loss of capacity or instability override every other rule. | Applied Technology Council (2005); Applied Technology Council (1998) |
| G-02 | Width could not be measured (card not detected after a retake) | 3 | Without a measured width the engine cannot place the mark in a band, so it takes the cautious side. | Author's proposal † |
| G-03 | House has three or more storeys | 3 | The rules were written for one- and two-storey houses, the range Title E of NSR-10 deals with; beyond it the result stays cautious. | AIS (2010), NSR-10 Title E |
| G-04 | Wall bulges, or has a gap at its edges | 3 | A bulge or a gap at the edges means the wall has moved relative to its supports. | Author's proposal † |

### Mechanical and geotechnical agent

| ID | Case | Level † | Reason | Basis |
|---|---|---|---|---|
| MG-01 | Wall retaining soil or fill higher than the floor: any symptom | 3 | Soil or fill higher than the floor pushes on the wall, and wet soil adds water pressure. A masonry wall that only divides rooms is not normally designed for that load. Damp, fissures or cracks on such a wall are read as load signs, never as a finish problem. | U.S. Army Corps of Engineers (1989) |
| MG-02 | Wall retaining soil and moving, cracked horizontally or cracked wide | 4 | A retaining wall that moves, cracks horizontally or opens wide may be near its limit, and the load grows quickly with the height of retained soil. | U.S. Army Corps of Engineers (1989) |
| MG-03 | Fissure or crack together with signs of settlement | 3 | Cracks with jamming doors, sloping floors or gaps at the base point to foundation movement, which needs monitoring and an engineer's assessment. | Driscoll (1995) |
| MG-04 | Fissure or crack on a structural element after weight was added | 3 | An added floor, a roof tank or heavy storage loads walls and foundations that were not designed for it. | Author's proposal † |
| MG-05 | Column, beam or slab: fine vertical or map-like mark below the first band edge | 1 | A fine vertical or map-like mark with no other sign sits below the guide values for crack width in most exposures. It is documented and watched. | ACI Committee 224 (2001); ACI Committee 224 (2007) |
| MG-06 | Column, beam or slab: mark at or above the first band edge (0.2 mm; 0.15 mm in sea spray) | 3 | A mark at or above the first band edge in a column, beam or slab can affect durability or capacity. An engineer assesses cause and capacity before any repair. | ACI Committee 364 (2019); ACI Committee 228 (2023) |
| MG-07 | Beam: fine diagonal crack | 3 | A diagonal crack in a beam may be shear cracking, even when it is fine. | ACI Committee 364 (2019) |
| MG-08 | Beam: diagonal crack of 1.0 mm or more | 4 | A wide diagonal crack in a beam may be a shear failure in progress. | ACI Committee 364 (2019) |

### Seismic and unconfined masonry agent

| ID | Case | Level † | Reason | Basis |
|---|---|---|---|---|
| SU-01 | Wall: fissure in a confined wall, or in a wall that carries no load | 1 | Fine marks in the finish of a confined wall, or of a wall that carries no load, are monitored and repaired as finishes. | Driscoll (1995) |
| SU-02 | Load-bearing wall without a complete confining frame: fissure | 2 | In a load-bearing wall without a complete frame, a maestro de obra checks whether the mark really is only in the finish. | Yekrangnia (2023) |
| SU-03 | Wall: crack under 1.0 mm in a confined wall or a wall that carries no load | 2 | A crack, unlike a fissure, is more than a finish defect even when it is narrow. A maestro de obra looks at it and it is monitored. | Driscoll (1995) |
| SU-04 | Confined load-bearing wall: crack of 1.0 to under 3.0 mm | 3 | A diagonal or stair-step crack of this width in a confined panel needs an engineer. Repair may include a wire mesh and mortar overlay under design. | Tipacti & Rivas (2025) |
| SU-05 | Confined load-bearing wall: crack of 3.0 mm or more | 4 | A crack this wide in a confined panel is treated as a loss of capacity. | Author's proposal † |
| SU-06 | Wall that carries no load: crack of 1.0 mm or more | 3 | A wide crack in a partition suggests that the structure around it has moved. | Author's proposal † |
| SU-07 | Load-bearing wall without a complete confining frame: any crack | 3 | Masonry without a complete confining frame is more vulnerable to earthquakes, so any crack in a load-bearing wall needs an engineer. | Yekrangnia (2023); Archbold et al. (2025) |
| SU-08 | Load-bearing wall without a complete confining frame: crack of 3.0 mm or more | 4 | A crack this wide in a wall with no complete frame is treated as a loss of capacity. | Author's proposal † |
| SU-09 | Load-bearing wall without a complete frame: crack of 1.0 to under 3.0 mm at a wall junction, or with movement | 4 | Cracks where walls meet, separation between walls or bulging, in a wall with no complete frame, point to out-of-plane failure. | Author's proposal † |
| SU-10 | Column: horizontal or diagonal crack, or crack at the beam-column joint | 3 | These patterns in a column may be earthquake damage, and capacity has to be assessed before any repair. | ACI Committee 364 (2019) |
| SU-11 | Column: the same patterns at 1.0 mm or wider | 4 | A wide crack of this kind in a column is treated as a loss of capacity. | ACI Committee 364 (2019) |
| SU-12 | Beam: crack at the beam-column joint | 3 | Cracking at a beam-column joint may be earthquake damage, as it is in a column. | ACI Committee 364 (2019) |
| SU-13 | Timber-and-nails structure: any symptom | 3 | VICORE has little evidence on houses of timber and nails, so any visible symptom takes the cautious side until field data exist. | Author's proposal † |

### Chemical and coastal agent

| ID | Case | Level † | Reason | Basis |
|---|---|---|---|---|
| CC-01 | Column, beam or slab: exposed bars that look thinner or flake | 4 | Exposed, corroded bars with visible section loss in a structural member are a loss of capacity. | ACI Committee 222 (2019) |
| CC-02 | Column, beam or slab: rust stains, chipped cover or bars with surface rust | 3 | Rust stains and chipped cover on concrete members call for an assessment of cover depth and corrosion, whether the site is coastal or inland. | ACI Committee 222 (2019); ACI Committee 546 (2023) |
| CC-03 | Fissure or crack that follows a steel bar | 3 | A mark that follows a bar suggests corrosion. Surface crack width is not a reliable guide to corrosion, so the mark is judged by its pattern. | ACI Committee 222 (2019); ASCC (2011) |
| CC-04 | Wall: rust stains or chipped cover in coastal exposure | 3 | Chlorides make corrosion signs more serious near the sea; ACI 224R-01 sets its tightest guide value for crack width at seawater spray. | ACI Committee 224 (2001) |
| CC-05 | Wall: rust stains or chipped cover inland | 2 | Rust stains on a wall have many possible sources. A maestro de obra traces the source and watches for spread. | Author's proposal † |
| CC-06 | Damp or salt deposits in coastal exposure, no material loss | 2 | Salts near the sea can hide corrosion. A maestro de obra finds the water source and checks for corrosion signs. | Delgado et al. (2016) |
| CC-07 | Wall: damp or salt deposits with crumbling bricks, blocks or mortar | 3 | Crumbling units or mortar mean the wall is losing section to salts or water. | Delgado et al. (2016) |
| CC-08 | Wall: exposed bars that look thinner or flake | 3 | Bars with visible section loss inside a wall, usually in a confining column or beam, call for an engineer even inland. | ACI Committee 222 (2019) |

### Hydraulic and climatic agent

| ID | Case | Level † | Reason | Basis |
|---|---|---|---|---|
| HC-01 | Damp from a downspout, roof edge or direct rain, no material loss | 1 | Damp from a downspout or direct rain, with no loss of material, is a maintenance task. | ACI Committee 228 (2023) |
| HC-02 | Damp near a water tank or a pipe, no material loss | 2 | A leak from a tank or a pipe can soak a wall or slab for a long time, so a maestro de obra, with a plumber if needed, traces and repairs it. | Author's proposal † |
| HC-03 | Damp band at the base of the wall, no material loss | 2 | A band at the base of a wall points to moisture from the ground, treated with drainage and finishes. | Delgado et al. (2016) |
| HC-04 | Damp with no source found, or wet ground, no material loss | 2 | A stain with no visible source needs someone to trace it. If it returns after the fix, it moves to an engineer. | Author's proposal † |

Combination: the highest level among the matched rules wins. If no rule matches, the case gets Level 3 with a `coverage_gap` flag, so the engine never answers "safe" by default. M-01 is applied last. ADV-01 adds an advisory without changing the level: even without damage, a load-bearing wall without a complete confining frame should be evaluated once by an engineer. Whether such a house should default to Level 3 is open question 3.

## 7. Crosswalk from the preliminary table

| Preliminary row | Rules in v0.1 |
|---|---|
| 1. RC column, fine surface cracks | MG-05 |
| 2. RC column, 0.2 to 1.0 mm along a bar | MG-06, CC-02, CC-03 |
| 3. RC column, horizontal or diagonal crack, or joint crack | SU-10, SU-11, SU-12, plus M-01 |
| 4. RC column, spalling with exposed corroded bars | CC-01, CC-08 |
| 5. RC beam, fine vertical cracks | MG-05 |
| 6. RC beam, 0.2 to 1.0 mm | MG-06 |
| 7. RC beam, diagonal cracks near supports | MG-06, MG-07, MG-08, plus G-01 for sagging |
| 8. RC slab, map cracking | MG-05 |
| 9. RC slab, cracks with damp or rust | MG-06 |
| 10. RC slab, sagging with exposed bars | CC-01, G-01 |
| 11. Confined wall below 1.0 mm | SU-01, SU-03 |
| 12. Confined wall, 1.0 to 3.0 mm | SU-04 |
| 13. Confined wall, above 3.0 mm or X-cracks | SU-05, SU-08, G-01 |
| 14. Unreinforced wall below 1.0 mm | SU-02, SU-07 |
| 15. Unreinforced wall at 1.0 mm or more | SU-08, SU-09, plus G-04 |
| 16. RC element, rust without coastal exposure | CC-02, CC-03 |
| 17. Masonry, damp band at the wall base | HC-03, CC-07 |
| 18. Damp or efflorescence without a crack | HC-01, CC-06, plus HC-02, HC-04, CC-04 |

Where this version differs from the preliminary table:

- **SU-02.** A fissure in a load-bearing wall with an incomplete frame is Level 2, while preliminary row 14 gave Yellow. The reasoning is that a surface mark alone does not justify an engineer's visit, and ADV-01 still asks for one confinement evaluation.
- **Row 10.** This version asks about section loss. Exposed bars with surface rust and no sagging give Level 3 through CC-02, not the old Red. Thin or flaking bars give Level 4 through CC-01.
- **Row 13.** A crack of 3 mm or more in a divisory wall gives Level 3 through SU-06 unless G-01 or MG-02 applies.
- **Row 15.** A crack of 1 to 3 mm in an incomplete-frame wall with no junction or movement gets Level 3 through SU-07. The preliminary table left that case uncovered.
- **Terminology.** The preliminary "unreinforced masonry" corresponds to "incomplete frame" here, which also includes partial confinement.
- **Row 17.** The preliminary green result becomes Level 2 through HC-03.

## 8. Decision flow

```mermaid
flowchart TD
    S["Photo with card + quick questions"] --> A["Resolve answers marked I do not know"]
    A --> B["Width band from the card; unmeasured if card not detected"]
    B --> C["Confinement: complete only with all columns and a continuous tie-beam"]
    C --> D["Normalise: fissure with structural pattern or 1.0 mm or more becomes crack"]
    D --> E["Run the rules of the four agents"]
    E --> F{"Any rule matched?"}
    F -- "No" --> G3["Level 3 with coverage_gap flag"]
    F -- "Yes" --> H["Highest level among matches"]
    G3 --> I
    H --> I{"New or growing?"}
    I -- "Yes" --> J["Raise one level, up to 4"]
    I -- "No" --> K["Keep level"]
    J --> L["Collect actions and advisories"]
    K --> L
```

## 9. Repair specification

Repairs are specified by performance class, never by product. For repair mortars, EN 1504-3 defines classes R1 to R4 with minimum compressive strengths of 10, 15, 25 and 45 MPa, together with adhesive bond requirements (CEN, 2005). A specification reads, for example, "cement-based repair mortar, class R3 or R4 per EN 1504-3". The supervising engineer decides which class applies †. Techniques the engineer may consider for cracks include routing and sealing, stitching, added reinforcement, drilling and plugging, gravity filling, grouting and drypacking (ACI Committee 224, 2007); corrosion repair follows ACI Committee 546 (2023). VICORE does not prescribe any of them. Local standard equivalents to EN 1504-3 are still open.

## 10. Internal consistency check

The rules were run through a script kept outside the repository (not published yet) that tests seven properties over 200,000 random combinations of answers, plus 15 hand-written scenarios:

1. Any danger sign gives Level 4.
2. A wall that retains soil never falls below Level 3.
3. A retaining wall that moves, cracks horizontally or is wide gives Level 4.
4. Three or more storeys gives at least Level 3.
5. Wall movement gives at least Level 3.
6. An unmeasured width gives at least Level 3.
7. A more serious answer never lowers the level.

No property was violated, and 0.2 % of the random combinations fell to the Level 3 fallback. Random combinations include cases that rarely occur in real houses, so this check tests the logic, not field performance. A published validator and exporter are not available yet.

## 11. Open questions for reviewers

1. Are the width bands appropriate for confined masonry built with hollow clay units common in the region?
2. Should "I do not know" resolve to the cautious value for progression, signs of settlement and added load, or stay neutral as it does now?
3. Should unconfined masonry in high seismic zones default to Level 3 even without visible damage?
4. Is Level 3 right for three or more storeys (G-03) and for timber structures (SU-13), or should they carry a "not covered" flag instead?
5. Are the retaining-wall levels and the waist-height split in MG-01 and MG-02 reasonable for masonry?
6. Is the SU-02 deviation acceptable?
7. Is the 1 mm limit between fissure and crack adequate, given that it is known here through a secondary citation?
8. Is "all columns and a continuous tie-beam" a workable proxy for complete confinement?
9. What monitoring interval should the lowest levels recommend? The profile leaves it unset.
10. Which questions most reduce critical false negatives?

Comments are welcome through a GitHub issue. See [CONTRIBUTING.md](../CONTRIBUTING.md).

## 12. References

- ACI Committee 222. (2019). *Guide to Protection of Reinforcing Steel in Concrete against Corrosion* (ACI 222R-19). American Concrete Institute. https://www.concrete.org/publications/internationalconcreteabstractsportal/m/details/id/51716841
- ACI Committee 224. (2001). *Control of Cracking in Concrete Structures* (ACI 224R-01). American Concrete Institute. https://www.concrete.org/publications/internationalconcreteabstractsportal/m/details/id/10632
- ACI Committee 224. (2007). *Causes, Evaluation, and Repair of Cracks in Concrete Structures* (ACI 224.1R-07). American Concrete Institute. https://www.concrete.org/publications/internationalconcreteabstractsportal/m/details/id/18555
- ACI Committee 228. (2023). *Visual Condition Survey of Concrete—Guide* (ACI PRC-228.4-23). American Concrete Institute. https://www.concrete.org/Portals/0/Files/PDF/Previews/228.4-23_preview.pdf
- ACI Committee 364. (2019). *Guide for Assessment of Concrete Structures before Rehabilitation* (ACI 364.1R-19). American Concrete Institute. https://www.concrete.org/publications/internationalconcreteabstractsportal/m/details/id/51716822
- ACI Committee 546. (2023). *Concrete Repair—Guide* (ACI PRC-546-23). American Concrete Institute.
- ACI — American Concrete Institute. (n.d.). *Technical questions: crack widths in reinforced concrete* (FAQ 906). Retrieved December 2026 from https://www.concrete.org/tools/frequentlyaskedquestions.aspx?faqid=906
- AIS — Asociación Colombiana de Ingeniería Sísmica. (2010). *Reglamento colombiano de construcción sismo resistente NSR-10: Título A, Requisitos generales de diseño y construcción sismo resistente*. https://www.idrd.gov.co/sites/default/files/documentos/Construcciones/titulo-a-nsr-100.pdf
- AIS — Asociación Colombiana de Ingeniería Sísmica. (2010). *Reglamento colombiano de construcción sismo resistente NSR-10: Título E, Casas de uno y dos pisos*. https://www.idrd.gov.co/sites/default/files/documentos/Construcciones/5titulo-e-nsr-100.pdf
- Applied Technology Council. (1998). *Evaluation of Earthquake Damaged Concrete and Masonry Wall Buildings: Basic Procedures Manual* (FEMA 306). Federal Emergency Management Agency. https://www.atcouncil.org/files/FEMA306.pdf
- Applied Technology Council. (2005). *Field Manual: Postearthquake Safety Evaluation of Buildings* (ATC-20-1, 2nd ed.). Applied Technology Council. https://store.atcouncil.org/products/field-manual-postearthquake-safety-evaluation-of-buildings-2nd-edition
- Archbold, J., Carrillo, J., Orjuela Mejia, J., & Piedrahita, J. (2025). Seismic fragility assessment of confined masonry houses in Colombia. *Earthquake Spectra*. https://doi.org/10.1177/87552930251378782
- ASCC — American Society of Concrete Contractors. (2011). *Cracks in Structural Concrete* (Position Statement #33). https://ascconline.org/Portals/ASCC/Files/Position%20Statements/PS-33_CracksInStructuralConcrete_09-11_Web_SC.pdf
- Callejas Ch., N., Buitrago A., J. S., & Moreno E., D. L. (2018). What are the factors that determine the origin of cracks? *Tekhnê*, 15(2), 13–22. https://revistas.udistrital.edu.co/index.php/tekhne/article/download/14883/14818/73617
- CEN. (2005). *EN 1504-3: Products and systems for the protection and repair of concrete structures — Part 3: Structural and non-structural repair*. European Committee for Standardization.
- Delgado, J. M. P. Q., Guimarães, A. S., de Freitas, V. P., Antepara, I., Kočí, V., & Černý, R. (2016). Salt damage and rising damp treatment in building structures. *Advances in Materials Science and Engineering*, 2016, 1280894. https://doi.org/10.1155/2016/1280894
- Driscoll, R. (1995). *Assessment of Damage in Low-Rise Buildings, with Particular Reference to Progressive Foundation Movement* (BRE Digest 251, rev. ed.). Building Research Establishment. https://bregroup.com/store/bookshop/assessment-of-damage-in-low-rise-buildings-progressive-foundation-movement-revised-1995-dg-251
- Thompson, D. J., Kouroussis, G., & Ntotsios, E. (2019). Modelling, simulation and evaluation of ground vibration caused by rail vehicles. *Vehicle System Dynamics*, 57(7), 936–983. https://doi.org/10.1080/00423114.2019.1602274
- Tipacti, D., & Rivas, G. Y. (2025). Seismic vulnerability analysis using qualitative and quantitative methods and structural strengthening proposal for self-built dwellings in Latin American informal settlements. In *Proceedings of the International Conference on Civil, Structural and Transportation Engineering (ICCSTE 2025)*, Paper 324. Avestia Publishing. https://doi.org/10.11159/iccste25.324
- U.S. Army Corps of Engineers. (1989). *Retaining and flood walls* (EM 1110-2-2502). Department of the Army. https://apps.dtic.mil/sti/pdfs/ADA402907.pdf
- Yekrangnia, M. (2023). Seismic vulnerability assessment of masonry residential buildings in the older parts of Tehran through fragility curves and basic RVS scores. *Buildings*, 13(2), 302. https://doi.org/10.3390/buildings13020302
