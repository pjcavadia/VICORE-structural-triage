#!/usr/bin/env bash
# setup_vicore.sh — creates and publishes the public GitHub repository
# "VICORE-structural-triage" with all initial files, in a single step.
# Requirements: git and GitHub CLI (gh), logged in with: gh auth login
set -euo pipefail

REPO="VICORE-structural-triage"
DESC="VICORE — Visual Inspection and Community Retrofitting Toolkit. Offline, explainable structural triage (pre-launch / concept)."

command -v git >/dev/null || { echo "ERROR: git is not installed. https://git-scm.com/downloads"; exit 1; }
command -v gh  >/dev/null || { echo "ERROR: GitHub CLI is not installed. https://cli.github.com"; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "Logging in to GitHub..."; gh auth login; }
if [ -e "$REPO" ]; then echo "ERROR: a folder named $REPO already exists here. Move or delete it and run again."; exit 1; fi

mkdir -p "$REPO/docs" "$REPO/assets"
cd "$REPO"

cat > 'LICENSE' <<'VICORE_EOF'
MIT License

Copyright (c) 2026 Pedro Juan Cavadia Ibañez

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

---

Documentation, engineering protocols, decision rules, the printable scale card
(assets/vicore-scale-card.svg) and datasets in this repository are licensed
under the Creative Commons Attribution 4.0 International License (CC BY 4.0):
https://creativecommons.org/licenses/by/4.0/
VICORE_EOF

cat > 'README.md' <<'VICORE_EOF'
# VICORE — Visual Inspection and Community Retrofitting Toolkit

**Offline, explainable structural triage for self-built housing and community infrastructure in the Global South.**

