# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hiai–Ruskai Conjecture 6.3 on exact Riemannian contraction coefficients of qubit CQ channels

## Original statement

    Let $\sigma_1,\sigma_2,\sigma_3$ be the Pauli matrices and $I$ the $2\times 2$ identity. For real parameters $\alpha\ge0$, $0<|\tau|<1$ and $\alpha^2+\tau^2\le1$, consider the classical–quantum (CQ) channel $\Phi_{\alpha,\tau}$ on complex $2\times2$ matrices defined by
    
    $$
    \Phi_{\alpha,\tau}(w_0 I+w_1\sigma_1+w_2\sigma_2+w_3\sigma_3)
     = w_0 I+\alpha w_1\sigma_1+\tau w_0\sigma_3 .
    $$
    
    For a metric kernel $\kappa$, define its Riemannian contraction coefficient by
    
    $$
    \eta_\kappa^{\mathrm{Riem}}(\Phi)
     = \sup_{\substack{\rho>0,\ \operatorname{Tr}\rho=1\\
                       A=A^*,\ \operatorname{Tr}A=0,\ A\ne0}}
       \frac{\langle\Phi(A),\Omega_{\Phi(\rho)}^\kappa(\Phi(A))\rangle}
            {\langle A,\Omega_\rho^\kappa(A)\rangle}.
    $$
    
    Here $\langle X,Y\rangle=\operatorname{Tr}(X^*Y)$, and in an orthonormal eigenbasis of $\rho$ with eigenvalues $\lambda_i$,
    
    $$
    (\Omega_\rho^\kappa(X))_{ij}
     = \frac{\kappa(\lambda_i/\lambda_j)}{\lambda_j}\,X_{ij}.
    $$
    
    Use the dual Wigner–Yanase, geometric, and Bogoliubov–Kubo–Mori kernels
    
    $$
    \kappa_{\widehat{\mathrm{WY}}}(x)=\frac{(1+\sqrt{x})^2}{4x},\qquad
    \kappa_{\mathrm{geom}}(x)=x^{-1/2},\qquad
    \kappa_{\mathrm{BKM}}(x)=\frac{\log x}{x-1}\quad(x\ne1).
    $$
    
    with $\kappa_{\mathrm{BKM}}(1)=1$ by continuous extension. Do all three equalities hold for every admissible $(\alpha,\tau)$?
    
    $$
    \begin{aligned}
    \eta_{\widehat{\mathrm{WY}}}^{\mathrm{Riem}}(\Phi_{\alpha,\tau})
     &=\frac{\alpha^2(1+\sqrt{1-\tau^2})}{2(1-\tau^2)},\\
    \eta_{\mathrm{geom}}^{\mathrm{Riem}}(\Phi_{\alpha,\tau})
     &=\frac{\alpha^2}{\sqrt{1-\tau^2}},\\
    \eta_{\mathrm{BKM}}^{\mathrm{Riem}}(\Phi_{\alpha,\tau})
     &=\frac{\alpha^2}{2\tau}\log\frac{1+\tau}{1-\tau}.
    \end{aligned}
    $$

## Source or original work

    Fumio Hiai and Mary Beth Ruskai, Contraction coefficients for noisy quantum channels, arXiv:1508.03551v1 (posted 14 August 2015). §6, Conjecture 6.3 and Theorem 6.2, equations (45c)–(45e), p. 19.

## Definitions and assumptions

    The supremum ranges over every positive definite trace-one matrix $\rho\in M_2(\mathbb C)$ and every nonzero traceless Hermitian $A\in M_2(\mathbb C)$. Both $\rho$ and $\Phi_{\alpha,\tau}(\rho)$ are positive definite in the stated parameter range. The logarithm is natural.
