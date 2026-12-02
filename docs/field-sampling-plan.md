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

- ACI Committee 222. (2019). *Guide to Protection of Reinforcing Steel in Concrete against Corrosion* (ACI 222R-19). American Concrete Institute. https://www.concrete.org/publications/internationalconcreteabstractsportal/m/details/id/51716841
- ACI Committee 364. (2019). *Guide for Assessment of Concrete Structures before Rehabilitation* (ACI 364.1R-19). American Concrete Institute. https://www.concrete.org/publications/internationalconcreteabstractsportal/m/details/id/51716822
- Applied Technology Council. (1998). *Evaluation of Earthquake Damaged Concrete and Masonry Wall Buildings: Basic Procedures Manual* (FEMA 306). Federal Emergency Management Agency. https://www.atcouncil.org/files/FEMA306.pdf
- Buderer, N. M. F. (1996). Statistical methodology: I. Incorporating the prevalence of disease into the sample size calculation for sensitivity and specificity. *Academic Emergency Medicine*, 3(9), 895–900. https://doi.org/10.1111/j.1553-2712.1996.tb03538.x
- CEN. (2005). *EN 1504-3: Products and systems for the protection and repair of concrete structures — Part 3: Structural and non-structural repair*. European Committee for Standardization.
- Cho, J., Lee, K., Shin, E., Choy, G., & Do, S. (2015). How much data is needed to train a medical image deep learning system to achieve necessary high accuracy? *arXiv:1511.06348*. https://arxiv.org/abs/1511.06348
- Cochran, W. G. (1977). *Sampling Techniques* (3rd ed.). Wiley.
- Delgado, J. M. P. Q., Guimarães, A. S., de Freitas, V. P., Antepara, I., Kočí, V., & Černý, R. (2016). Salt damage and rising damp treatment in building structures. *Advances in Materials Science and Engineering*, 2016, 1280894. https://doi.org/10.1155/2016/1280894
- Driscoll, R. (1995). *Assessment of Damage in Low-Rise Buildings, with Particular Reference to Progressive Foundation Movement* (BRE Digest 251, rev. ed.). Building Research Establishment. https://bregroup.com/store/bookshop/assessment-of-damage-in-low-rise-buildings-progressive-foundation-movement-revised-1995-dg-251
- Koizumi, K., Murata, Y., Sakurai, A., Okada, Y., & Wakahara, T. (2026). Evaluation of training data selection strategies for automated concrete surface crack detection. *Artificial Intelligence and Data Science*, 7(2), 246–253. https://www.jstage.jst.go.jp/article/jsceiii/7/2/7_246/_article/-char/en
- Thompson, D. J., Kouroussis, G., & Ntotsios, E. (2019). Modelling, simulation and evaluation of ground vibration caused by rail vehicles. *Vehicle System Dynamics*, 57(7), 936–983. https://doi.org/10.1080/00423114.2019.1602274
