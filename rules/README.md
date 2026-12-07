# VICORE rules

> VICORE is pre-launch: 0 active users, no released app, no trained model and no field data. The files in this folder are drafts that no expert has reviewed yet. Do not use them as the only basis for a safety decision.

Each country has its own folder, named `<ISO 3166-1 alpha-2 code>-<code or standard>`. There is one so far, [`co-nsr10/`](co-nsr10/), written for Colombian self-built houses and for NSR-10 Title E (AIS, 2010).

| File | What it holds |
|---|---|
| `matrix.yaml` | The symptoms Layer 1 reports, the context questions, the four pathology agents, the rules, and the action texts, in English and Spanish. |
| `profile.yaml` | Everything that changes from one country to the next: width-band edges, the coastal override, the seismic hazard lookup, confinement clauses, the calibration card, repair classes, parameters that are still open, and the reference keys. |

The reasoning behind each rule is in [`docs/triage-decision-matrix.md`](../docs/triage-decision-matrix.md). This page only explains how to read the files and how to extend them. Both files are released under the MIT license.

## How the engine reads a case

1. **Answers.** "I do not know" becomes the `unknown_resolves_to` value of that question. For questions marked `safety_critical`, that value is always the cautious reading.
2. **Width band.** The measured width is placed in band B1 to B4 using the edges in `profile.yaml`. A width equal to an edge goes to the higher band. With no measurement the band is `unmeasured`.
3. **Confinement.** It is `complete` only when the answers say columns are present everywhere and the beam is continuous. Otherwise it is `incomplete`.
4. **Normalisation.** When a label and an answer disagree, the more serious reading wins. A fissure with a structural pattern, or one measured at 1.0 mm or more, is treated as a crack.
5. **Rules.** Every rule is tested. The level is the highest `level` among the rules that match. If none matches, the result is Level 3 with a `coverage_gap` flag, so that gaps show up in review instead of passing silently.
6. **Modifiers.** A new or growing mark raises the level by one, up to Level 4.
7. **Output.** The final level, every pathology agent and action from the matching rules, and any advisory.

## Reading a rule

```yaml
- id: MG-01
  pathology_agent: mechanical_geotechnical
  summary: "Wall retaining soil or fill higher than the floor: any symptom"
  if: {q_element: [wall_load_bearing, wall_divisory], q_soil_behind: [up_to_waist, above_waist]}
  level: 3
  actions: [engineer_retaining_check, stop_water_source]
  rationale: "..."
  origin: "new in v0.2"
  basis: {sources: [usace_1989], note: "..."}
```

- `if` lists conditions that must all hold. A condition holds when the value of that variable is one of the values listed. For a multiple-choice question, one chosen value is enough.
- `if_any`, when present, adds one more requirement: at least one of its entries must hold. An entry can name several variables, and then all of them must hold together.
- `origin` says whether the rule comes from a row of the v0.1 table or is new in v0.2.
- `basis.sources` names published support for the reasoning, using the keys under `references` in `profile.yaml`. An empty list means no published support is known. Either way, the level itself is the author's proposal and is open to review.
- Global rules (`G-`) have `scope: global` and `pathology_agent: null`. They apply to every symptom.

## Conventions

- **Unknown answers.** Cautious for safety-critical questions. For three questions that one visit cannot answer (progression, signs of settlement, added load), "I do not know" resolves to the neutral value, because a cautious reading would raise almost every result. Reviewers should say whether that is right.
- **Spanish texts** are drafts. They are to be co-designed with maestros de obra and families before an app uses them.
- **Level 4 text** tells the family to leave. Shoring is done only by qualified personnel under an engineer. VICORE never recommends demolition.
- **Open parameters** are `null` in `profile.yaml` until a source or a field result sets them. While `recheck_interval_days` is `null`, the monitoring text asks for regular repeat photos without naming a number.

## Adding a country

1. Copy `co-nsr10/` to `<code>-<standard>/`.
2. In `profile.yaml`, replace the width-band edges and their basis, the seismic hazard lookup, the confinement clauses and the repair classes with those of the local standard. Keep the reference keys in step with the sources you cite.
3. In `matrix.yaml`, translate the question and action texts, then review every rule that names a local building type. The `seismic_unconfined` rules are written for Colombian practice.
4. Print the calibration card at 100 % scale. Its format, ISO/IEC 7810 ID-1, is the same everywhere.
5. Retrain the vision model with a small local sample of photos. A crack detector loses accuracy on structures unlike its training set (Koizumi et al., 2026).
6. Have a local structural pathology expert review the levels before anyone relies on them.

No validator or exporter is published yet. A reviewer who prefers a spreadsheet can convert the YAML to JSON or CSV with any standard tool.

## References

- AIS, Asociación Colombiana de Ingeniería Sísmica. (2010). *Reglamento Colombiano de Construcción Sismo Resistente NSR-10, Título E: Casas de uno y dos pisos*. Ministerio de Ambiente, Vivienda y Desarrollo Territorial, Colombia. https://www.idrd.gov.co/sites/default/files/documentos/Construcciones/5titulo-e-nsr-100.pdf
- Koizumi, K., Murata, Y., Sakurai, A., Okada, Y., & Wakahara, T. (2026). Evaluation of training data selection strategies for automated concrete surface crack detection. *Artificial Intelligence and Data Science*, 7(2), 246–253. https://www.jstage.jst.go.jp/article/jsceiii/7/2/7_246/_article/-char/en
