# VICORE: Visual Inspection and Community Retrofitting Toolkit

Offline structural triage for self-built houses: a phone photo, a printed card and a few questions return a level of action, with the rule behind it.

![Status](https://img.shields.io/badge/status-pre--launch-orange)
![Offline first](https://img.shields.io/badge/offline--first-edge%20AI-success)
![License: MIT / CC BY 4.0](https://img.shields.io/badge/license-MIT%20%2F%20CC%20BY%204.0-blue)

> **Status: pre-launch.** VICORE has 0 active users, no released app, no trained model and no field data. This repository holds the design, draft rules, field protocols and a printable calibration card. Every rule is the author's proposal and has not been reviewed by experts. Do not use anything here as the only basis for a safety decision. Statements marked **†** are the author's own proposal; other statements carry an author and year citation listed in [References](#references).

## Where the project stands

| | Today | Target by May 2028 † |
|---|---|---|
| Labelled photos | 0 | 3,000 or more |
| Clinical records (field protocol) | 0 | 300 or more |
| Vision model | none | quantized v0.1 in Q2 |
| Android app | none | closed offline version in Q2; public v1.0 in Q4 |
| Rules | matrix v0.2, draft, unreviewed | expert review in Q1; blind validation in Q3 |
| Retrofit pilots | 0 | 3 to 5, supervised by a licensed engineer |
| Expert reviewers and community partners | not yet confirmed | to be confirmed |
| Pilot municipalities | not yet chosen | at least one on the Caribbean coast, one on the Pacific coast and one in the interior † |

## The problem

Self-built and informal housing has carried a disproportionate share of human and material losses in recent earthquakes. Studies in Latin America and the Caribbean report recurring deficiencies in this stock, such as poor confinement, irregular geometry and insufficient lateral stiffness (Medrano-Sánchez & Fabian, 2025). In a comparison of representative buildings, confined masonry scored on average 45 % higher than equivalent unreinforced masonry in rapid visual screening (Yekrangnia, 2023). In Colombia only two of every five new homes go through the formal market; the rest are built with no legal procedure or formal design (Hausler Strand & Caballero, 2015), usually by *maestros de obra*, builders trained by experience †.

Visual inspection is the established first step in condition assessment of concrete (ACI Committee 228, 2023; Koch et al., 2015), and computer vision has been studied widely as a way to automate parts of it (Spencer et al., 2019). VICORE proposes † to bring a first, conservative triage to maestros de obra, the families who hire them and community leaders, on a basic Android phone with no internet. It does not replace a licensed structural engineer. It tells people what they can fix themselves, when they need a maestro de obra, when they need an engineer and how urgently †.

## How it works

Two layers † (details in [docs/architecture.md](docs/architecture.md)):

```mermaid
flowchart LR
    A["Photo with printed card"] --> B["Layer 1: quantized vision model<br/>fissure, crack, damp or salt, rust or spalling<br/>OpenCV width in mm"]
    B --> C["Layer 2: pathology agents and rules<br/>plus quick questions about the house"]
    C --> D["Level 1 to 4 and the rule behind it"]
```

**Layer 1** detects four superficial classes and measures width in millimetres with the card, which has the ISO/IEC 7810 ID-1 size (ISO/IEC, 2019). A fissure in the finish is told apart from a structural crack. **Layer 2** is an auditable rules engine. It combines the symptom and width with a few questions and returns one of four levels:

| Level † | Who acts |
|---|---|
| 1 | The family: minor, safe repair at home |
| 2 | A maestro de obra |
| 3 | A structural engineer must inspect |
| 4 | Evacuate; shoring only by qualified personnel under an engineer |

The levels follow, by analogy, the three postings of the ATC-20 post-earthquake evaluation: INSPECTED, RESTRICTED USE and UNSAFE (Applied Technology Council, 2005). Results are not official postings, and VICORE never recommends demolition †.

Four pathology agents read each case: `mechanical_geotechnical`, `seismic_unconfined`, `chemical_coastal` and `hydraulic_climatic`. The same crack can have different causes, so the agents look at the house and not only at the mark. One example: a divisory wall that holds back the neighbour's higher soil or fill is treated as a retaining wall, never as simple damp (USACE, 1989; applying that source to masonry is the author's hypothesis †). The 37 draft rules, with their reasons and sources, are in [rules/co-nsr10/matrix.yaml](rules/co-nsr10/matrix.yaml) and [docs/triage-decision-matrix.md](docs/triage-decision-matrix.md).

**Country modules.** What depends on a country sits in a folder such as `rules/co-nsr10/`. Version 1.0 is calibrated for Colombian self-built houses and NSR-10 Title E (AIS, 2010), and thresholds live in configuration files. Crack detectors lose accuracy on structures unlike their training set (Koizumi et al., 2026), so another country needs a small local sample and a local expert review. See [rules/README.md](rules/README.md).

**Offline.** Both layers run on the phone. One licensing point is open: YOLOv8 is AGPL-3.0 (Jocher et al., 2023), which conflicts with the planned MIT code, so a permissively licensed detector will be chosen †.

## Plan for the fellowship year

The plan covers June 2027 to May 2028 † and the figures are targets.

| Quarter | Period | Work |
|---|---|---|
| Q1 | June to August 2027 | Matrix v0.2 to expert review; field protocol and consent; first field visits toward 3,000+ photos and 300+ clinical records; Spanish wording with maestros de obra |
| Q2 | September to November 2027 | Quantized models v0.1; closed offline Android app |
| Q3 | December 2027 to February 2028 | Blind validation with pathology experts; 3 to 5 physical retrofit pilots |
| Q4 | March to May 2028 | Public VICORE v1.0, dataset v1 and illustrated guides for maestros de obra |

The sampling logic (Buderer, 1996; Cochran, 1977) is in [docs/field-sampling-plan.md](docs/field-sampling-plan.md) and the field protocol in [docs/field-clinical-record.md](docs/field-clinical-record.md).

## Safety, privacy and ethics

- When inputs are uncertain or the card is not found, the engine takes the more cautious level. Missing a real danger is the error to avoid †.
- Assessment before rehabilitation calls for a professional evaluation (ACI Committee 364, 2019). Level 4 tells the family to leave and to call local risk management †.
- Inference runs on the device, with no account or connection †.
- Sharing photos is opt-in. Location metadata is removed, and faces and house numbers are excluded †.
- Shared data are published under CC BY 4.0, with governance to be agreed with the communities involved †. The author has released an open dataset before, on temperatures of a reinforced-concrete section (Cavadia et al., 2025).
- Repairs are specified by performance class, never by brand; for example mortar classes R1 to R4 of EN 1504-3 (CEN, 2005) †.

## Repository

```
VICORE-structural-triage/
├── LICENSE
├── README.md
├── CONTRIBUTING.md
├── assets/vicore-scale-card.svg
├── data/clinical-record-template.csv
├── docs/
│   ├── architecture.md
│   ├── triage-decision-matrix.md
│   ├── field-sampling-plan.md
│   └── field-clinical-record.md
└── rules/
    ├── README.md
    └── co-nsr10/
        ├── matrix.yaml
        └── profile.yaml
```

Print the card at 100 % scale with "fit to page" turned off, and check the 0 to 70 mm ruler against a physical ruler before use †. The 0.15 mm edge used for coastal concrete is finer than the smallest comparator mark (0.2 mm), so photo resolution will limit it.

## Licenses

- Code and rule files (YAML): [MIT License](LICENSE).
- Documents, protocols, guides, the scale card and datasets: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

## Contributing

Reviews of the rules, field knowledge and critical feedback matter most at this stage. See [CONTRIBUTING.md](CONTRIBUTING.md).

## References

- ACI Committee 228. (2023). *Visual Condition Survey of Concrete—Guide* (ACI PRC-228.4-23). American Concrete Institute. https://www.concrete.org/Portals/0/Files/PDF/Previews/228.4-23_preview.pdf
- ACI Committee 364. (2019). *Guide for Assessment of Concrete Structures before Rehabilitation* (ACI 364.1R-19). American Concrete Institute. https://www.concrete.org/publications/internationalconcreteabstractsportal/m/details/id/51716822
- AIS — Asociación Colombiana de Ingeniería Sísmica. (2010). *Reglamento colombiano de construcción sismo resistente NSR-10: Título E, Casas de uno y dos pisos*. https://www.idrd.gov.co/sites/default/files/documentos/Construcciones/5titulo-e-nsr-100.pdf
- Applied Technology Council. (2005). *Field Manual: Postearthquake Safety Evaluation of Buildings* (ATC-20-1, 2nd ed.). Applied Technology Council. https://store.atcouncil.org/products/field-manual-postearthquake-safety-evaluation-of-buildings-2nd-edition
- Buderer, N. M. F. (1996). Statistical methodology: I. Incorporating the prevalence of disease into the sample size calculation for sensitivity and specificity. *Academic Emergency Medicine*, 3(9), 895–900. https://doi.org/10.1111/j.1553-2712.1996.tb03538.x
- Cavadia, P., Benjumea, J. M., Begambre, O., Osorio, E., & Mantilla, M. A. (2025). An open database of the internal and surface temperatures of a reinforced-concrete slab-on-I-beam section. *Data*, 10(2), 21. https://doi.org/10.3390/data10020021
- CEN. (2005). *EN 1504-3: Products and systems for the protection and repair of concrete structures — Part 3: Structural and non-structural repair*. European Committee for Standardization.
- Cochran, W. G. (1977). *Sampling Techniques* (3rd ed.). Wiley.
- Hausler Strand, E., & Caballero, J. (2015, October). How Colombia is preparing for its next earthquake. *World Economic Forum*. https://www.weforum.org/stories/2015/10/how-colombia-is-preparing-for-its-next-earthquake/
- ISO/IEC. (2019). *Identification cards — Physical characteristics* (ISO/IEC 7810:2019). International Organization for Standardization.
- Jocher, G., Qiu, J., & Chaurasia, A. (2023). *Ultralytics YOLO* (Version 8.0.0) [Computer software]. AGPL-3.0. https://github.com/ultralytics/ultralytics
- Koch, C., Georgieva, K., Kasireddy, V., Akinci, B., & Fieguth, P. (2015). A review on computer vision based defect detection and condition assessment of concrete and asphalt civil infrastructure. *Advanced Engineering Informatics*, 29(2), 196–210. https://doi.org/10.1016/j.aei.2015.01.008
- Koizumi, K., Murata, Y., Sakurai, A., Okada, Y., & Wakahara, T. (2026). Evaluation of training data selection strategies for automated concrete surface crack detection. *Artificial Intelligence and Data Science*, 7(2), 246–253. https://www.jstage.jst.go.jp/article/jsceiii/7/2/7_246/_article/-char/en
- Medrano-Sánchez, E. J., & Fabian, M. C. (2025). Challenges and solutions in reinforcing self-built homes: experiences from Villa Maria del Triunfo, Lima, Peru. *Frontiers in Built Environment*, 11, 1711028. https://doi.org/10.3389/fbuil.2025.1711028
- Spencer, B. F., Jr., Hoskere, V., & Narazaki, Y. (2019). Advances in computer vision-based civil infrastructure inspection and monitoring. *Engineering*, 5(2), 199–222. https://doi.org/10.1016/j.eng.2018.11.030
- U.S. Army Corps of Engineers. (1989). *Retaining and flood walls* (EM 1110-2-2502). Department of the Army. https://apps.dtic.mil/sti/pdfs/ADA402907.pdf
- Yekrangnia, M. (2023). Seismic vulnerability assessment of masonry residential buildings in the older parts of Tehran through fragility curves and basic RVS scores. *Buildings*, 13(2), 302. https://doi.org/10.3390/buildings13020302

## Author

Pedro Juan Cavadia Ibañez. Civil engineer (B.Sc., M.Sc.) and Ph.D. researcher in Materials Engineering, Universidad Industrial de Santander (UIS), Colombia. ORCID: [0009-0009-8062-609X](https://orcid.org/0009-0009-8062-609X)
