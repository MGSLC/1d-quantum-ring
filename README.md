# Persistent Current: Dependence on (V\_0) and (`\\alpha`{=tex})

## Overview

This MATLAB script calculates the ground-state persistent current of a
particle confined to a one-dimensional quantum ring subject to a
periodic cosine potential. It examines the dependence of the persistent
current on the dimensionless flux parameter (`\\alpha`{=tex}) for several
values of the potential strength (V\_0).

The script generates two figures:

1. Persistent current versus (`\\alpha`{=tex}) for different values of
(V\_0).
2. Maximum absolute persistent current versus (V\_0), with the maximum
taken over the sampled (`\\alpha`{=tex})-range.

## Physical model

The angular potential is

\[ V(`\\theta`{=tex})=V\_0\[1+`\\cos`{=tex}(`\\theta`{=tex})]. ]

The Hamiltonian is represented in the angular coordinate using periodic
finite-difference matrices. 

The effective flux parameter is defined as

\[
`\\alpha`{=tex}*{`\\mathrm{eff}`{=tex}}=-q*{`\\mathrm{sign}`{=tex}}`\\alpha`{=tex}.
]

The code uses
(`\\alpha`{=tex}\_{`\\mathrm{eff}`{=tex}}=`\\alpha`{=tex}).

The ground-state energy is obtained from the smallest eigenvalue of the
Hamiltonian. The persistent current is calculated numerically from

\[ I\_g(`\\alpha`{=tex})=-`\\frac{\\partial E\_g}{\\partial\\alpha}`{=tex}, ]

using MATLAB's `gradient` function.

## Output figures

### Figure 1 --- Persistent current versus flux

Plots (I\_g(`\\alpha`{=tex})) for the six values of (V\_0). Each curve
corresponds to a different potential strength.

### Figure 2 --- Maximum absolute persistent current versus potential strength

Plots

\[
|I\_g|^{`\\max`{=tex}}(V\_0)=`\\max`{=tex}\_{`\\alpha`{=tex}`\\in\[0,1]`{=tex}}|I\_g(`\\alpha`{=tex})|.
]

The bars and overlaid markers represent the same calculated values.

## How to run

1. Save the MATLAB script as `persistent\_current\_V0\_alpha.m`.
2. Open MATLAB and set the current folder to the directory containing
the script.
3. Run:

``` matlab
persistent\_current\_V0\_alpha
```

The two figures will be generated automatically.

## Requirements

* MATLAB
* The `eigs` function, included with MATLAB's standard numerical
linear algebra functionality



