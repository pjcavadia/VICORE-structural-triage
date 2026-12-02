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

Visual inspection is the established first step in condition assessment of concrete structures (ACI Committee 228, 2023; Koch et al., 2015), and computer vision has been widely studied as a way to automate parts of it (Spencer et al., 2019). In Colombia, only two of every five new homes go through the formal market; the rest are built with no legal procedure or formal design (Hausler Strand & Caballero, 2015), usually by *maestros de obra*, builders skilled by experience rather than formal engineering training †. VICORE proposes † to bring a first, conservative level of structural triage to these builders, the families who hire them and community leaders using a low- or mid-range smartphone that works **without internet access**. The tool combines lightweight computer vision, a physical calibration card for millimetre measurements, and a deterministic, auditable rule engine. Its output is a probable cause, a risk level and the next step: a repair the family can safely make, a job for a maestro de obra, an engineer's assessment, or leaving the house while an engineer decides between strengthening and demolition †.

VICORE does **not** replace a licensed structural engineer. It is designed to tell people what they can fix themselves, when they need a maestro de obra, when they need an engineer, and how urgently †.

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
2. **Three risk levels, four ways to act.** The Green / Yellow / Red scale mirrors the three postings used in post-earthquake safety evaluation (INSPECTED, RESTRICTED USE, UNSAFE) in the ATC-20 procedures (Applied Technology Council, 2005). Each level says who acts: Green, the family or a maestro de obra; Yellow, a structural engineer; Red, leave the house while an engineer decides between strengthening and demolition †. VICORE results are not official postings, and VICORE never recommends demolition by itself †.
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

- ACI Committee 222. (2019). *Guide to Protection of Reinforcing Steel in Concrete against Corrosion* (ACI 222R-19). American Concrete Institute. https://www.concrete.org/publications/internationalconcreteabstractsportal/m/details/id/51716841
- ACI Committee 224. (2001). *Control of Cracking in Concrete Structures* (ACI 224R-01). American Concrete Institute. https://www.concrete.org/publications/internationalconcreteabstractsportal/m/details/id/10632
- ACI Committee 224. (2007). *Causes, Evaluation, and Repair of Cracks in Concrete Structures* (ACI 224.1R-07). American Concrete Institute. https://www.concrete.org/publications/internationalconcreteabstractsportal/m/details/id/18555
- ACI Committee 228. (2023). *Visual Condition Survey of Concrete—Guide* (ACI PRC-228.4-23; supersedes ACI 201.1R-08). American Concrete Institute. https://www.concrete.org/Portals/0/Files/PDF/Previews/228.4-23_preview.pdf
- ACI Committee 364. (2019). *Guide for Assessment of Concrete Structures before Rehabilitation* (ACI 364.1R-19). American Concrete Institute. https://www.concrete.org/publications/internationalconcreteabstractsportal/m/details/id/51716822
- AIS — Asociación Colombiana de Ingeniería Sísmica. (2010). *Reglamento Colombiano de Construcción Sismo Resistente NSR-10, Título E: Casas de uno y dos pisos*. Ministerio de Ambiente, Vivienda y Desarrollo Territorial, Colombia. https://www.idrd.gov.co/sites/default/files/documentos/Construcciones/5titulo-e-nsr-100.pdf
- Applied Technology Council. (1998). *Evaluation of Earthquake Damaged Concrete and Masonry Wall Buildings: Basic Procedures Manual* (FEMA 306). Federal Emergency Management Agency. https://www.atcouncil.org/files/FEMA306.pdf
- Applied Technology Council. (2005). *Field Manual: Postearthquake Safety Evaluation of Buildings* (ATC-20-1, 2nd ed.). Applied Technology Council. https://store.atcouncil.org/products/field-manual-postearthquake-safety-evaluation-of-buildings-2nd-edition
- Driscoll, R. (1995). *Assessment of Damage in Low-Rise Buildings, with Particular Reference to Progressive Foundation Movement* (BRE Digest 251, rev. ed.). Building Research Establishment. https://bregroup.com/store/bookshop/assessment-of-damage-in-low-rise-buildings-progressive-foundation-movement-revised-1995-dg-251
- FEMA. (2015). *Rapid Visual Screening of Buildings for Potential Seismic Hazards: A Handbook* (FEMA P-154, 3rd ed.). Federal Emergency Management Agency. https://www.fema.gov/media-library/assets/documents/15212
- CEN. (2005). *EN 1504-3: Products and systems for the protection and repair of concrete structures — Part 3: Structural and non-structural repair*. European Committee for Standardization.
- ISO/IEC. (2019). *Identification cards — Physical characteristics* (ISO/IEC 7810:2019). International Organization for Standardization.

**Scientific literature**

