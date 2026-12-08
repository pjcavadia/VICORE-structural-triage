# VICORE architecture (draft)

> **Status: pre-launch design.** VICORE has no active users, no trained model and no released app. This page describes what is planned and which parts exist as drafts. Author and year citations refer to the list at the end. Items marked **†** are the author's own proposal.

## 1. Why two layers

The same mark on a wall can have different causes: a leak, a retaining load, missing confinement or a corroding bar. A model that looks at pixels cannot tell them apart, and a bare label such as "crack" does not say what to do. Crack evaluation needs both the mark and its cause, and a lasting repair has to address the cause (ACI Committee 224, 2007). VICORE therefore splits the work †:

- **Layer 1** reads the photo. It names the symptom and measures its width.
- **Layer 2** reads the symptom together with a few questions about the house and returns a level of action.

The split has a second reason. A vision model is a statistical object that cannot explain itself, while a rule can be read, disputed and corrected by an engineer. Keeping the safety decision in Layer 2 means that every output traces to a written rule †.

## 2. Overview

```mermaid
flowchart LR
    A["Photo with scale card"] --> L1
    subgraph L1["Layer 1: vision, on the phone"]
      B["Detector: fissure, crack, damp or salt, rust or spalling"]
      C["OpenCV: card detection, homography, width in mm"]
    end
    L1 --> D["Symptom + width band"]
    Q["Quick questions about the house"] --> L2
    P["Country profile: width bands, clauses"] --> L2
    D --> L2
    subgraph L2["Layer 2: pathology agents, rules"]
      E["Normalise fissure or crack"]
      F["Rules of four agents"]
      G["Highest level wins; +1 if new or growing"]
    end
    L2 --> H["Level 1 to 4, actions, advisories"]
```

## 3. Layer 1: vision

**Classes.** The model reports four superficial classes: `fissure`, `crack`, `damp_salt` and `rust_spalling`. A fissure is a mark in the finish with no sign of going through the element; a crack is deeper and often diagonal, stair-stepped or along joints. The literature places the boundary near 1 mm, a guide value known here only through a secondary citation (Broto, 2006, as cited in Callejas Ch. et al., 2018). The rules treat that limit as a guide, not a threshold: Layer 2 re-labels a fissure as a crack when it has a structural pattern or measures 1.0 mm or more.

**Model.** The target is a quantized network in TensorFlow Lite or ONNX format that runs on basic Android phones. Candidate backbones are MobileNets, built for mobile vision (Howard et al., 2017), and U-Net for pixel-level segmentation (Ronneberger et al., 2015). Integer quantization allows on-device inference with accuracy close to floating point on typical mobile CPUs (Jacob et al., 2018). One licensing point is open: YOLOv8 is distributed under AGPL-3.0 (Jocher et al., 2023), which conflicts with the MIT license planned for VICORE code, so the detector will be chosen among permissively licensed options †.

**Width measurement.** The user photographs the mark with a printed card of ISO/IEC 7810 ID-1 size (85.60 by 53.98 mm). OpenCV finds the card through four fiducial markers (Garrido-Jurado et al., 2014) and computes the homography between the card plane and the image (Hartley & Zisserman, 2004), which converts pixels to millimetres. The card also carries a 0 to 70 mm ruler and comparator marks at 0.2, 0.5, 1.0, 2.0, 3.0 and 5.0 mm, so the width can be read by eye if the software fails. The file is [`assets/vicore-scale-card.svg`](../assets/vicore-scale-card.svg). If the card is not found after one retake, the width is "unmeasured" and rule G-02 sends the case to Level 3. Measurement error on rough plaster, uneven light and cards that are not flat is unknown and will be estimated from paired photo and gauge readings in the field protocol.

## 4. Layer 2: pathology agents and rules

A case meets between 6 and 12 of the 16 questions, depending on the symptom and the element. Questions marked safety critical cannot be skipped, and "I do not know" resolves to the cautious value. Three questions that one visit cannot answer (progression, signs of settlement, added load) resolve to the neutral value instead; this is a deliberate choice that reviewers are asked to judge.

The engine runs in a fixed order: resolve unknown answers, place the width in a band, derive confinement, normalise fissure and crack, test every rule, take the highest level, apply the one-step raise for new or growing marks, and collect actions and advisories. If no rule matches, the case gets Level 3 with a `coverage_gap` flag. The order and every rule are in [`rules/co-nsr10/matrix.yaml`](../rules/co-nsr10/matrix.yaml) and explained in [`rules/README.md`](../rules/README.md).

