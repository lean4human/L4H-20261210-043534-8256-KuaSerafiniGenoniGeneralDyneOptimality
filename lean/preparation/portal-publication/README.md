# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kua–Serafini–Genoni’s steady-state general-dyne optimality conjecture for a thermal optical parametric oscillator

## Original statement

    Consider a stable single-mode optical parametric oscillator coupled to a thermal bath. For every parameter triple in the regime below, put $r=2\chi/\kappa$, $\nu=2n_{\mathrm{th}}+1$ and
    $$
    v_*=\frac{(\nu-1)\sqrt{1-r^2}+\sqrt{(\nu-1)^2(1-r^2)+4\nu}}{2}.
    $$
    For every finite physical general-dyne measurement covariance $M$ and every physical stationary conditional covariance $S$ satisfying the Riccati equation for $M$, prove that $\sqrt{\det S}\ge v_*$. Prove also that a physical stationary conditional covariance attains equality for the aligned pure measurement
    $$
    M_*=\operatorname{diag}\left(\frac{1-r}{1+r},\frac{1+r}{1-r}\right).
    $$
    This gives the global optimum over the finite measurement covariances, including arbitrary phases and noisy measurements.

## Source or original work

    K. H. Kua, Alessio Serafini and Marco G. Genoni, “Daemonic ergotropy of Gaussian quantum states and the role of measurement-induced purification via general-dyne detection,” arXiv:2506.22288v2 (1 December 2025), Quantum Sci. Technol. 11, 015014 (2026), DOI 10.1088/2058-9565/ae2200. § VI A, “Example: daemonic ergotropy in a continuously monitored optical parametric oscillator,” printed and PDF p. 12, right column, paragraph immediately after Eq. (66), beginning “We have also numerically verified that non-zero phases”.

## Definitions and assumptions

    Let the loss rate $\kappa>0$, the squeezing strength $0\le\chi<\kappa/2$, and the mean thermal occupation $n_{\mathrm{th}}\ge0$ be real. In the ordered quadratures $(x,p)$, a physical covariance $X$ is a real symmetric $2\times2$ matrix satisfying $X+\mathrm{i}\Omega\succeq0$ as a complex Hermitian matrix. Here $I_2$ denotes the identity matrix. Use the oscillator drift, passive coupling, input covariance and diffusion below.
    $$
    \begin{aligned}
    \Omega&=\begin{pmatrix}0&1\\-1&0\end{pmatrix},&
    A&=\operatorname{diag}(-\kappa/2-\chi,-\kappa/2+\chi),\\
    C&=\sqrt{\kappa}\,\Omega,&
    \sigma_{\mathrm{in}}&=\nu I_2,\qquad D=\kappa\nu I_2.
    \end{aligned}
    $$
    
    For a given $M$, use the positive inverse square root $L$ and put
    $$
    \begin{aligned}
    L&=(\sigma_{\mathrm{in}}+M)^{-1/2},&
    E&=\Omega C\sigma_{\mathrm{in}}L,&
    B&=C\Omega L,\\
    \widetilde A&=A+EB^{\mathsf T},&
    \widetilde D&=D-EE^{\mathsf T}.
    \end{aligned}
    $$
    
    The stationary Riccati equation is
    $$
    \widetilde A S+S\widetilde A^{\mathsf T}+\widetilde D-SBB^{\mathsf T}S=0.
    $$
