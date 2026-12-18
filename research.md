---
layout: page
title: Research
collapsible: true
---

## Selected work

- **Inductive biases in machine learning for turbulence**. I started during my PhD, with an equivariant & realizability-informed architecture for predicting the Reynolds stress ([JFM Paper](https://www.cambridge.org/core/journals/journal-of-fluid-mechanics/article/realisabilityinformed-machine-learning-for-turbulence-anisotropy-mappings/0FADE317B80F7962EA990D1D9EA3C24A)). In my Postdoc, I continue this line of work, investigating equivariance in subgrid-scale modelling ([CMAME Paper](https://doi.org/10.1016/j.cma.2026.119690)).

- **Machine learning for constitutive modelling in CHEFSI**, a DOE/NNSA PSAAP-IV Predictive Simulation Center at MIT. I lead the machine learning team (4-5 graduate students) on learning material response for thermal protection systems under atmospheric re-entry conditions. [Preprint](https://arxiv.org/abs/2612.23354) / [CHEFSI website](https://chefsi.mit.edu/)

- **The Closure Challenge**, a continuously running, field-wide benchmark for machine learning in RANS turbulence modelling, under [ERCOFTAC SIG 54](https://www.ercoftac.org/special_interest_groups/54-machine-learning-for-fluid-dynamics/new-sig54-news-and-events-/). [Preprint](https://arxiv.org/abs/2603.28884) / [Main challenge page](https://github.com/rmcconke/closure-challenge-benchmark)

---



## Machine learning for turbulence modelling

I no longer work in RANS turbulence modelling. But, I spent so much time doing it during my PhD. Although scientifically I have fallen out of love, I am still *personally* fond of RANS. Besides, Brian Launder (author of the [$k$-$\varepsilon$ model](https://doi.org/10.1016/0045-7825(74)90029-2)) is my academic great-grandfather. I continue the family business by running a field-wide benchmark, the Closure Challenge.

### Benchmarking and evaluation

[Preprint](https://arxiv.org/abs/2603.28884) / [Closure Challenge page](https://github.com/rmcconke/closure-challenge-benchmark)

Machine learning for turbulence modelling has produced about a decade of papers, but without a public benchmark! Because every study selects its own evaluation flows, incremental progress is impossible to measure. Standardized/public benchmarks have been so important in many domains of machine learning, like computer vision. **The Closure Challenge** is this missing benchmark for the field. Test cases include periodic hills, a square duct, and the NASA wall-mounted hump, chosen to probe generalization across Reynolds number and geometry. It is a deliberately difficult benchmark.

Tyler Buchanan and I developed it as equal contributors. We provide a huge amount of sample training data in OpenFOAM format. Happy Reynolds-averaging!

### Reynolds stress prediction
[JFM, 2025](https://doi.org/10.1017/jfm.2025.10618) / [IJCFD, 2022](https://arxiv.org/abs/2206.05226) / [PoF, 2022](https://doi.org/10.1063/5.0083074)

RANS is the workhorse of industrial CFD, and its primary weakness is the closure model. In my PhD, I developed a framework for injecting anisotropy predictions into RANS simulations in a way that is stable and well-conditioned.

<img src="/images/turb_modelling_rans.png" alt="Anisotropy tensor predictions in a square duct quadrant, comparing DNS, k-omega SST, and the proposed TBNN/KCNN architecture" style="width: 100%; max-width: 560px; height: auto;">

*Anisotropy tensor predictions in a square duct quadrant. DNS is the high-fidelity ground truth, $k$-$\omega$ SST is the prediction using a standard RANS model, and TBNN/KCNN is our proposed architecture. From [Realisability-informed machine learning for turbulence anisotropy mappings](https://www.cambridge.org/core/journals/journal-of-fluid-mechanics/article/realisabilityinformed-machine-learning-for-turbulence-anisotropy-mappings/0FADE317B80F7962EA990D1D9EA3C24A), Journal of Fluid Mechanics 1019, A49 (2025).*

I made three primary contributions to data-driven turbulence modelling during my PhD.

1. An orthogonal decomposition of the anisotropy tensor used as an inductive bias in the network architecture, together with a non-negativity constraint on the optimal eddy viscosity that promotes numerical stability ([Physics of Fluids, 2022](https://doi.org/10.1063/5.0083074)).

2. A systematic study of generalization. While they transfer well to new parametric variations of a flow they have already seen, these models transfer poorly to new flow types ([IJCFD, 2022](https://arxiv.org/abs/2206.05226)). This is a pessimistic result :( However, I think it is an important one, because it suggests these methods are better used to build specialized models for a given flow class than to chase a universal closure. I see it as related to the no free lunch theorem. It's effectively a new way to sensitize generic RANS models to specific flows using domain-specific data.

3. A physics-based loss function that penalizes non-realizable predictions during training instead of correcting them afterwards, inside a formulation that keeps eddy-viscosity conditioning while embedding equivariance ([Journal of Fluid Mechanics, 2025](https://www.cambridge.org/core/journals/journal-of-fluid-mechanics/article/realisabilityinformed-machine-learning-for-turbulence-anisotropy-mappings/0FADE317B80F7962EA990D1D9EA3C24A)).

<img src="/images/realizability_informed.png" alt="Realizability-informed predictions of the Reynolds stress anisotropy tensor" style="width: 100%; max-width: 560px; height: auto;">

*Non-realizable predictions are penalized during training rather than corrected afterwards. From [Realisability-informed machine learning for turbulence anisotropy mappings](https://www.cambridge.org/core/journals/journal-of-fluid-mechanics/article/realisabilityinformed-machine-learning-for-turbulence-anisotropy-mappings/0FADE317B80F7962EA990D1D9EA3C24A), Journal of Fluid Mechanics 1019, A49 (2025).*

I tried these techniques on an industrial dataset, and they worked! I trained a corrective closure on LES data for architectural/wind engineering flows at [RWDI](https://rwdi.com/). We were able to achieve accuracy comparable to LES at only 1.5 to 2 times the cost of the baseline RANS simulation. For steady-state RANS flows, I believe the anisotropy tensor decomposition and injection technique I developed during my PhD is industrially viable.

### Calibration (turbo-RANS)
[IJNMHFF, 2024](https://www.emerald.com/hff/article-abstract/34/8/2986/1234503/Turbo-RANS-straightforward-and-efficient-Bayesian?redirectedFrom=fulltext)

Another line of work I pursued during my PhD was calibration of existing turbulence models using data. I developed **turbo-RANS** (yes, we love the name), a black-box Bayesian optimization procedure for turbulence model coefficients. I love the vibes of Bayesian optimization, don't you? The sausage plots look nice.

It's possible to use our procedure to calibrate turbulence models using integral (e.g. lift coefficient), sparse (e.g., probe measurements), or dense (e.g., field measurements) reference data . Nikhila Kalia and I applied turbo-RANS to the generalized $k$-$\omega$ ([GEKO](https://arc.aiaa.org/doi/10.2514/1.J065393)) model in our [preprint](https://arxiv.org/abs/2502.11218). I was surprised at how good the results from two equation models can be when you calibrate a few of their global coefficients! The plot below shows the GEKO model, but we see similar agreement with the good old fashioned $k$-$\omega$ model too.

<img src="/images/geko_turbo_rans.png" alt="Comparison of mean streamwise velocity vertical profiles in a converging-diverging channel" style="width: 100%; max-width: 560px; height: auto;">

*Comparison of mean streamwise velocity vertical profiles at different x-locations in a converging-diverging channel at Re = 12,600. From our [preprint](https://arxiv.org/abs/2502.11218).*



## Subgrid-scale modelling for LES

LES resolves the large scales and models the small ones, which makes the subgrid-scale closure the natural target for a learned model. My current work asks how general purpose machine learning architectures and training techniques can be adapted for this domain-specific task.

<img src="/images/LES_sgs.png" alt="Subgrid-scale stress prediction for large eddy simulation" style="width: 100%; max-width: 560px; height: auto;">

*Learning the subgrid-scale stress, where the question is how much spatial context the model needs.*

How much spatial context does a subgrid scale model need? A classical SGS model is purely local (AKA pointwise). A convolutional network is not: it has a kernel which passes over nearby points. Locality is cheaper, easier to parallelize, and easier to reason about, but it is not obvious how much accuracy it costs in the context of SGS modelling.

Also, is rotational equivariance worth its computational cost in this setting? While it is a symmetry of the physics, it is an expensive and often unwieldy architectural constraint. In our [paper](https://doi.org/10.1016/j.cma.2026.119690), we study the data efficiency and generalization of equivariant and non-equivariant SGS models.

## Equivariance and symmetry

Since I first learned what equivariance was while studying predictive models for tensors during my PhD, I've been interested in how to embed it into a machine learning architecture. It's why I joined Tess Smidt's lab for my postdoc.

One result from my postdoc I did not expect was that superresolution models trained on turbulence learn a substantial amount of rotational equivariance on their own, with no augmentation, purely because the data is rotationally rich. Kolmogorov's hypothesis of small-scale isotropy predicts the effect should be stronger at smaller scales, and it is ([arXiv, 2026](https://arxiv.org/abs/2602.04695)). We showed this first for 2D forced turbulence, then extended it to 3D homogeneous isotropic turbulence and turbulent channel flow ([NeurIPS ML4PS, 2025](https://arxiv.org/abs/2509.20683)).

<img src="/images/equivariance.png" alt="Test set equivariance error fields for near-wall and mid-plane channel flow data" style="width: 100%; max-width: 560px; height: auto;">

*Test-set equivariance error for a CNN trained on 1500 examples from a single box with no explicit data augmentation, for (a) near-wall and (b) mid-plane data. The transformation is a 90 degree rotation about the z axis, which leaves the z velocity component itself unchanged, so the transformed field appears as a plain rotation. Hatching indicates the direction of the top wall, not the wall boundary. The model trained on the more isotropic mid-plane data has a substantially lower equivariance error. From [Turbulence teaches equivariance to neural networks](https://arxiv.org/abs/2602.04695).*

Clearly, there are domain-specific effects on the training dynamics of these models that need to be studied in the context of turbulence.

## Ocean fluid dynamics

<img src="/images/ocean.png" alt="Ocean turbulence simulation" style="width: 100%; max-width: 560px; height: auto;">

*Ocean turbulence from the Oceananigans simulation dataset underlying this work.*

I lead the collaboration between Tess Smidt's equivariance group and Abigail Bodner's ocean modelling group at MIT, since I'm somewhat fluent in both fluids and machine learning languages. The work targets subgrid-scale and stochastic parameterization for ocean turbulence, including quasi-geostrophic dynamics and submesoscale closures. On the infrastructure side, I'm working on the machine learning data pipeline for a 500 TB Oceananigans dataset that arrived fragmented into roughly a thousand pieces per timestep. The package handles chunking and format conversion and launches and tunes its own SLURM jobs.

## Constitutive modelling for atmospheric re-entry

I lead the machine learning effort on constitutive modelling within [**CHEFSI**](https://chefsi.mit.edu/), the MIT Center for the Exascale Simulation of Coupled High-Enthalpy Fluid-Solid Interactions. It was selected in September 2025 as a DOE/NNSA PSAAP-IV Predictive Simulation Center. The problem we're focused on is learning material response for thermal protection systems under atmospheric re-entry conditions, where the fluid and solid are strongly coupled and the material is changing as it ablates. I direct a team of four to five graduate students, run weekly meetings, and set technical directions. What's a fluids person doing in ML for solid mechanics? Well, it turns out a lot of the problems are similar in these two domains. Constitutive modelling for continuum mechanics translates well.