| Agent | Looks at |
|---|---|
| `mechanical_geotechnical` | Soil pushing on walls (including a divisory wall that holds the neighbour's higher fill), settlement, added load, concrete elements |
| `seismic_unconfined` | Confinement, load-bearing and divisory walls, columns, beams, timber |
| `chemical_coastal` | Carbonation, chlorides, efflorescence, corrosion of bars |
| `hydraulic_climatic` | Leaks from tanks and pipes, downspouts, rain, rising damp |

| Level † | Meaning | Analogy in ATC-20 |
|---|---|---|
| 1 | Minor, safe repair at home | INSPECTED |
| 2 | Job for a maestro de obra | INSPECTED |
| 3 | A structural engineer must inspect | RESTRICTED USE |
| 4 | Evacuate; shoring only by qualified personnel under an engineer | UNSAFE |

The analogy follows the three postings of the post-earthquake evaluation manual (Applied Technology Council, 2005). VICORE results are not official postings and the tool never recommends demolition †. The reasoning behind each rule is in the [decision matrix](triage-decision-matrix.md).

## 5. Country modules

Everything that depends on a country lives in a folder such as `rules/co-nsr10/`: width-band edges, clause numbers, the seismic lookup, repair classes and open parameters. Version 1.0 is calibrated for Colombian self-built houses of one and two storeys and for NSR-10 Title E (AIS, 2010). A crack detector loses accuracy on structures unlike its training set (Koizumi et al., 2026), so a new country needs a small local photo sample and a review by a local expert; the steps are in [`rules/README.md`](../rules/README.md).

## 6. Offline operation and data

Both layers run on the phone, and the app is planned to work with no connection †. Sharing images is opt-in. Photos used for the open dataset have location metadata removed, and no faces or house numbers are kept. The field protocol and the clinical record are in [field-clinical-record.md](field-clinical-record.md).

## 7. Status of each component

| Component | Today | Planned |
|---|---|---|
| Rules, matrix v0.2 | Draft, no expert review yet | Expert review in Q1 |
| Scale card | File available, not tested in the field | Print and field tests in Q1 |
| Vision model | Not trained | Quantized v0.1 in Q2 |
| Android app | Not built | Closed offline version in Q2; public v1.0 in Q4 |
| Dataset | Collection not started | 3,000+ photos and 300+ clinical records, open under CC BY 4.0 |
| Rule checker | Runs locally, not published | Decision pending |

## 8. Open questions

1. How much does the card width measurement err on rough plaster and with the card not lying flat?
2. Which permissively licensed detector reaches usable accuracy on a low-end phone?
3. Are 6 to 12 questions acceptable to users in the field, or do they need to be shorter?

## 9. References

- ACI Committee 224. (2007). *Causes, Evaluation, and Repair of Cracks in Concrete Structures* (ACI 224.1R-07). American Concrete Institute. https://www.concrete.org/publications/internationalconcreteabstractsportal/m/details/id/18555
- AIS — Asociación Colombiana de Ingeniería Sísmica. (2010). *Reglamento colombiano de construcción sismo resistente NSR-10: Título E, Casas de uno y dos pisos*. https://www.idrd.gov.co/sites/default/files/documentos/Construcciones/5titulo-e-nsr-100.pdf
- Applied Technology Council. (2005). *Field Manual: Postearthquake Safety Evaluation of Buildings* (ATC-20-1, 2nd ed.). Applied Technology Council. https://store.atcouncil.org/products/field-manual-postearthquake-safety-evaluation-of-buildings-2nd-edition
- Callejas Ch., N., Buitrago A., J. S., & Moreno E., D. L. (2018). What are the factors that determine the origin of cracks? *Tekhnê*, 15(2), 13–22. https://revistas.udistrital.edu.co/index.php/tekhne/article/download/14883/14818/73617
- Garrido-Jurado, S., Muñoz-Salinas, R., Madrid-Cuevas, F. J., & Marín-Jiménez, M. J. (2014). Automatic generation and detection of highly reliable fiducial markers under occlusion. *Pattern Recognition*, 47(6), 2280–2292. https://doi.org/10.1016/j.patcog.2014.01.005
- Hartley, R., & Zisserman, A. (2004). *Multiple View Geometry in Computer Vision* (2nd ed.). Cambridge University Press. https://www.cambridge.org/core/books/multiple-view-geometry-in-computer-vision/0B6F289C78B2B23F596CAA76D3D43F7A
- Howard, A. G., Zhu, M., Chen, B., Kalenichenko, D., Wang, W., Weyand, T., Andreetto, M., & Adam, H. (2017). MobileNets: Efficient convolutional neural networks for mobile vision applications. *arXiv:1704.04861*. https://arxiv.org/abs/1704.04861
- Jacob, B., Kligys, S., Chen, B., Zhu, M., Tang, M., Howard, A., Adam, H., & Kalenichenko, D. (2018). Quantization and training of neural networks for efficient integer-arithmetic-only inference. In *Proceedings of the IEEE Conference on Computer Vision and Pattern Recognition (CVPR)* (pp. 2704–2713). https://doi.org/10.1109/CVPR.2018.00286
- Jocher, G., Qiu, J., & Chaurasia, A. (2023). *Ultralytics YOLO* (Version 8.0.0) [Computer software]. AGPL-3.0. https://github.com/ultralytics/ultralytics
- Koizumi, K., Murata, Y., Sakurai, A., Okada, Y., & Wakahara, T. (2026). Evaluation of training data selection strategies for automated concrete surface crack detection. *Artificial Intelligence and Data Science*, 7(2), 246–253. https://www.jstage.jst.go.jp/article/jsceiii/7/2/7_246/_article/-char/en
- Ronneberger, O., Fischer, P., & Brox, T. (2015). U-Net: Convolutional networks for biomedical image segmentation. In *Medical Image Computing and Computer-Assisted Intervention – MICCAI 2015* (LNCS 9351, pp. 234–241). Springer. https://doi.org/10.1007/978-3-319-24574-4_28
