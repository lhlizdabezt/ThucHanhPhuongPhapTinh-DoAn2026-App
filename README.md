# Numerical Methods Laboratory Final Project

A MATLAB App Designer application for five numerical methods topics. The Vietnamese interface shows the result, a labeled plot, and a table of intermediate values or residuals. Each method is also available as a MATLAB function for use without the graphical interface.

![Root-finding tab showing a function plot, the estimated root, and the iteration table](assets/root-finding.png)

## Run the app

1. Extract `CK_LuongHaiLong.zip` from the [latest release](https://github.com/lhlizdabezt/ThucHanhPhuongPhapTinh-DoAn2026-App/releases/latest) and open the extracted folder in MATLAB. If you clone this repository, open the `matlab` folder instead.
2. Launch `PhuongPhapTinh` from the MATLAB Command Window. Open [`PhuongPhapTinh.mlapp`](matlab/PhuongPhapTinh.mlapp) in App Designer to inspect or edit the interface.
3. Select a tab and choose **Nạp mẫu** (load example) to see the expected inputs. Edit the values, choose a method, and select **Tính** (calculate) to update the result, plot, and table.

Use `x` for the independent variable and a decimal point in expressions such as `x^3*sin(x)`. Separate values in a data vector with spaces, commas, or semicolons. Each pair of `x` and `y` vectors must have the same length.

## Methods and inputs

| Tab | Methods | Input checks |
| --- | --- | --- |
| Root finding | Bisection, fixed-point iteration, Newton's method | Enter a continuous real function on a bracket with opposite endpoint signs or a zero endpoint. Supply `g(x)` for fixed-point iteration, or `f'(x)` and an initial point for Newton's method. Newton can also select an endpoint using `f''(x)`. |
| Interpolation | Newton divided differences, Lagrange | Use 2 to 16 distinct nodes. Queries outside the node range are identified as extrapolation. |
| Regression | Linear, power, natural exponential, logarithmic | Power fits require positive `x` and `y`. Natural exponential fits require positive `y`. Logarithmic fits require positive `x`. |
| Differentiation | Forward, backward, centered finite differences | Enter a function and a positive step, or select a query node with equally spaced neighbors in a data table. The choice of stencil determines the available accuracy orders. |
| Integration | Composite trapezoidal rule, Simpson's 1/3 and 3/8 rules | Enter a function with bounds or an ordered table of samples. Simpson's rules need equally spaced samples and a number of subintervals divisible by 2 or 3, respectively. |

The About tab identifies the project and explains how to begin. The input and output panels stack vertically on a narrow window.

![Integration tab showing the composite quadrature plot and sampled values](assets/integration.png)

## Verify the numerical functions

Run `check_methods` from the `matlab` folder in MATLAB. The [test function](matlab/check_methods.m) covers 84 cases using known solutions. It checks three root-finding cases, 14 interpolation values, four regression coefficient pairs, nine derivatives, and 54 definite integrals.

A simple sign check is to integrate a cubic on the same grid in both directions. The integral of $x^3$ from 0 to 1 is $1/4$. Reversing the samples should give $-1/4$. Both composite Simpson rules must reproduce both values within an absolute tolerance of $10^{-12}$.

### Running the checks with GNU Octave

1. Install Python 3.10 or later and GNU Octave. The test ran with Octave 11.3.0.
2. From the repository root, run `python check_octave.py`. If needed, pass `--octave` followed by the path to `octave-cli`.
3. Look for `Passed 84 numerical checks.` A failure stops the run and identifies the failed assertion.

The [Octave adapter](check_octave.py) uses temporary copies. It omits MATLAB argument declarations, adapts method-name comparisons, and reduces arrays to scalars for two validation checks. The tests supply every argument explicitly. They check the numerical functions with valid inputs. MATLAB is still required to test App Designer, its callbacks, and the original input validation.

## Check a calculation

Run these checks in the MATLAB Command Window with the app's source folder active. The expected values are obtained from an exact root, an interpolating polynomial, a line, an analytical derivative, and the exact integral of a cubic, respectively.

```matlab
r = TimNghiem('bisection', @(t) t^2-2, 1, 2, [], 1e-8);
assert(abs(r-sqrt(2)) <= 1e-8)

p = NoiSuy('lagrange', [0 1 2], [0 1 4], 0.5);
assert(abs(p-0.25) <= 1e-12)

c = HoiQuy('linear', [0 1 2], [1 3 5]);
assert(max(abs(c-[1 2])) <= 1e-12)

d = DaoHam('central', @(t) t^2, [], 2, 0.25, 2);
assert(abs(d-4) <= 1e-12)

t = linspace(0, 1, 7);
assert(abs(TichPhan('simpson13', t, t.^3)-0.25) <= 1e-12)
assert(abs(TichPhan('simpson38', t, t.^3)-0.25) <= 1e-12)
```

To check validation in the app, select Simpson's 1/3 rule and enter five subintervals. The app reports that the number of subintervals must be even. Change the count to six and calculate again.

## How grid spacing changes integration error

[Project report](report/Numerical-Methods-App.pdf) · [Report source](report/main.typ) · [Recorded results](report/quadrature.json) · [Independent check](report/check_quadrature.py)

The experiment integrates the exponential function from 0 to 1. All three methods use the same grid and compare their estimates with the exact value *e* − 1. The 66-page public report preserves the original Vietnamese derivations, interface screenshots, and code listings. It omits the grading worksheets and student number.

![Absolute quadrature error for the trapezoidal and two Simpson rules at four grid sizes](report/quadrature.png)

On this smooth function, doubling the subinterval count from 6 to 12, 24, and 48 reduced the trapezoidal error by about a factor of four at each step. Both Simpson rules reduced the error by about a factor of 16 per step. This behavior depends on the smooth integrand and the uniform grid.

1. From a repository checkout, run `python report/check_quadrature.py` with Python 3.10 or newer and Matplotlib. It recomputes the 12 estimates from the composite weights and compares them with the saved MATLAB values.
2. To repeat the experiment in MATLAB, open the `matlab` folder and run the code below. Each output row lists the subinterval count and the absolute errors for the three rules.
3. To rebuild the report, install Typst, Times New Roman, and Cambria Math. From the repository root run `typst compile --root . report/main.typ Numerical-Methods-App.pdf`.

```matlab
for n = [6 12 24 48]
    x = linspace(0, 1, n+1);
    methods = ["trapezoid" "simpson13" "simpson38"];
    values = zeros(1, 3);
    for k = 1:numel(methods)
        values(k) = TichPhan(methods(k), x, exp(x));
    end
    fprintf('%d  %.8g  %.8g  %.8g\n', n, abs(values - (exp(1)-1)));
end
```

## FAQ

**Why use multiples of six?** The two composite Simpson rules require counts divisible by two and three, respectively. Multiples of six let both operate on the same grid.

**Can the app integrate unevenly spaced data?** Use the trapezoidal rule with strictly ordered samples. Both Simpson options require uniform spacing.

## Source

| File | Role |
| --- | --- |
| [`PhuongPhapTinh.mlapp`](matlab/PhuongPhapTinh.mlapp) | App Designer layout, controls, and callbacks |
| [`XuLyPhuongPhapTinh.m`](matlab/XuLyPhuongPhapTinh.m) | Handles actions, prepares inputs, and updates plots and tables |
| [`TimNghiem.m`](matlab/TimNghiem.m), [`NoiSuy.m`](matlab/NoiSuy.m), [`HoiQuy.m`](matlab/HoiQuy.m), [`DaoHam.m`](matlab/DaoHam.m), [`TichPhan.m`](matlab/TichPhan.m) | Numerical methods |
| [`BieuThucMotBien.m`](matlab/BieuThucMotBien.m), [`DocDaySo.m`](matlab/DocDaySo.m) | Readers for function expressions and numeric vectors |

The original project source is available under the [MIT License](LICENSE). The app was tested in MATLAB R2025b.
