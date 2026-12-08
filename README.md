# Numerical Methods Laboratory Final Project

A MATLAB App Designer application for five numerical methods topics. The Vietnamese interface shows the result, a labeled plot, and a table of intermediate values or residuals. Each method is also available as a MATLAB function for use without the graphical interface.

![Root-finding tab showing a function plot, the estimated root, and the iteration table](assets/root-finding.png)

## Run the app

1. Extract `CK_LuongHaiLong.zip` from the [v1.0.0 release](https://github.com/lhlizdabezt/ThucHanhPhuongPhapTinh-DoAn2026-App/releases/tag/v1.0.0) and open the extracted folder in MATLAB. If you clone this repository, open the `matlab` folder instead.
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

## Source

| File | Role |
| --- | --- |
| [`PhuongPhapTinh.mlapp`](matlab/PhuongPhapTinh.mlapp) | App Designer layout, controls, and callbacks |
| [`XuLyPhuongPhapTinh.m`](matlab/XuLyPhuongPhapTinh.m) | Handles actions, prepares inputs, and updates plots and tables |
| [`TimNghiem.m`](matlab/TimNghiem.m), [`NoiSuy.m`](matlab/NoiSuy.m), [`HoiQuy.m`](matlab/HoiQuy.m), [`DaoHam.m`](matlab/DaoHam.m), [`TichPhan.m`](matlab/TichPhan.m) | Numerical methods |
| [`BieuThucMotBien.m`](matlab/BieuThucMotBien.m), [`DocDaySo.m`](matlab/DocDaySo.m) | Readers for function expressions and numeric vectors |

The original project source is available under the [MIT License](LICENSE). The app was tested in MATLAB R2025b.
