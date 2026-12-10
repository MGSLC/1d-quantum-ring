# Persistent Current: Dependence on $V_0$ and $\alpha$

## Overview
This MATLAB script calculates the ground-state persistent current of a particle (electron) confined to a one-dimensional quantum ring subject to a periodic cosine potential. It examines the dependence of the persistent current on the dimensionless flux parameter $\alpha$ for several values of the potential strength $V_0$.

The script generates two figures:
* Persistent current versus $\alpha$ for different values of $V_0$.
* Maximum absolute persistent current versus $V_0$, with the maximum taken over the sampled $\alpha$-range.

## Physical Model
The angular potential is given by:
$$V(\theta) = V_0[1 + \cos(n\theta)]$$

The Hamiltonian is represented in the angular coordinate using periodic finite-difference matrices. 
The ground-state energy $E_g$ is obtained from the smallest eigenvalue of the Hamiltonian. The persistent current is calculated numerically from:
$$I_g(\alpha) = -\frac{\partial E_g}{\partial \alpha}$$
using MATLAB's `gradient` function.

## Output Figures
* **Figure 1 — Persistent current versus flux:** Plots $I_g(\alpha)$ for the six values of $V_0$. Each curve corresponds to a different potential strength.
* **Figure 2 — Maximum absolute persistent current versus potential strength:** Plots the maximum amplitude across the flux range:


## How to Run
1. Save the MATLAB script as `current_V0_alpha.m`.
2. Open MATLAB and set the current folder to the directory containing the script.
3. Run the code in the MATLAB Command Window
4. The two figures will be generated automatically.

## Requirements
* MATLAB
* The `eigs` function (included with MATLAB's standard numerical linear algebra functionality)
