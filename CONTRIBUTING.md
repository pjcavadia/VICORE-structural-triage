# Contributing to VICORE

VICORE is pre-launch: no released app, no trained model and no field data. At this stage the most useful contributions are reviews, field knowledge and critical feedback, more than code.

## Who can help

- Civil and structural engineers, especially in structural pathology, seismic assessment and repair: review the [decision matrix](docs/triage-decision-matrix.md) and the rules in [`rules/co-nsr10/matrix.yaml`](rules/co-nsr10/matrix.yaml). Section 11 of the matrix lists the questions where a reviewer's view changes the result.
- Maestros de obra and construction workers: tell us how houses are built in your area, which damage you see most and which repairs work or fail. We also need help wording the questions in Spanish the way people say them.
- Researchers in materials, structural health monitoring or community resilience: point out gaps, methods and sources.
- Developers of lightweight AI and mobile software: comment on the planned offline architecture in [`docs/architecture.md`](docs/architecture.md), including permissively licensed detectors and low-end devices.
- Community organizations and educators: help design field protocols and materials people can use.

## How to contribute

1. Open an issue with a clear title, for example `Rule MG-02: waist-height split for retaining walls` or `Card: ruler offset after printing`. Say what you propose and why.
2. Name the rule. Changes to the logic refer to a rule identifier (for example `SU-02`) and give a source. If the proposal comes from field experience, say so.
3. Cite sources. A threshold or rule needs a standard, guide or published study. Without a source it stays marked as the author's proposal.
4. Propose edits by pull request. Keep each one to one topic.
5. Add a country by following [`rules/README.md`](rules/README.md). A new country module needs a review by a local structural pathology expert before anyone relies on it.
6. Report printing problems with the scale card, giving printer, paper size and software.

## Ground rules

- Safety comes before convenience. A change that could turn a dangerous case into a safe result needs strong justification.
- No brands. Recommendations use performance classes and generic specifications.
- No invented data. Do not add accuracy figures, user numbers or case studies that do not exist.
- Do not upload photos that show people, house numbers or location metadata.
- Be kind and constructive. Field knowledge and academic knowledge both count.

## Licensing of contributions

- Code and rule files (YAML) are released under the MIT License.
- Documents, protocols, guides, the scale card, images and datasets are released under CC BY 4.0.

## Contact

Maintainer: Pedro Juan Cavadia Ibañez, ORCID [0009-0009-8062-609X](https://orcid.org/0009-0009-8062-609X).
