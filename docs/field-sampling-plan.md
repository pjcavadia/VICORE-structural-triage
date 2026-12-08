# VICORE field workflow and sampling plan, v0.2 (draft)

> **Status: pre-launch plan.** No sampling has started. The photo and record counts below are targets, and the sample sizes are planning calculations with assumed inputs. Author and year citations refer to Section 8. Items marked **†** are the author's own proposal.

## 1. Field workflow

Each case follows four steps †. They mirror the sequence in ACI 364.1R-19 (preliminary assessment, field observation and condition survey, evaluation, report), adapted to rapid triage (ACI Committee 364, 2019).

| Step | What happens | Output |
|---|---|---|
| 1. Visual survey (field) | Photos with the scale card, location of the element, questions on the house and the symptom | Calibrated images and a record row |
| 2. Evaluation (office) | A structural pathology expert labels the case without seeing the engine result † | Expert label: agents and level |
| 3. Engine result | The rules return a level, agents and actions, which are compared with the expert label | Agreement record |
| 4. Retrofit pilot (selected cases) | 3 to 5 repairs or strengthening works designed and supervised by a licensed engineer, with the owner's informed consent † | Before and after documentation |

Maestros de obra take part as co-researchers: they help word the questions, join step 1 and carry out step 4 under the engineer †. Record fields and consent are in [field-clinical-record.md](field-clinical-record.md).

## 2. What is sampled

Cases are grouped by pathology agent and by typology, in line with [the matrix](triage-decision-matrix.md).

| Agent | Typical visible signs | Basis |
|---|---|---|
| Mechanical and geotechnical | Cracks with settlement, added load, walls retaining soil, concrete members | Driscoll (1995); USACE (1989) |
| Seismic and unconfined | Diagonal, X-shaped and stair-step cracks, displaced units, missing confinement | Applied Technology Council (1998) |
| Chemical and coastal | Rust stains, cracks along bars, spalling, exposed bars | ACI Committee 222 (2019) |
| Hydraulic and climatic | Efflorescence, damp patches, crumbling units and mortar at the wall base | Delgado et al. (2016) |

Typologies are confined masonry, unconfined masonry, reinforced concrete, and timber and nails. Railway or traffic vibration is not a sampling stratum: ground vibration from rail vehicles is generally far too low to cause structural or cosmetic damage (Thompson et al., 2019). It stays as context, so cracks near tracks are read by their own pattern †.

## 3. Sampling design

**Unit.** The unit is the element in a house, not the photo, because photos of one element are correlated. The data are split by house into a development set and a validation set that nobody touches until the blind validation in Q3, so that no house appears in both †. Detectors lose accuracy on structures unseen in training (Koizumi et al., 2026), which is why the split matters.

**Strata.** Cases are stratified by agent and typology (Cochran, 1977). Each stratum is sampled in at least three localities to capture variation in materials, light and workmanship †. Pilot municipalities are not chosen yet; the aim is to cover the Caribbean coast, the Pacific coast and the interior †. The pilot municipality and the community partners are not yet confirmed.

### 3.1 Validation sample

The main safety metric is sensitivity for serious cases. The positive class is defined as an expert label of Level 3 or 4 †, which is the group that needs an engineer; Level 4 alone will be reported separately with a wider interval. A critical false negative is a case the expert labels 3 or 4 and the engine labels 1 or 2. Following Buderer (1996), the number of positive cases for a target sensitivity Se and precision d is

n = z² · Se · (1 − Se) / d²,

with z = 1.96 for 95 % confidence. The targets below are the author's planning values †.

| Target | Precision d | Cases needed |
|---|---|---|
| Sensitivity 0.95 | ± 0.05 | 73 positive cases |
| Specificity 0.85 | ± 0.05 | 196 negative cases |
| Same targets | ± 0.07 | 38 positive, 100 negative |

The total depends on prevalence. At 30 % prevalence of positives and ± 0.05, about 280 cases are needed (196 divided by 0.7); at 20 %, about 365 (73 divided by 0.2). The target of 300 or more records is inside that range, and field sampling will deliberately include damaged houses so that positives are not rare †.

### 3.2 Photos for training the vision model

No closed formula gives the number of training images. The plan uses a learning curve: train on growing subsets (for example 500, 1,000, 2,000 and 3,000 photos), fit performance against size and stop adding photos when the gain flattens. Learning curves of CNN classifiers tend to follow an inverse power law (Cho et al., 2015). That study used medical images, so its transfer to cracks is an assumption †. The target of 3,000 labelled photos is a starting estimate to be checked against the curve †. Two labellers will mark a subset of photos, and their agreement will be reported †.

