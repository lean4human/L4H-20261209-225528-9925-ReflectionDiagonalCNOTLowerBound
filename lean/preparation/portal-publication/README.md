# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Huang–Kosugi–Nishi–Matsushita conjecture on the worst-case CNOT count for reflection-symmetric diagonal unitaries

## Original statement

    Prove or disprove the following. For every integer $n\ge 1$, there exists a real phase function $\theta:\{0,1\}^{2n}\to\mathbb{R}$ with $\theta(\bar x)=\theta(x)$ for every $x$, such that every ancilla-free circuit of $\mathrm{CNOT}$ and $R_z$ gates on $2n$ qubits that exactly realizes $D_\theta=\operatorname{diag}(e^{i\theta(x)})$ up to a global phase uses at least $2^{2n-1}+2n-2$ $\mathrm{CNOT}$ gates.

## Source or original work

    Xinchi Huang, Taichi Kosugi, Hirofumi Nishi and Yu-ichiro Matsushita, Optimized Synthesis of Circuits for Diagonal Unitary Matrices with Reflection Symmetry, J. Phys. Soc. Jpn. 93, 054002 (2024), DOI 10.7566/JPSJ.93.054002, arXiv:2310.06676v2. Section VI (Conclusion), p. 12, paragraph beginning “Although we conjecture”. Equation (1) in Section II, p. 2, gives the symmetry of the real phases.

## Definitions and assumptions

    $\bar x$ is the bitwise complement of $x$. A circuit is a finite list of gates on the same $2n$ wires. A $\mathrm{CNOT}$ may use any distinct target and control wires and replaces the target bit by its XOR with the control bit. For $\phi\in\mathbb{R}$, $R_z(\phi)=\operatorname{diag}(e^{-i\phi/2},e^{i\phi/2})$ acts on one wire. Realization up to a global phase is expressed in Lean by $U=cD_\theta$ with $c\in\mathbb{C}$. This equality forces $|c|=1$, since both $U$ and $D_\theta$ are unitary.
