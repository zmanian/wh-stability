# Pulse limits in the Wilhelm–Heinrich oscillator

[Read the six-page preprint](paper/pulse.pdf) · [Proof audit and prior work](AUDIT.md) · [Numerical results](data/matched.csv)

What happens to a periodic oscillation when one filter becomes very slow? The proposed theorem shows that every sequence of positive cycles with $b/c$ tending to zero and $1/(b+c)$ tending to a finite $R>1$ has a subsequence that concentrates into a nonzero pulse followed by slow recovery. The pulse must satisfy the matching equation predicted in [an earlier manuscript, §11.6](https://doi.org/10.5281/zenodo.23126164).

The key estimate bounds the mass far from the crest before the period is known. A consequence is that a family of quadratic weights cannot prove attraction throughout this regime. The argument leaves global uniqueness and stability open.

This is an AI-assisted working draft. Independent mathematical review and a broader priority check are pending.

## Reproduce the checks

From the repository root with Python 3.12, run

```sh
python3.12 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python tests/algebra.py
python tests/check.py
python tests/shoot.py > replay.csv
python tests/check.py replay.csv
python build.py
```

The symbolic checks cover algebraic identities. The shooting code uses two SciPy integrators with the same event logic and root finder. The column peak_y gives y at the x crest. The closure error is the maximum absolute return error in log x and y. The replay check allows absolute differences below 1e-7 from the archived values and requires agreement below 1e-8 between methods for the four observables. Building the PDF uses the table in the Typst source.

## Next question

For an incoming slope $q$, write $G(q)$ for the outgoing magnitude of the pulse. A necessary condition on any limiting cycle is

$$
\log\frac{R+G(q)}{R-q}=\frac{q+G(q)}{R}.
$$

A unique admissible root would remove the need for subsequence extraction at that gain, since the incoming slope determines the centered pulse. Distinct finite-rate cycles could still converge to the same pulse. Controlling derivatives of the return map would be a further step.
