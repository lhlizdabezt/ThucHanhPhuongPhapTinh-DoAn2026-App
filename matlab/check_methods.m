function checks = check_methods()
%CHECK_METHODS Test the five numerical modules without opening App Designer.
% Run from the matlab folder. All tolerances are absolute.
checks = 0;
f = @(x) x^2 - 2;
x = TimNghiem('bisection', f, 1, 2, [], 1e-8, 1000, [], [], []);
near(x, sqrt(2), 1e-8)
x = TimNghiem('bisection', @(s) s - 2, 1, 2, [], 1e-8, 1000, [], [], []);
near(x, 2, 0)
x = TimNghiem('newton', f, 1, 2, 1.5, 1e-10, 100, [], @(t) 2*t, []);
near(x, sqrt(2), 1e-10)
checks = checks + 3;

% A quadratic should be reproduced at nodes and between them.
nodes = [-2, 0, 1, 3];
samples = 2*nodes.^2 - 3*nodes + 1;
for q = [-2, -1, 0, 0.5, 1, 2, 3]
    expected = 2*q^2 - 3*q + 1;
    near(NoiSuy('lagrange', nodes, samples, q), expected, 1e-12)
    near(NoiSuy('newton', nodes, samples, q), expected, 1e-12)
    checks = checks + 2;
end

% Check coefficient order as well as the numerical fit.
x = [1, 2, 4, 8];
near(HoiQuy('linear', x, 1 + 2*x), [1, 2], 1e-12)
near(HoiQuy('power', x, 3*x.^2), [3, 2], 1e-12)
near(HoiQuy('logarithmic', x, 1 + 2*log(x)), [1, 2], 1e-12)
near(HoiQuy('exponential', x, 2*exp(0.5*x)), [2, 0.5], 1e-12)
checks = checks + 4;

for q = [-2, 0, 2]
    for method = {'forward', 'central', 'backward'}
        near(DaoHam(method{1}, @(s) s^2, [], q, 0.25, 2), 2*q, 1e-12)
        checks = checks + 1;
    end
end

% Reversing the grid must reverse the sign of the definite integral.
for n = [6, 12, 24]
    t = linspace(0, 1, n+1);
    for order = [1, -1]
        if order < 0
            t = fliplr(t);
        end
        near(TichPhan('trapezoid', t, 2*t + 1), 2*order, 1e-12)
        for degree = 0:3
            reference = order/(degree+1);
            near(TichPhan('simpson13', t, t.^degree), reference, 1e-12)
            near(TichPhan('simpson38', t, t.^degree), reference, 1e-12)
        end
        checks = checks + 9;
    end
end
fprintf('Passed %d numerical checks.\n', checks)
end

function near(value, expected, tolerance)
assert(isequal(size(value), size(expected)), 'Unexpected result shape.')
assert(all(isfinite(value(:))) && all(abs(value(:)-expected(:)) <= tolerance), ...
    'Numerical result outside the specified tolerance.')
end
