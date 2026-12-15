"""Recompute the MATLAB quadrature table from the composite weights."""
from math import exp, isclose, fsum
from pathlib import Path
import json
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt


def estimates(n):
    if n <= 0 or n % 6:
        raise ValueError("Use a positive multiple of 6 for all three rules.")
    # Every formula below uses the same sampled function and interval.
    y = [exp(i/n) for i in range(n+1)]
    endpoints = y[0] + y[-1]
    trap = (endpoints/2 + fsum(y[1:-1])) / n
    one_third = (endpoints + fsum((4 if i % 2 else 2)*y[i] for i in range(1, n))) / (3*n)
    three_eighths = 3*(endpoints + fsum((3 if i % 3 else 2)*y[i] for i in range(1, n))) / (8*n)
    return [trap, one_third, three_eighths]


def main():
    report = Path(__file__).parent
    data = json.loads((report/"quadrature.json").read_text(encoding="utf-8"))
    counts = data["counts"]
    assert counts == [6, 12, 24, 48]
    for n, row, errors in zip(counts, data["estimates"], data["errors"], strict=True):
        for estimate, result, error in zip(estimates(n), row, errors, strict=True):
            assert isclose(estimate, result, abs_tol=2e-15, rel_tol=0)
            assert isclose(abs(result - (exp(1)-1)), error, abs_tol=2e-15, rel_tol=0)
    print("All 12 estimates and absolute errors match the recorded MATLAB results.")
    fig, ax = plt.subplots(figsize=(8.6, 3.5), layout="constrained")
    curves = [("Trapezoidal", "#285581", "o"), ("Simpson 1/3", "#08776C", "s"),
              ("Simpson 3/8", "#A64320", "^")]
    for i, (label, color, marker) in enumerate(curves):
        ax.plot(counts, [row[i] for row in data["errors"]], label=label,
                color=color, marker=marker, linewidth=2, markersize=7)
    ax.set_xscale("log", base=2)
    ax.set_xticks(counts, counts)
    ax.set_yscale("log")
    ax.set_ylabel("Absolute error")
    ax.set_xlabel("Number of subintervals")
    ax.grid(alpha=.24)
    ax.spines[["right", "top"]].set_visible(False)
    ax.legend(loc="lower left", bbox_to_anchor=(0, 1), ncols=3, frameon=False)
    fig.savefig(report/"quadrature.png", dpi=200, facecolor="white")


if __name__ == "__main__":
    main()
