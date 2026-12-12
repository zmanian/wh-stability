# What needs review

This is a self-audit. The formal predictions and the argument for convergence have different provenance.

## Closest comparison

The [v3.1 candidate PDF](https://github.com/ipitchford/wilhelm-heinrich-large-gain/releases/download/v3.1.0-candidate/paper.pdf) is the version used for the section numbers below. Its SHA-256 digest is `d919ba8f6a81970968271dbf708c03bce199a23507c7593494a04f91cc84d193`.

| Claim | Attribution or status |
|---|---|
| Existence in the oscillatory regime | Smith and Boros–Hofbauer, references 1 and 2 in the note |
| Rescaling, adjoint multiplier argument and three moment identities | Prior manuscript, equations 1.2–1.6, §2 and Lemma 11.1 |
| Single crest and trough | Cyclic feedback theory, prior manuscript §4 and [PR 126](https://github.com/lefttosolve-bio/left-to-solve-biology/pull/126) |
| Pulse equations, exact example, matching rule and predicted scales | Prior manuscript §11.6, equations 11.48–11.52 |
| Subsequence convergence from arbitrary cycles | Proposed proof in §§2–4. The comparison manuscript identifies a gap in passing to the limiting map in §§11.6 and 14.3(d) |
| Failure of the specified weighted bound across fixed interior gains | Proposed consequence in §5 |

The comparison establishes a difference in scope with this particular manuscript. It cannot establish priority across the literature. The simultaneous approach to the Hopf threshold in §11.5 has different hypotheses.

## Checks on the limiting argument

1. **One crest.** A repeated projected point would give two simultaneous zeros of a difference with a translate. The sign count excludes this for every nontrivial translate. This step is needed because two separated crests could carry mass outside the limiting window.
2. **Nonvanishing.** The moment bound gives an excursion in the slope. Its one-sided derivative bound forces a long interval of fixed sign. The resulting deep trough gives the filter time to decay before the rising half-equilibrium crossing. The lower crest bound uses only this crossing and the integrated filter equation.
3. **Period estimate.** Outside the two exponential tails the middle interval contributes at most TE. Move this term to the left in the mass balance before taking limits. Since E is exponentially small compared with k, the scaled period is bounded above.
4. **Matching.** Positivity and equality of the total limiting masses control the filter tails. Hold the cutoff fixed while passing to the subsequence, then send the cutoff to infinity. No interchange of a derivative with the singular limit is justified here.
5. **Weight obstruction.** Testing the endpoint gives an upper bound on the sufficient criterion. Its negative sign says nothing conclusive about the multiplier itself.

## Limits of verification

SymPy checks the changes of variables, total derivatives, exact pulse, scalar matching derivative, adjoint elimination and cubic endpoint algebra. Compactness, the sign argument and the order of limits require mathematical review. The numerical comparison samples one gain and one starting guess per rate. It does not count or certify cycles.
