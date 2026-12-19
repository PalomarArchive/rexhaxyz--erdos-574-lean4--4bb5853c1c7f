# Lean 4 Formalization: Disproof of Erdős Problem #574

A complete, `sorry`-free Lean 4 (Mathlib v4.38.0-rc2) formalization disproving **Erdős Problem #574** (*Turán number of two consecutive cycles $C_{2k-1}$ and $C_{2k}$*).

## Key Highlights
- **Main Theorem:** `Erdos574.erdos574_false` in `Erdos574.lean`
- **Algebraic Construction:** Explicit bipartite graph over $\mathbb{Z}/p\mathbb{Z}$ (Füredi–Naor–Verstraëte construction) with $3p^3$ vertices and $\ge 2p^4$ edges, formally verified to be $\{C_5, C_6\}$-free.
- **Asymptotic Refutation:** Proves $\limsup_{n \to \infty} \frac{\mathrm{ex}(n; \{C_5, C_6\})}{(n/2)^{4/3}} \ge \frac{23}{20} > 1$.
- **Verification:** Compiles cleanly with 0 errors, 0 warnings, and depends strictly on standard axioms `[propext, choice, Quot.sound]`.
