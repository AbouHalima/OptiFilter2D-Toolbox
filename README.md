# OptiFilter2D-Toolbox

## Overview
[cite_start]**OptiFilter2D-Toolbox** is an open-source MATLAB toolbox dedicated to the synthesis and optimization of 2-D discrete state-space digital filters (Roesser model) with minimum roundoff noise subject to $L_2$-scaling constraints[cite: 6, 21].

[cite_start]This toolbox implements a novel multi-variable optimization approach[cite: 16]. [cite_start]By mapping the search space from the Lie Algebra of skew-symmetric matrices ($\mathfrak{so}(n)$) to the Special Orthogonal Group ($SO(n)$) via the matrix exponential ($R = \exp(S)$), the algorithm ensures highly stable and globally optimal solutions while strictly satisfying $L_2$-scaling constraints[cite: 6, 16].

This repository is the official implementation for the paper:
> *Lakhdar Bouhamla, Amel Baha Houda Adamou-Mitiche, Lahcène Mitiche, and Alaoui Nail. "A Novel Approach for Minimizing Roundoff Noise in General 2-D Digital Filters by Optimizing Multi-Variable Functions." (Submitted to Automatica) [cite_start][cite: 1, 2].*

## Key Features
- **Lie-Group Optimization:** Stable convergence without hard non-linear orthogonality constraints.
- [cite_start]**Block-Diagonal Transformation:** Independent optimization of horizontal and vertical dynamics for 2-D systems[cite: 38].
- [cite_start]**Automated Evaluation:** Accurately calculates 2-D controllability and observability Gramians[cite: 28, 34].
- [cite_start]**Noise Reduction:** Automatically computes unit noise gain ($G_u$) and power noise gain ($G_p$)[cite: 40].

## Installation & Usage
1. Download the repository files.
2. Open MATLAB and run the main script: `Run_OptiFilter2D.m`.
3. [cite_start]Input your Roesser model matrices ($A, B, C, D$) to obtain the optimized filter structure[cite: 22, 27].

## Citation
If you use this toolbox in your research, please cite our work:
*(Citation details will be updated upon publication in Automatica).*

## License
Distributed under the MIT License.
