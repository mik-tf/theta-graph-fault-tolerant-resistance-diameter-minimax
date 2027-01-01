# Fault-Tolerant Resistance Diameter on Theta Graphs with Two Equal Branches

Michaël Perreault, ORCID [0009-0003-0017-7658](https://orcid.org/0009-0003-0017-7658), Independent researcher.

Version 1.0.1, 2027-01-01. Preprint.

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25877128.svg)](https://doi.org/10.5281/zenodo.25877128)

An adversary deletes one edge and then chooses two vertices. For paths of lengths L, m, m with L at least 2m-1, the optimal resistance cap is (sqrt(L(L-1))+m) squared. For L >= 2m the optimal fraction of the short-path budget on either path ranges from (m-1)/(2m-1) to m/(2m-1). At L = 2m-1 the smaller root of the short-tip quadratic and its reflection delimit a narrower interval. The same lower bound is strict for m through 2m-2.

Read [the paper](paper.md) or [the illustrated introduction](intro/intro.md). The proof uses the average resistance between the endpoints of each missing edge.

## Reproduction

Use Python 3 with NumPy and Matplotlib, a C99 compiler with sanitizers on x86-64, Bash, GNU binutils and coreutils. The matrix checks use seeded samples. Last digits of residuals can depend on LAPACK.

```
make verify-sums
python3 code/run_all.py
python3 code/generate_figures.py
make pdf
```

Check the archived files first. Regenerated plots and residuals may differ across library versions. The normal C run uses ASan and UBSan together. The bounded run uses UBSan alone because the certificate runner limits virtual memory. PDF generation uses mdtexpdf. See [the Lean guide](lean/README.md) for the proof library and the independent signature comparison. The exact C check covers 665 sizes and uses only signed integer operations. The rational split check covers 528 sizes plus an asymmetric example at the threshold. The figure generator reads the archived matrix table.

The text and figures are licensed under CC BY 4.0 and the code under MIT.