- Archbold, J., Carrillo, J., Orjuela Mejia, J., & Piedrahita, J. (2025). Seismic fragility assessment of confined masonry houses in Colombia. *Earthquake Spectra*. https://doi.org/10.1177/87552930251378782
- Cha, Y.-J., Choi, W., & Büyüköztürk, O. (2017). Deep learning-based crack damage detection using convolutional neural networks. *Computer-Aided Civil and Infrastructure Engineering*, 32(5), 361–378. https://doi.org/10.1111/mice.12263
- Delgado, J. M. P. Q., Guimarães, A. S., de Freitas, V. P., Antepara, I., Kočí, V., & Černý, R. (2016). Salt damage and rising damp treatment in building structures. *Advances in Materials Science and Engineering*, 2016, 1280894. https://doi.org/10.1155/2016/1280894
- Garrido-Jurado, S., Muñoz-Salinas, R., Madrid-Cuevas, F. J., & Marín-Jiménez, M. J. (2014). Automatic generation and detection of highly reliable fiducial markers under occlusion. *Pattern Recognition*, 47(6), 2280–2292. https://doi.org/10.1016/j.patcog.2014.01.005
- Hartley, R., & Zisserman, A. (2004). *Multiple View Geometry in Computer Vision* (2nd ed.). Cambridge University Press. https://www.cambridge.org/core/books/multiple-view-geometry-in-computer-vision/0B6F289C78B2B23F596CAA76D3D43F7A
- Hausler Strand, E., & Caballero, J. (2015, October). How Colombia is preparing for its next earthquake. *World Economic Forum*. https://www.weforum.org/stories/2015/10/how-colombia-is-preparing-for-its-next-earthquake/
- Howard, A. G., Zhu, M., Chen, B., Kalenichenko, D., Wang, W., Weyand, T., Andreetto, M., & Adam, H. (2017). MobileNets: Efficient convolutional neural networks for mobile vision applications. *arXiv:1704.04861*. https://arxiv.org/abs/1704.04861
- Jacob, B., Kligys, S., Chen, B., Zhu, M., Tang, M., Howard, A., Adam, H., & Kalenichenko, D. (2018). Quantization and training of neural networks for efficient integer-arithmetic-only inference. In *Proceedings of the IEEE Conference on Computer Vision and Pattern Recognition (CVPR)* (pp. 2704–2713). https://doi.org/10.1109/CVPR.2018.00286
- Jocher, G., Qiu, J., & Chaurasia, A. (2023). *Ultralytics YOLO* (Version 8.0.0) [Computer software]. AGPL-3.0. https://github.com/ultralytics/ultralytics
- Koch, C., Georgieva, K., Kasireddy, V., Akinci, B., & Fieguth, P. (2015). A review on computer vision based defect detection and condition assessment of concrete and asphalt civil infrastructure. *Advanced Engineering Informatics*, 29(2), 196–210. https://doi.org/10.1016/j.aei.2015.01.008
- Koizumi, K., Murata, Y., Sakurai, A., Okada, Y., & Wakahara, T. (2026). Evaluation of training data selection strategies for automated concrete surface crack detection. *Artificial Intelligence and Data Science*, 7(2), 246–253. https://www.jstage.jst.go.jp/article/jsceiii/7/2/7_246/_article/-char/en
- Medrano-Sánchez, E. J., & Fabian, M. C. (2025). Challenges and solutions in reinforcing self-built homes: experiences from Villa Maria del Triunfo, Lima, Peru. *Frontiers in Built Environment*, 11, 1711028. https://doi.org/10.3389/fbuil.2025.1711028
- Ronneberger, O., Fischer, P., & Brox, T. (2015). U-Net: Convolutional networks for biomedical image segmentation. In *Medical Image Computing and Computer-Assisted Intervention – MICCAI 2015* (LNCS 9351, pp. 234–241). Springer. https://doi.org/10.1007/978-3-319-24574-4_28
- Spencer, B. F., Jr., Hoskere, V., & Narazaki, Y. (2019). Advances in computer vision-based civil infrastructure inspection and monitoring. *Engineering*, 5(2), 199–222. https://doi.org/10.1016/j.eng.2018.11.030
- Thompson, D. J., Kouroussis, G., & Ntotsios, E. (2019). Modelling, simulation and evaluation of ground vibration caused by rail vehicles. *Vehicle System Dynamics*, 57(7), 936–983. https://doi.org/10.1080/00423114.2019.1602274
- Yekrangnia, M. (2023). Seismic vulnerability assessment of masonry residential buildings in the older parts of Tehran through fragility curves and basic RVS scores. *Buildings*, 13(2), 302. https://doi.org/10.3390/buildings13020302

## Author

**Pedro Juan Cavadia Ibañez**
Civil Engineer (B.Sc., M.Sc.) & Ph.D. Researcher in Materials Engineering — Universidad Industrial de Santander (UIS), Colombia
ORCID: [https://orcid.org/0009-0009-8062-609X](https://orcid.org/0009-0009-8062-609X)

Contributions are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).
