# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Equal entangling and disentangling powers of diagonal qubit unitaries (Samanta–Mondal–Sen, Appendix B.3)

## Original statement

    For every $N\in\mathbb{N}$ and every phase function $\theta:X_N\to\mathbb{R}$, let $U_\theta$ be the diagonal unitary with entry $e^{i\theta(x)}$ at the computational basis index $x$. Then
    $$E_N(U_\theta)=D_N(U_\theta).$$

## Source or original work

    Mrinmoy Samanta, Sudipta Mondal and Aditi Sen (De), “Disparity between multipartite entangling and disentangling powers of unitaries: Even vs Odd,” arXiv:2505.18539v1 (24 May 2025), Appendix B.3, p. 8, final sentence of the paragraph beginning “We have also numerically simulated”.

## Definitions and assumptions

    Write $X_N=\{0,1\}^N$ for the computational basis indices. A pure state has amplitudes $\psi:X_N\to\mathbb{C}$ and satisfies $\sum_{x\in X_N}|\psi(x)|^2=1$. Let $S_N$ be the fully separable states, whose amplitudes have the form $\psi(x)=\prod_i p_i(x_i)$. Let $B_N$ be the biseparable states, which factor across some bipartition $A\mid A^c$ with both sides nonempty. Define the generalized geometric measure and the two powers by
    $$G(\psi)=1-\sup_{\phi\in B_N}|\langle\phi\mid\psi\rangle|^2,$$
    $$E_N(U)=\sup_{\psi\in S_N}G(U\psi),\qquad D_N(U)=E_N(U^\dagger).$$
    For $N\ge 2$ these suprema correspond to the maxima in the paper. The Lean target follows the cited formalization and also includes $N=0,1$ using Lean's supremum convention for the empty biseparable family.