## 4. Repair specifications

Repairs are specified by performance class and never by brand. For repair mortars, EN 1504-3 defines classes R1 to R4 with minimum compressive strengths of 10, 15, 25 and 45 MPa, plus adhesive bond requirements (CEN, 2005). The supervising engineer chooses the class †.

## 5. Ethics

Written informed consent comes first; shared data carry no faces, house numbers or location. A Level 4 finding in the field leads to an immediate referral to the local risk-management office, whatever the study design. The author's position is that no ethics committee review applies, because the work is training and the community is not the object of study †; the supervisors and the university confirm this before the first visit. Photos and records of a household are personal data, so Colombian data-protection rules (Congreso de la República de Colombia, 2012) apply to how they are stored and shared †.

## 6. Limits

The sample comes from houses whose owners agree to a visit. Prevalence of serious cases is unknown until the first visits, so the totals above may change. The width bands are tested only in the blind validation.

## 7. Timeline

Q1 (June to August 2027): protocol, consent form, card tests, first visits. Q2 (September to November 2027): model v0.1 and closed app. Q3 (December 2027 to February 2028): blind validation and retrofit pilots. Q4 (March to May 2028): public release.

## 8. References

- ACI Committee 222. (2019). *Guide to Protection of Reinforcing Steel in Concrete against Corrosion* (ACI 222R-19). American Concrete Institute. https://www.concrete.org/publications/internationalconcreteabstractsportal/m/details/id/51716841
- ACI Committee 364. (2019). *Guide for Assessment of Concrete Structures before Rehabilitation* (ACI 364.1R-19). American Concrete Institute. https://www.concrete.org/publications/internationalconcreteabstractsportal/m/details/id/51716822
- Applied Technology Council. (1998). *Evaluation of Earthquake Damaged Concrete and Masonry Wall Buildings: Basic Procedures Manual* (FEMA 306). Federal Emergency Management Agency. https://www.atcouncil.org/files/FEMA306.pdf
- Buderer, N. M. F. (1996). Statistical methodology: I. Incorporating the prevalence of disease into the sample size calculation for sensitivity and specificity. *Academic Emergency Medicine*, 3(9), 895–900. https://doi.org/10.1111/j.1553-2712.1996.tb03538.x
- CEN. (2005). *EN 1504-3: Products and systems for the protection and repair of concrete structures — Part 3: Structural and non-structural repair*. European Committee for Standardization.
- Cho, J., Lee, K., Shin, E., Choy, G., & Do, S. (2015). How much data is needed to train a medical image deep learning system to achieve necessary high accuracy? *arXiv:1511.06348*. https://arxiv.org/abs/1511.06348
- Cochran, W. G. (1977). *Sampling Techniques* (3rd ed.). Wiley.
- Congreso de la República de Colombia. (2012). *Ley 1581 de 2012, por la cual se dictan disposiciones generales para la protección de datos personales*.
- Delgado, J. M. P. Q., Guimarães, A. S., de Freitas, V. P., Antepara, I., Kočí, V., & Černý, R. (2016). Salt damage and rising damp treatment in building structures. *Advances in Materials Science and Engineering*, 2016, 1280894. https://doi.org/10.1155/2016/1280894
- Driscoll, R. (1995). *Assessment of Damage in Low-Rise Buildings, with Particular Reference to Progressive Foundation Movement* (BRE Digest 251, rev. ed.). Building Research Establishment. https://bregroup.com/store/bookshop/assessment-of-damage-in-low-rise-buildings-progressive-foundation-movement-revised-1995-dg-251
- Koizumi, K., Murata, Y., Sakurai, A., Okada, Y., & Wakahara, T. (2026). Evaluation of training data selection strategies for automated concrete surface crack detection. *Artificial Intelligence and Data Science*, 7(2), 246–253. https://www.jstage.jst.go.jp/article/jsceiii/7/2/7_246/_article/-char/en
- Thompson, D. J., Kouroussis, G., & Ntotsios, E. (2019). Modelling, simulation and evaluation of ground vibration caused by rail vehicles. *Vehicle System Dynamics*, 57(7), 936–983. https://doi.org/10.1080/00423114.2019.1602274
- U.S. Army Corps of Engineers. (1989). *Retaining and flood walls* (EM 1110-2-2502). Department of the Army. https://apps.dtic.mil/sti/pdfs/ADA402907.pdf