![Status](https://img.shields.io/badge/status-pre--launch%20%2F%20concept-orange)
![Offline-First Edge AI](https://img.shields.io/badge/offline--first-edge%20AI-success)
![License: MIT / CC BY 4.0](https://img.shields.io/badge/license-MIT%20%2F%20CC%20BY%204.0-blue)

> **Project stage:** VICORE is in conceptual design and technical architecture (pre-launch). There is no released app, no trained model and no field data yet. This repository holds the open architecture, the initial engineering decision matrix and a printable physical calibration card. Everything here is a draft open to review.
>
> **Citation convention:** statements based on external sources carry an author–date citation listed in [References](#references). Statements marked **†** are the author's own proposal and have no external source; they are open to review and validation.

---

## Executive summary

Self-built and informal housing has carried a disproportionate share of human and material losses in recent earthquakes, and studies in Latin America and the Caribbean report recurring structural deficiencies in this stock, such as poor confinement, irregular geometry and insufficient lateral stiffness (Medrano-Sánchez & Fabian, 2025). Unreinforced masonry is especially vulnerable: in a comparison of representative buildings, confined masonry obtained rapid-visual-screening basic scores on average 45 % higher than equivalent unreinforced masonry buildings (Yekrangnia, 2023).

Visual inspection is the established first step in condition assessment of concrete structures (ACI Committee 228, 2023; Koch et al., 2015), and computer vision has been widely studied as a way to automate parts of it (Spencer et al., 2019). In Colombia, only two of every five new homes go through the formal market; the rest are built with no legal procedure or formal design (Hausler Strand & Caballero, 2015), usually by *maestros de obra*, builders skilled by experience rather than formal engineering training †. VICORE proposes † to bring a first, conservative level of structural triage to these builders, the families who hire them and community leaders using a low- or mid-range smartphone that works **without internet access**. The tool combines lightweight computer vision, a physical calibration card for millimetre measurements, and a deterministic, auditable rule engine. Its output is a risk level and a neutral technical recommendation: preventive maintenance, professional evaluation and strengthening, or immediate evacuation.

VICORE does **not** replace a licensed structural engineer. It is designed to tell people when they need one, and how urgently †.

## Architecture

The three-layer split below is the author's design †: machine learning finds and locates possible damage, geometry measures it, and explicit engineering rules decide what it means.

```mermaid
flowchart TD
    A["Smartphone camera<br/>(offline)"] --> B["Layer 1 — Lightweight visual detection<br/>Quantized models: YOLOv8-nano / MobileNet / U-Net<br/>TensorFlow Lite or ONNX Runtime"]
    C["Printed VICORE scale card<br/>(4 fiducial markers + mm ruler)"] --> D
    B --> D["Layer 2 — Physical calibration (OpenCV)<br/>Marker detection, perspective correction,<br/>crack width in millimetres"]
    E["Guided questionnaire<br/>element, material, environment,<br/>damage progression"] --> F
    D --> F["Layer 3 — Deterministic pathology engine<br/>Auditable decision trees"]
    F --> G["Probable cause"]
    F --> H["Risk level<br/>Green / Yellow / Red"]
    F --> I["Neutral repair specification"]
    H --> J{"Opt-in sharing<br/>when back online?"}
    J -- "Yes" --> K["Anonymized open dataset<br/>owned by communities"]
    J -- "No" --> L["Data stays on the device"]
```

| Layer | Role | Planned technology and basis |
|---|---|---|
| 1. Visual detection | Detect and localize cracks (orientation and pattern), reinforcement corrosion, spalling, dampness and salt efflorescence | Convolutional neural networks have been shown to detect concrete cracks in realistic images (Cha et al., 2017). Candidate architectures: MobileNets, designed for mobile and embedded vision (Howard et al., 2017); U-Net, for pixel-level segmentation (Ronneberger et al., 2015); YOLOv8 (Jocher et al., 2023). Integer quantization allows on-device inference with accuracy close to floating point on typical mobile CPUs (Jacob et al., 2018). |
| 2. Physical calibration | Correct perspective and convert pixels to millimetres | Fiducial square markers allow reliable detection and camera pose estimation (Garrido-Jurado et al., 2014); a plane-to-image homography maps the card plane to the photo (Hartley & Zisserman, 2004). Card: [`assets/vicore-scale-card.svg`](assets/vicore-scale-card.svg). |
| 3. Pathology engine | Combine measurements with a guided questionnaire to output cause, urgency and action | Crack causes, evaluation and repair follow ACI Committee 224 (2001, 2007). The rules are documented in [`docs/triage-decision-matrix.md`](docs/triage-decision-matrix.md). Choosing deterministic rules over a learned classifier, so that every result is traceable, is a design decision †. |

> **Licensing note to resolve before any code release †:** YOLOv8 is distributed under the AGPL-3.0 license (Jocher et al., 2023), which differs from the MIT license planned for VICORE code. Using it would require either AGPL-compatible licensing of the affected components or choosing a detector under a permissive license.

## Pathology scope (initial)

**Building systems**: confined masonry and one- and two-story houses as defined in NSR-10 Title E (AIS, 2010); unreinforced masonry; reinforced concrete frames (columns, beams, slabs); small community infrastructure (rural schools, community halls, small bridges) †.

**Damage types**: cracking (width, orientation, location), corrosion of reinforcing steel, spalling and delamination of cover, dampness and salt efflorescence. These are standard visual features in concrete condition surveys (ACI Committee 228, 2023).

**Three hazard families** †. The same visible signs can come from different causes, so one vision model serves all three; the questionnaire and the rules tell them apart:

1. **Seismic damage and settlement** (Applied Technology Council, 1998; Driscoll, 1995).
2. **Reinforcement corrosion**, from chlorides in coastal areas or from carbonation inland (ACI Committee 222, 2019).
3. **Moisture and soluble salts in masonry**, including rising damp and efflorescence (Delgado et al., 2016).

**Environmental context collected by the questionnaire** †: seismic zone, coastal salinity, humidity, hillside location, nearby railway or heavy traffic. Exposure matters because tolerable crack widths in reinforced concrete depend on it, from 0.41 mm in dry air down to 0.15 mm under seawater spray (ACI Committee 224, 2001, Table 4.1). Railway vibration is recorded as context but not diagnosed as a cause, since it is generally far too low to cause structural or cosmetic damage to buildings (Thompson et al., 2019).

**Transferability.** The model will be trained on Colombian cases. Crack detectors lose accuracy on structures unlike those they were trained on (Koizumi et al., 2026), so use elsewhere requires fine-tuning with a small local sample †. The calibration card transfers unchanged, and the rules transfer to countries with similar practice: confined masonry is widely used in emerging economies, and Colombian findings on it can extend to Latin American countries with similar construction practices (Archbold et al., 2025).

**Field workflow and sampling.** Visual survey → blind expert diagnosis → comparison with the decision matrix → applied repair in selected cases. Sample sizes and stratification are in [`docs/field-sampling-plan.md`](docs/field-sampling-plan.md).

## Fellowship timeline (12 months, proposed) †

| Quarter | Period | Planned work |
|---|---|---|
| Q1 | Jun – Aug 2027 | Field collection of 3,000+ labelled images and 300+ structured pathology records; community co-design workshops |
| Q2 | Sep – Nov 2027 | Training and quantization of offline models; first mobile prototype |
| Q3 | Dec 2027 – Feb 2028 | 3 to 5 controlled physical strengthening pilots; blind validation against structural pathology experts |
| Q4 | Mar – May 2028 | Usability testing; calibration focused on critical false negatives; public release under open licenses |

The figures above are **targets**, not results.

## Ethics, safety and data sovereignty

1. **Safety first, conservative by design †.** When inputs are uncertain, conflicting or of low image quality, the engine assigns the higher risk level. Reducing critical false negatives (real danger reported as safe) is the main performance goal.
2. **Three-level output.** The Green / Yellow / Red scale mirrors the three postings used in post-earthquake safety evaluation (INSPECTED, RESTRICTED USE, UNSAFE) in the ATC-20 procedures (Applied Technology Council, 2005). VICORE results are not official postings †.
3. **Not a substitute for professional judgement.** Assessment before rehabilitation requires a professional evaluation (ACI Committee 364, 2019). A Red result always directs the user to evacuation and to civil protection or a licensed structural engineer †.
4. **Offline and sovereign †.** Inference runs entirely on the device. No account, cloud server or internet connection is needed to obtain a result.
5. **Opt-in, anonymized data †.** Images and records are shared only with explicit consent and only when the device is back online. Location metadata (EXIF/GPS) is removed, and faces, house numbers and other identifying details are blurred or excluded before upload.
6. **Community-owned open data †.** Shared data will be published under CC BY 4.0, with governance rules co-designed with participating communities.
7. **Commercial neutrality †.** VICORE is non-profit. Recommendations never name brands or companies; materials are specified by performance class, for example repair mortar classes R1–R4 of EN 1504-3 (CEN, 2005).

## Repository contents

```
VICORE-structural-triage/
├── LICENSE
├── README.md
├── CONTRIBUTING.md
├── docs/
│   ├── triage-decision-matrix.md
│   └── field-sampling-plan.md
└── assets/
    └── vicore-scale-card.svg
```

### Printing the scale card

The card uses the ID-1 format of ISO/IEC 7810, 85.60 mm × 53.98 mm (ISO/IEC, 2019). Print it at **100 % scale** (turn off "fit to page") and check the 0–70 mm ruler against a physical ruler before field use †.

## Licenses

- **Software and code:** [MIT License](LICENSE)
- **Engineering protocols, educational guides, the scale card and datasets:** [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/)

## References

**Standards and guidance documents**

- ACI Committee 222. (2019). *Guide to Protection of Reinforcing Steel in Concrete against Corrosion* (ACI 222R-19). American Concrete Institute.
- ACI Committee 224. (2001). *Control of Cracking in Concrete Structures* (ACI 224R-01). American Concrete Institute.
- ACI Committee 224. (2007). *Causes, Evaluation, and Repair of Cracks in Concrete Structures* (ACI 224.1R-07). American Concrete Institute.
- ACI Committee 228. (2023). *Visual Condition Survey of Concrete—Guide* (ACI PRC-228.4-23; supersedes ACI 201.1R-08). American Concrete Institute.
- ACI Committee 364. (2019). *Guide for Assessment of Concrete Structures before Rehabilitation* (ACI 364.1R-19). American Concrete Institute.
- AIS — Asociación Colombiana de Ingeniería Sísmica. (2010). *Reglamento Colombiano de Construcción Sismo Resistente NSR-10, Título E: Casas de uno y dos pisos*. Ministerio de Ambiente, Vivienda y Desarrollo Territorial, Colombia.
- Applied Technology Council. (1998). *Evaluation of Earthquake Damaged Concrete and Masonry Wall Buildings: Basic Procedures Manual* (FEMA 306). Federal Emergency Management Agency.
- Applied Technology Council. (2005). *Field Manual: Postearthquake Safety Evaluation of Buildings* (ATC-20-1, 2nd ed.). Applied Technology Council.
- Driscoll, R. (1995). *Assessment of Damage in Low-Rise Buildings, with Particular Reference to Progressive Foundation Movement* (BRE Digest 251, rev. ed.). Building Research Establishment.
- FEMA. (2015). *Rapid Visual Screening of Buildings for Potential Seismic Hazards: A Handbook* (FEMA P-154, 3rd ed.). Federal Emergency Management Agency.
- CEN. (2005). *EN 1504-3: Products and systems for the protection and repair of concrete structures — Part 3: Structural and non-structural repair*. European Committee for Standardization.
- ISO/IEC. (2019). *Identification cards — Physical characteristics* (ISO/IEC 7810:2019). International Organization for Standardization.

**Scientific literature**

- Archbold, J., Carrillo, J., Orjuela Mejia, J., & Piedrahita, J. (2025). Seismic fragility assessment of confined masonry houses in Colombia. *Earthquake Spectra*. https://doi.org/10.1177/87552930251378782
- Cha, Y.-J., Choi, W., & Büyüköztürk, O. (2017). Deep learning-based crack damage detection using convolutional neural networks. *Computer-Aided Civil and Infrastructure Engineering*, 32(5), 361–378.
- Delgado, J. M. P. Q., Guimarães, A. S., de Freitas, V. P., Antepara, I., Kočí, V., & Černý, R. (2016). Salt damage and rising damp treatment in building structures. *Advances in Materials Science and Engineering*, 2016, 1280894.
- Garrido-Jurado, S., Muñoz-Salinas, R., Madrid-Cuevas, F. J., & Marín-Jiménez, M. J. (2014). Automatic generation and detection of highly reliable fiducial markers under occlusion. *Pattern Recognition*, 47(6), 2280–2292.
- Hartley, R., & Zisserman, A. (2004). *Multiple View Geometry in Computer Vision* (2nd ed.). Cambridge University Press.
- Hausler Strand, E., & Caballero, J. (2015, October). How Colombia is preparing for its next earthquake. *World Economic Forum*.
- Howard, A. G., Zhu, M., Chen, B., Kalenichenko, D., Wang, W., Weyand, T., Andreetto, M., & Adam, H. (2017). MobileNets: Efficient convolutional neural networks for mobile vision applications. *arXiv:1704.04861*.
- Jacob, B., Kligys, S., Chen, B., Zhu, M., Tang, M., Howard, A., Adam, H., & Kalenichenko, D. (2018). Quantization and training of neural networks for efficient integer-arithmetic-only inference. In *Proceedings of the IEEE Conference on Computer Vision and Pattern Recognition (CVPR)* (pp. 2704–2713).
- Jocher, G., Qiu, J., & Chaurasia, A. (2023). *Ultralytics YOLO* (Version 8.0.0) [Computer software]. AGPL-3.0. https://github.com/ultralytics/ultralytics
- Koch, C., Georgieva, K., Kasireddy, V., Akinci, B., & Fieguth, P. (2015). A review on computer vision based defect detection and condition assessment of concrete and asphalt civil infrastructure. *Advanced Engineering Informatics*, 29(2), 196–210.
- Koizumi, K., Murata, Y., Sakurai, A., Okada, Y., & Wakahara, T. (2026). Evaluation of training data selection strategies for automated concrete surface crack detection. *Artificial Intelligence and Data Science*, 7(2), 246–253.
- Medrano-Sánchez, E. J., & Fabian, M. C. (2025). Challenges and solutions in reinforcing self-built homes: experiences from Villa Maria del Triunfo, Lima, Peru. *Frontiers in Built Environment*, 11, 1711028.
- Ronneberger, O., Fischer, P., & Brox, T. (2015). U-Net: Convolutional networks for biomedical image segmentation. In *Medical Image Computing and Computer-Assisted Intervention – MICCAI 2015* (LNCS 9351, pp. 234–241). Springer.
- Spencer, B. F., Jr., Hoskere, V., & Narazaki, Y. (2019). Advances in computer vision-based civil infrastructure inspection and monitoring. *Engineering*, 5(2), 199–222.
- Thompson, D. J., Kouroussis, G., & Ntotsios, E. (2019). Modelling, simulation and evaluation of ground vibration caused by rail vehicles. *Vehicle System Dynamics*, 57(7), 936–983.
- Yekrangnia, M. (2023). Seismic vulnerability assessment of masonry residential buildings in the older parts of Tehran through fragility curves and basic RVS scores. *Buildings*, 13(2), 302.

## Author

**Pedro Juan Cavadia Ibañez**
Civil Engineer (B.Sc., M.Sc.) & Ph.D. Researcher in Materials Engineering — Universidad Industrial de Santander (UIS), Colombia
ORCID: [https://orcid.org/0009-0009-8062-609X](https://orcid.org/0009-0009-8062-609X)

Contributions are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).
VICORE_EOF

cat > 'CONTRIBUTING.md' <<'VICORE_EOF'
# Contributing to VICORE

Thank you for your interest in VICORE. The project is at the pre-launch, conceptual stage, so the most valuable contributions right now are reviews, field knowledge and critical feedback, not code.

## Who we are looking for

- **Civil and structural engineers**, especially in structural pathology, seismic assessment and repair: review the [triage decision matrix](docs/triage-decision-matrix.md), the thresholds and the recommended actions.
- **Master builders (*maestros de obra*) and local construction workers**: tell us how houses are really built in your area, which damage you see most often and which repair practices work or fail.
- **Researchers** in materials, structural health monitoring or community resilience: point out gaps, methods and real references.
- **Lightweight AI and mobile developers**: give feedback on the planned offline architecture (quantized models, TensorFlow Lite / ONNX, OpenCV calibration) and on low-end device constraints.
- **Community organizations and educators**: help us design field protocols and materials people can actually use.

## How to contribute

1. **Open an issue.** Use a clear title, for example `Matrix: diagonal cracks in RC beams` or `Card: ruler offset after printing`. Describe what you propose and why.
2. **Cite your sources.** When proposing a threshold or a rule, reference a real standard, guide or published study. If it comes from field experience, say so.
3. **Propose edits.** For text changes, you can edit a file directly on GitHub and open a pull request. Keep each pull request focused on one topic.
4. **Report printing problems.** If the scale card does not print at the correct size, tell us your printer, paper size and software.

## Ground rules

- **Safety over convenience.** Proposals that could turn a dangerous situation into a "safe" result need strong justification.
- **No commercial brands.** Recommendations must use generic technical specifications. Do not add product names, brands or companies.
- **No invented data.** Do not add accuracy figures, user numbers or case studies that do not exist.
- **Privacy.** Do not upload photos showing people, house numbers, location metadata or any information that could identify a household.
- **Respect.** Be kind and constructive. Field knowledge and academic knowledge are equally welcome.

## Licensing of contributions

By contributing you agree that:

- code contributions are licensed under the **MIT License**, and
- documentation, protocols, decision rules, images and data are licensed under **CC BY 4.0**.

## Contact

Maintainer: Pedro Juan Cavadia Ibañez — ORCID [0009-0009-8062-609X](https://orcid.org/0009-0009-8062-609X)
VICORE_EOF

cat > 'docs/triage-decision-matrix.md' <<'VICORE_EOF'
# VICORE Triage Decision Matrix — v0.1 (draft)

> **Status: initial proposal for expert review.** The thresholds and rules below have not been validated in the field. They will be reviewed by structural pathology experts and tested in the Q3 blind validation (Dec 2027 – Feb 2028). Do not use this matrix as the sole basis for safety decisions.
>
> **Citation convention:** author–date citations refer to Section 7. Items marked **†** are the author's own proposal, with no external source.

## 1. Purpose

This document describes the deterministic logic of Layer 3 of VICORE: how a crack-width measurement from the calibrated photo and the answers to a guided questionnaire are combined into a **probable cause**, a **risk level** (Green, Yellow or Red) and a **neutral recommended action**. Every output must be traceable to a written rule in this document †.

Crack evaluation needs both the crack and its cause: cracks may affect appearance only or indicate significant structural distress or lack of durability, and a lasting repair must address the cause (ACI Committee 224, 2007). The questionnaire exists to supply that context †.

## 2. Risk levels

The three levels mirror the three postings of the ATC-20 post-earthquake safety evaluation: INSPECTED, RESTRICTED USE and UNSAFE (Applied Technology Council, 2005). VICORE results are not official postings †.

| Level | Meaning † | General action † |
|---|---|---|
| 🟢 **Green — Preventive maintenance** | Damage appears non-structural or minor; no signs of active deterioration | Document, monitor, carry out basic maintenance |
| 🟡 **Yellow — Professional evaluation / strengthening** | Damage may affect durability or capacity, or its cause is unclear | Evaluation by a qualified structural engineer before repair or strengthening (ACI Committee 364, 2019); avoid adding loads |
| 🔴 **Red — Immediate evacuation** | Signs of possible loss of capacity or instability | Leave the area, keep others away, contact civil protection and a licensed structural engineer; temporary shoring only by qualified personnel |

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

| Structural element | Crack width (mm) | Associated symptoms | Risk level † | Recommended action (neutral) | Source of action |
|---|---|---|---|---|---|
| RC column | < 0.2 (< 0.15 coastal) | Fine surface cracks, no corrosion signs | 🟢 Green | Record with photo and date; repeat periodically †; protect surface from moisture | † |
| RC column | 0.2 – 1.0 | Crack along bar line, rust staining | 🟡 Yellow | Professional evaluation of corrosion and cover; repair typically involves removing damaged concrete, cleaning and protecting the steel, and patching with repair mortar | ACI Committee 546 (2023) |
| RC column | Any | Horizontal or diagonal crack, or crack at beam-column joint | 🟡 Yellow (🔴 Red if > 1.0 mm or progressing) | Structural evaluation of capacity; strengthening only under a design | ACI Committee 364 (2019) |
| RC column | Any | Spalling with exposed, corroded bars and visible section loss | 🔴 Red | Evacuate the surroundings; temporary shoring by qualified personnel; professional repair design | † |
| RC beam | < 0.2 (< 0.15 coastal) | Fine vertical cracks near mid-span, no deflection | 🟢 Green | Monitor; check for overload or water leaks above | † |
| RC beam | 0.2 – 1.0 | Vertical flexural cracks at mid-span, or longitudinal cracks with rust stains | 🟡 Yellow | Professional evaluation; reduce loads; if corrosion is confirmed, repair as for columns | ACI Committee 546 (2023) |
| RC beam | > 0.2 | Diagonal cracks near supports (possible shear cracking) | 🔴 Red if > 1.0 mm or with deflection; otherwise 🟡 Yellow | Do not load; shore if Red; structural evaluation and strengthening design | ACI Committee 364 (2019) |
| RC slab | < 0.2 (< 0.15 coastal) | Random map cracking, no deflection, no leaks | 🟢 Green | Monitor; seal surface against water ingress | ACI Committee 224 (2007) |
| RC slab | 0.2 – 1.0 | Cracks with dampness, efflorescence or rust stains on the underside | 🟡 Yellow | Find and stop the water source; professional evaluation of corrosion | ACI Committee 228 (2023) |
| RC slab | > 1.0 | Visible sagging, spalling of the underside, exposed bars | 🔴 Red | Clear the area below; temporary shoring; professional repair design | † |
| Confined masonry wall | < 1.0 | Fine cracks in plaster or along joints; tie-columns intact | 🟢 Green | Monitor; repair finishes; control moisture | Driscoll (1995), cat. 1 |
| Confined masonry wall | 1.0 – 3.0 | Diagonal (stair-step) cracks in the panel; tie-columns and bond beams intact | 🟡 Yellow | Professional evaluation; possible crack repair and wall strengthening with welded wire mesh and mortar overlay, under design | Tipacti & Rivas (2025) |
| Confined masonry wall | > 3.0, or any width with the listed symptoms | X-shaped cracking, cracks entering tie-columns, displaced units | 🔴 Red | Evacuate; temporary shoring; structural evaluation | † |
| Unreinforced masonry wall | < 1.0 | Fine vertical or stair-step cracks; wall plumb | 🟡 Yellow | Professional evaluation even for minor cracking, given the higher seismic vulnerability of URM | Yekrangnia (2023) |
| Unreinforced masonry wall | ≥ 1.0 | Cracks at corners or wall intersections, separation between walls, out-of-plane bulging | 🔴 Red | Evacuate; temporary bracing by qualified personnel; strengthening design | † |
| RC element (inland) | Any | Rust staining or cracking along bars with no coastal exposure (possible carbonation-induced corrosion) | 🟡 Yellow | Professional evaluation of cover depth and corrosion extent; repair as for coastal corrosion | ACI Committee 222 (2019); ACI Committee 546 (2023) |
| Masonry wall | Any | Damp band and efflorescence at wall base, crumbling units or mortar (possible rising damp with salts) | 🟢 Green if surface only; 🟡 Yellow if units or mortar are losing section | Identify water source; improve drainage; professional evaluation if material loss | Delgado et al. (2016) |
| Any element | No crack | Dampness or salt efflorescence only | 🟢 Green (🟡 Yellow if coastal with rust stains) | Identify and stop the moisture source; improve drainage and ventilation | ACI Committee 228 (2023) |

Materials are specified by performance class, never by product: for example, cement-based repair mortar class R3 or R4 per EN 1504-3, whose classes set minimum compressive strength (R3 ≥ 25 MPa, R4 ≥ 45 MPa) and adhesive bond (CEN, 2005) †.

Crack repair techniques that the engineer may consider include routing and sealing, stitching, additional reinforcement, drilling and plugging, gravity filling, grouting and drypacking (ACI Committee 224, 2007). VICORE does not prescribe them; it only points to professional evaluation †.

## 6. Decision flow †

```mermaid
flowchart TD
    S["Start inspection"] --> Q0{"Immediate Red flags?<br/>X-cracks, crushing, buckled bars,<br/>tilt, sagging, partial collapse"}
    Q0 -- "Yes" --> R["🔴 RED<br/>Evacuate and call civil protection<br/>and a structural engineer"]
    Q0 -- "No" --> C{"Scale card detected<br/>and image quality OK?"}
    C -- "No" --> C2["Retake photo"]
    C2 --> C3{"Still not OK?"}
    C3 -- "Yes" --> Y["🟡 YELLOW<br/>Professional evaluation"]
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
    F -- "Green" --> G["🟢 GREEN<br/>Preventive maintenance<br/>and monitoring"]
    F -- "Yellow" --> Y
    F -- "Red" --> R
```

## 7. References

- ACI — American Concrete Institute. (n.d.). *Technical questions: crack widths in reinforced concrete* (FAQ 906). Retrieved December 2026 from https://www.concrete.org/tools/frequentlyaskedquestions.aspx?faqid=906
- ACI Committee 222. (2019). *Guide to Protection of Reinforcing Steel in Concrete against Corrosion* (ACI 222R-19). American Concrete Institute.
- ACI Committee 224. (2001). *Control of Cracking in Concrete Structures* (ACI 224R-01). American Concrete Institute.
- ACI Committee 224. (2007). *Causes, Evaluation, and Repair of Cracks in Concrete Structures* (ACI 224.1R-07). American Concrete Institute.
- ACI Committee 228. (2023). *Visual Condition Survey of Concrete—Guide* (ACI PRC-228.4-23). American Concrete Institute.
- ACI Committee 364. (2019). *Guide for Assessment of Concrete Structures before Rehabilitation* (ACI 364.1R-19). American Concrete Institute.
- ACI Committee 546. (2023). *Concrete Repair—Guide* (ACI PRC-546-23). American Concrete Institute.
- Applied Technology Council. (1998). *Evaluation of Earthquake Damaged Concrete and Masonry Wall Buildings: Basic Procedures Manual* (FEMA 306). Federal Emergency Management Agency.
- Applied Technology Council. (2005). *Field Manual: Postearthquake Safety Evaluation of Buildings* (ATC-20-1, 2nd ed.). Applied Technology Council.
- ASCC — American Society of Concrete Contractors. (2011). *Cracks in Structural Concrete* (Position Statement #33).
- CEN. (2005). *EN 1504-3: Products and systems for the protection and repair of concrete structures — Part 3: Structural and non-structural repair*. European Committee for Standardization.
- Delgado, J. M. P. Q., Guimarães, A. S., de Freitas, V. P., Antepara, I., Kočí, V., & Černý, R. (2016). Salt damage and rising damp treatment in building structures. *Advances in Materials Science and Engineering*, 2016, 1280894.
- Driscoll, R. (1995). *Assessment of Damage in Low-Rise Buildings, with Particular Reference to Progressive Foundation Movement* (BRE Digest 251, rev. ed.). Building Research Establishment.
- Thompson, D. J., Kouroussis, G., & Ntotsios, E. (2019). Modelling, simulation and evaluation of ground vibration caused by rail vehicles. *Vehicle System Dynamics*, 57(7), 936–983.
- Tipacti, D., & Rivas, G. Y. (2025). Seismic vulnerability analysis using qualitative and quantitative methods and structural strengthening proposal for self-built dwellings in Latin American informal settlements. In *Proceedings of the International Conference on Civil, Structural and Transportation Engineering (ICCSTE 2025)*, Paper 324. Avestia Publishing.
- Yekrangnia, M. (2023). Seismic vulnerability assessment of masonry residential buildings in the older parts of Tehran through fragility curves and basic RVS scores. *Buildings*, 13(2), 302.

## 8. Open questions for reviewers

1. Are the width bands appropriate for confined masonry built with hollow clay units common in the region?
2. Should unreinforced masonry in high-seismic zones default to Yellow even without visible damage?
3. What monitoring interval should Green results recommend?
4. Which questionnaire items most reduce critical false negatives?

Please send comments through a GitHub issue. See [CONTRIBUTING.md](../CONTRIBUTING.md).
VICORE_EOF

cat > 'docs/field-sampling-plan.md' <<'VICORE_EOF'
# VICORE Field Workflow and Sampling Plan — v0.1 (draft)

> **Citation convention:** author–date citations refer to Section 6. Items marked **†** are the author's own proposal.

## 1. Field workflow

Each case follows four steps †. They mirror the assessment sequence described in ACI 364.1R-19 (preliminary assessment, field observation and condition survey, evaluation and final report), adapted to rapid triage (ACI Committee 364, 2019).

| Step | What happens | Output |
|---|---|---|
| 1. Visual survey (field) | Photos with the scale card, location of the element, questionnaire on material, exposure and progression | Calibrated images + field record |
| 2. Evaluation and diagnosis (office) | A structural pathology expert diagnoses the case **without seeing the software's result** † | Expert label (cause, risk level) |
| 3. Conclusion | The decision matrix gives cause, risk level and a neutral repair specification; it is compared with the expert label | Agreement / disagreement record |
| 4. Applied alternative (selected cases) | 3–5 controlled repairs or strengthening works, designed and supervised by a licensed engineer, with the owner's informed consent † | Before/after documentation |

**Maestros de obra are co-researchers, not subjects †.** They help word the questionnaire in their own terms, take part in step 1 alongside the author, carry out the step 4 works under the engineer's supervision, and are credited in the dataset.

The expert diagnosis in step 2 serves twice: as a training label and as the reference for validation. Blind diagnosis prevents the software from biasing the expert †.

## 2. Hazard families to sample

| Family | Typical visible signs | Basis |
|---|---|---|
| A. Seismic damage and settlement | Diagonal, X-shaped and stair-step cracks; displaced units | FEMA 306 (Applied Technology Council, 1998); BRE Digest 251 (Driscoll, 1995) |
| B. Reinforcement corrosion: chlorides (coastal) and carbonation | Rust staining, cracking along bars, spalling, exposed bars | ACI 222R-19 (ACI Committee 222, 2019) |
| C. Moisture and soluble salts in masonry | Efflorescence, damp patches, crumbling units and mortar at wall base | Delgado et al. (2016) |

**Railway or traffic vibration is not sampled as a cause family.** Reviews of railway ground vibration find it is generally far too low to cause structural or cosmetic damage to buildings (Thompson et al., 2019). It stays as a context question in the questionnaire, so that cracks near tracks are diagnosed by their actual cause †.

## 3. Sampling design

**Sampling unit: the structural element in a house, not the photo.** Several photos of the same element are correlated. Training, validation and test sets are split **by house**, never by photo, so that no house appears in more than one set †. Testing on unseen structures is the relevant check: crack detectors lose performance on structures not seen in training (Koizumi et al., 2026).

**Stratification** (Cochran, 1977): strata are hazard family (A, B, C) × typology (confined masonry, unreinforced masonry, reinforced concrete). Each family is sampled in **at least three localities** to capture variation in materials, light and workmanship †.

### 3.1 Validation sample (how many cases to judge the software)

The key safety metric is sensitivity for Red cases (the share of truly dangerous cases the software flags as Red). Following Buderer (1996), the number of positive cases needed is

n = z² · Se · (1 − Se) / d²

where Se is the expected sensitivity, d the desired precision and z = 1.96 for 95 % confidence. Assumed values below are the author's planning choices †.

| Target | Precision d | Cases needed |
|---|---|---|
| Sensitivity for Red = 0.95 | ± 0.05 | 73 Red cases |
| Specificity = 0.85 | ± 0.05 | 196 non-Red cases |
| Same targets | ± 0.07 | 38 Red / 100 non-Red |

The total depends on the share of Red cases among inspected elements (prevalence). At 30 % prevalence, ±0.05 precision needs about **280 cases**; at 20 %, about **365** †. The Q1 target of 300+ pathology records is consistent with this range; field sampling will deliberately include damaged areas so that Red cases are not too rare †.

### 3.2 Training data (how many images to teach the model)

There is no closed formula for training-set size. The plan uses a **learning curve**: train on growing subsets (e.g. 500, 1,000, 2,000, 3,000 images), fit performance against size, and stop adding data when the gain flattens. Learning curves of CNN classifiers typically follow an inverse power law, which allows the needed size to be predicted from small subsets (Cho et al., 2015). The 3,000-image target is a starting estimate to be checked against this curve †.

## 4. Repair specifications without brands

Repairs are specified by **performance class**, never by product. For concrete repair mortars, EN 1504-3 defines compressive strength classes R1 to R4 (R4 ≥ 45 MPa, R3 ≥ 25 MPa, R2 ≥ 15 MPa, R1 ≥ 10 MPa) together with adhesive bond requirements, and points to standard test methods such as EN 12190 for compressive strength (CEN, 2005). A VICORE specification therefore reads, for example: "cement-based repair mortar, class R3 or R4 per EN 1504-3, chloride content and bond as required for structural repair" †. Which class applies is decided by the supervising engineer.

## 5. Ethics in the field †

Written informed consent from owners; no faces, house numbers or GPS in shared data; a Red result in the field triggers an immediate referral to the local risk management office regardless of the study.

## 6. References

- ACI Committee 222. (2019). *Guide to Protection of Reinforcing Steel in Concrete against Corrosion* (ACI 222R-19). American Concrete Institute.
- ACI Committee 364. (2019). *Guide for Assessment of Concrete Structures before Rehabilitation* (ACI 364.1R-19). American Concrete Institute.
- Applied Technology Council. (1998). *Evaluation of Earthquake Damaged Concrete and Masonry Wall Buildings: Basic Procedures Manual* (FEMA 306). Federal Emergency Management Agency.
- Buderer, N. M. F. (1996). Statistical methodology: I. Incorporating the prevalence of disease into the sample size calculation for sensitivity and specificity. *Academic Emergency Medicine*, 3(9), 895–900. https://doi.org/10.1111/j.1553-2712.1996.tb03538.x
- CEN. (2005). *EN 1504-3: Products and systems for the protection and repair of concrete structures — Part 3: Structural and non-structural repair*. European Committee for Standardization.
- Cho, J., Lee, K., Shin, E., Choy, G., & Do, S. (2015). How much data is needed to train a medical image deep learning system to achieve necessary high accuracy? *arXiv:1511.06348*.
- Cochran, W. G. (1977). *Sampling Techniques* (3rd ed.). Wiley.
- Delgado, J. M. P. Q., Guimarães, A. S., de Freitas, V. P., Antepara, I., Kočí, V., & Černý, R. (2016). Salt damage and rising damp treatment in building structures. *Advances in Materials Science and Engineering*, 2016, 1280894. https://doi.org/10.1155/2016/1280894
- Driscoll, R. (1995). *Assessment of Damage in Low-Rise Buildings, with Particular Reference to Progressive Foundation Movement* (BRE Digest 251, rev. ed.). Building Research Establishment.
- Koizumi, K., Murata, Y., Sakurai, A., Okada, Y., & Wakahara, T. (2026). Evaluation of training data selection strategies for automated concrete surface crack detection. *Artificial Intelligence and Data Science*, 7(2), 246–253.
- Thompson, D. J., Kouroussis, G., & Ntotsios, E. (2019). Modelling, simulation and evaluation of ground vibration caused by rail vehicles. *Vehicle System Dynamics*, 57(7), 936–983. https://doi.org/10.1080/00423114.2019.1602274
VICORE_EOF

cat > 'assets/vicore-scale-card.svg' <<'VICORE_EOF'
<?xml version="1.0" encoding="UTF-8"?>
<svg xmlns="http://www.w3.org/2000/svg" width="85.6mm" height="53.98mm" viewBox="0 0 85.6 53.98">
  <title>VICORE Open Structural Scale Card</title>
  <desc>Printable calibration card, ISO/IEC 7810 ID-1 size (85.60 mm x 53.98 mm). Print at 100 % scale (no "fit to page"). Verify the 0-70 mm ruler with a physical ruler before field use. CC BY 4.0.</desc>
  <rect x="0" y="0" width="85.6" height="53.98" rx="3.18" ry="3.18" fill="#ffffff" stroke="#9e9e9e" stroke-width="0.15"/>
  <g id="fiducial-top-left">
    <rect x="1" y="1" width="6" height="6" fill="#000000"/>
    <rect x="2" y="2" width="4" height="4" fill="#ffffff"/>
    <rect x="2" y="2" width="2" height="2" fill="#000000"/>
  </g>
  <g id="fiducial-top-right">
    <rect x="78.6" y="1" width="6" height="6" fill="#000000"/>
    <rect x="79.6" y="2" width="4" height="4" fill="#ffffff"/>
    <rect x="81.6" y="2" width="2" height="2" fill="#000000"/>
  </g>
  <g id="fiducial-bottom-left">
    <rect x="1" y="46.98" width="6" height="6" fill="#000000"/>
    <rect x="2" y="47.98" width="4" height="4" fill="#ffffff"/>
    <rect x="2" y="49.98" width="2" height="2" fill="#000000"/>
  </g>
  <g id="fiducial-bottom-right">
    <rect x="78.6" y="46.98" width="6" height="6" fill="#000000"/>
    <rect x="79.6" y="47.98" width="4" height="4" fill="#ffffff"/>
    <rect x="81.6" y="49.98" width="2" height="2" fill="#000000"/>
  </g>
  <g id="ruler-0-70mm" stroke="#000000" stroke-width="0.12" stroke-linecap="butt">
    <line x1="7.8" y1="1.5" x2="77.8" y2="1.5"/>
    <line x1="7.8" y1="1.5" x2="7.8" y2="5.0"/>
    <line x1="8.8" y1="1.5" x2="8.8" y2="3.0"/>
    <line x1="9.8" y1="1.5" x2="9.8" y2="3.0"/>
    <line x1="10.8" y1="1.5" x2="10.8" y2="3.0"/>
    <line x1="11.8" y1="1.5" x2="11.8" y2="3.0"/>
    <line x1="12.8" y1="1.5" x2="12.8" y2="4.0"/>
    <line x1="13.8" y1="1.5" x2="13.8" y2="3.0"/>
    <line x1="14.8" y1="1.5" x2="14.8" y2="3.0"/>
    <line x1="15.8" y1="1.5" x2="15.8" y2="3.0"/>
    <line x1="16.8" y1="1.5" x2="16.8" y2="3.0"/>
    <line x1="17.8" y1="1.5" x2="17.8" y2="5.0"/>
    <line x1="18.8" y1="1.5" x2="18.8" y2="3.0"/>
    <line x1="19.8" y1="1.5" x2="19.8" y2="3.0"/>
    <line x1="20.8" y1="1.5" x2="20.8" y2="3.0"/>
    <line x1="21.8" y1="1.5" x2="21.8" y2="3.0"/>
    <line x1="22.8" y1="1.5" x2="22.8" y2="4.0"/>
    <line x1="23.8" y1="1.5" x2="23.8" y2="3.0"/>
    <line x1="24.8" y1="1.5" x2="24.8" y2="3.0"/>
    <line x1="25.8" y1="1.5" x2="25.8" y2="3.0"/>
    <line x1="26.8" y1="1.5" x2="26.8" y2="3.0"/>
    <line x1="27.8" y1="1.5" x2="27.8" y2="5.0"/>
    <line x1="28.8" y1="1.5" x2="28.8" y2="3.0"/>
    <line x1="29.8" y1="1.5" x2="29.8" y2="3.0"/>
    <line x1="30.8" y1="1.5" x2="30.8" y2="3.0"/>
    <line x1="31.8" y1="1.5" x2="31.8" y2="3.0"/>
    <line x1="32.8" y1="1.5" x2="32.8" y2="4.0"/>
    <line x1="33.8" y1="1.5" x2="33.8" y2="3.0"/>
    <line x1="34.8" y1="1.5" x2="34.8" y2="3.0"/>
    <line x1="35.8" y1="1.5" x2="35.8" y2="3.0"/>
    <line x1="36.8" y1="1.5" x2="36.8" y2="3.0"/>
    <line x1="37.8" y1="1.5" x2="37.8" y2="5.0"/>
    <line x1="38.8" y1="1.5" x2="38.8" y2="3.0"/>
    <line x1="39.8" y1="1.5" x2="39.8" y2="3.0"/>
    <line x1="40.8" y1="1.5" x2="40.8" y2="3.0"/>
    <line x1="41.8" y1="1.5" x2="41.8" y2="3.0"/>
    <line x1="42.8" y1="1.5" x2="42.8" y2="4.0"/>
    <line x1="43.8" y1="1.5" x2="43.8" y2="3.0"/>
    <line x1="44.8" y1="1.5" x2="44.8" y2="3.0"/>
    <line x1="45.8" y1="1.5" x2="45.8" y2="3.0"/>
    <line x1="46.8" y1="1.5" x2="46.8" y2="3.0"/>
    <line x1="47.8" y1="1.5" x2="47.8" y2="5.0"/>
    <line x1="48.8" y1="1.5" x2="48.8" y2="3.0"/>
    <line x1="49.8" y1="1.5" x2="49.8" y2="3.0"/>
    <line x1="50.8" y1="1.5" x2="50.8" y2="3.0"/>
    <line x1="51.8" y1="1.5" x2="51.8" y2="3.0"/>
    <line x1="52.8" y1="1.5" x2="52.8" y2="4.0"/>
    <line x1="53.8" y1="1.5" x2="53.8" y2="3.0"/>
    <line x1="54.8" y1="1.5" x2="54.8" y2="3.0"/>
    <line x1="55.8" y1="1.5" x2="55.8" y2="3.0"/>
    <line x1="56.8" y1="1.5" x2="56.8" y2="3.0"/>
    <line x1="57.8" y1="1.5" x2="57.8" y2="5.0"/>
    <line x1="58.8" y1="1.5" x2="58.8" y2="3.0"/>
    <line x1="59.8" y1="1.5" x2="59.8" y2="3.0"/>
    <line x1="60.8" y1="1.5" x2="60.8" y2="3.0"/>
    <line x1="61.8" y1="1.5" x2="61.8" y2="3.0"/>
    <line x1="62.8" y1="1.5" x2="62.8" y2="4.0"/>
    <line x1="63.8" y1="1.5" x2="63.8" y2="3.0"/>
    <line x1="64.8" y1="1.5" x2="64.8" y2="3.0"/>
    <line x1="65.8" y1="1.5" x2="65.8" y2="3.0"/>
    <line x1="66.8" y1="1.5" x2="66.8" y2="3.0"/>
    <line x1="67.8" y1="1.5" x2="67.8" y2="5.0"/>
    <line x1="68.8" y1="1.5" x2="68.8" y2="3.0"/>
    <line x1="69.8" y1="1.5" x2="69.8" y2="3.0"/>
    <line x1="70.8" y1="1.5" x2="70.8" y2="3.0"/>
    <line x1="71.8" y1="1.5" x2="71.8" y2="3.0"/>
    <line x1="72.8" y1="1.5" x2="72.8" y2="4.0"/>
    <line x1="73.8" y1="1.5" x2="73.8" y2="3.0"/>
    <line x1="74.8" y1="1.5" x2="74.8" y2="3.0"/>
    <line x1="75.8" y1="1.5" x2="75.8" y2="3.0"/>
    <line x1="76.8" y1="1.5" x2="76.8" y2="3.0"/>
    <line x1="77.8" y1="1.5" x2="77.8" y2="5.0"/>
  </g>
  <g id="ruler-labels" font-family="DejaVu Sans, Arial, Helvetica, sans-serif" font-size="2" fill="#000000" text-anchor="middle">
    <text x="7.8" y="7.4" text-anchor="start">0</text>
    <text x="17.8" y="7.4">10</text>
    <text x="27.8" y="7.4">20</text>
    <text x="37.8" y="7.4">30</text>
    <text x="47.8" y="7.4">40</text>
    <text x="57.8" y="7.4">50</text>
    <text x="67.8" y="7.4">60</text>
    <text x="77.8" y="7.4" text-anchor="end">70</text>
  </g>
  <text x="42.8" y="10.4" font-family="DejaVu Sans, Arial, Helvetica, sans-serif" font-size="1.7" fill="#000000" text-anchor="middle">mm</text>
  <g id="crack-width-comparator">
    <text x="42.8" y="14.2" font-family="DejaVu Sans, Arial, Helvetica, sans-serif" font-size="2" font-weight="bold" fill="#000000" text-anchor="middle">CRACK WIDTH COMPARATOR (mm)</text>
    <rect x="13.9" y="16" width="0.2" height="15" fill="#000000"/>
    <text x="14.0" y="34.4" font-family="DejaVu Sans, Arial, Helvetica, sans-serif" font-size="2.2" fill="#000000" text-anchor="middle">0.2</text>
    <rect x="25.25" y="16" width="0.5" height="15" fill="#000000"/>
    <text x="25.5" y="34.4" font-family="DejaVu Sans, Arial, Helvetica, sans-serif" font-size="2.2" fill="#000000" text-anchor="middle">0.5</text>
    <rect x="36.5" y="16" width="1.0" height="15" fill="#000000"/>
    <text x="37.0" y="34.4" font-family="DejaVu Sans, Arial, Helvetica, sans-serif" font-size="2.2" fill="#000000" text-anchor="middle">1.0</text>
    <rect x="47.5" y="16" width="2.0" height="15" fill="#000000"/>
    <text x="48.5" y="34.4" font-family="DejaVu Sans, Arial, Helvetica, sans-serif" font-size="2.2" fill="#000000" text-anchor="middle">2.0</text>
    <rect x="58.5" y="16" width="3.0" height="15" fill="#000000"/>
    <text x="60.0" y="34.4" font-family="DejaVu Sans, Arial, Helvetica, sans-serif" font-size="2.2" fill="#000000" text-anchor="middle">3.0</text>
    <rect x="69.0" y="16" width="5.0" height="15" fill="#000000"/>
    <text x="71.5" y="34.4" font-family="DejaVu Sans, Arial, Helvetica, sans-serif" font-size="2.2" fill="#000000" text-anchor="middle">5.0</text>
  </g>
  <text x="42.8" y="40.2" font-family="DejaVu Sans, Arial, Helvetica, sans-serif" font-size="2.5" font-weight="bold" fill="#000000" text-anchor="middle">VICORE Open Structural Scale Card — CC BY 4.0</text>
  <text x="42.8" y="44" font-family="DejaVu Sans, Arial, Helvetica, sans-serif" font-size="1.6" fill="#333333" text-anchor="middle">Print at 100 % (no scaling) · Check ruler before use · Not a professional assessment</text>
  <text x="42.8" y="51" font-family="DejaVu Sans, Arial, Helvetica, sans-serif" font-size="1.6" fill="#333333" text-anchor="middle">VICORE-structural-triage · v0.1 (pre-launch)</text>
</svg>
VICORE_EOF

git init -q -b main
git config user.name  >/dev/null || git config user.name  "Pedro Juan Cavadia Ibañez"
git config user.email >/dev/null || git config user.email "$(gh api user --jq '.id')+$(gh api user --jq '.login')@users.noreply.github.com"
git add .
git commit -q -m 'Initial public release: VICORE architecture, triage matrix, field sampling plan and scale card'
gh repo create "$REPO" --public --description "$DESC" --source . --remote origin --push
echo
echo "Done. Repository published:"
gh repo view "$REPO" --json url --jq .url
