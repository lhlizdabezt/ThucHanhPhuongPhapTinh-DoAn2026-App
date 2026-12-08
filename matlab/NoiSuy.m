function [yq, heSo, tinhTai, thamSo] = NoiSuy(phuongPhap, x, y, xq)
%NOISUY Tính đa thức Newton hoặc Lagrange từ các hoành độ phân biệt.
% heSo chứa hệ số theo lũy thừa giảm dần. tinhTai nhận cả mảng truy vấn.
arguments
    phuongPhap (1,1) string
    x double {mustBeReal, mustBeFinite, mustBeVector}
    y double {mustBeReal, mustBeFinite, mustBeVector}
    xq double {mustBeReal, mustBeFinite}
end
x = x(:).';
y = y(:).';
n = numel(x);
assert(n >= 2 && numel(y) == n, 'DoAn:DuLieuNoiSuy', ...
    'Cần ít nhất hai cặp dữ liệu x và y có cùng số phần tử.');
assert(numel(unique(x)) == n, 'DoAn:MocTrung', ...
    'Các hoành độ nội suy phải phân biệt.');
assert(isfinite(max(x)-min(x)), 'DoAn:KhoangNoiSuy', ...
    'Khoảng mốc nội suy vượt miền số hữu hạn. Hãy đổi thang x.');
switch phuongPhap
    case "newton"
        [heSo, tinhTai, thamSo] = newton(x, y);
    case "lagrange"
        [heSo, tinhTai, thamSo] = lagrange(x, y);
    otherwise
        error('DoAn:PhuongPhap', 'Phương pháp nội suy không hợp lệ.');
end
assert(all(isfinite(heSo)), 'DoAn:HeSoNoiSuy', ...
    'Hệ số đa thức vượt miền số hữu hạn. Hãy giảm số mốc hoặc đổi thang x.');
yq = tinhTai(xq);
assert(all(isfinite(yq), 'all'), 'DoAn:KetQuaNoiSuy', ...
    'Giá trị nội suy vượt miền số hữu hạn.');
end

function [heSo, tinhTai, c] = newton(x, y)
n = numel(x);
c = y;
for bac = 1:n-1
    for j = n:-1:bac+1
        c(j) = (c(j)-c(j-1))/(x(j)-x(j-bac));
    end
end
heSo = c(n);
for j = n-1:-1:1
    heSo = conv(heSo, [1, -x(j)]);
    heSo(end) = heSo(end) + c(j);
end
tinhTai = @(z) tinhNewton(x, c, z);
end

function v = tinhNewton(x, c, z)
v = c(end) + zeros(size(z));
for j = numel(x)-1:-1:1
    v = c(j) + (z-x(j)).*v;
end
end

function [heSo, tinhTai, coSo] = lagrange(x, y)
n = numel(x);
coSo = zeros(n, n);
for i = 1:n
    p = 1;
    for j = [1:i-1, i+1:n]
        p = conv(p, [1, -x(j)]/(x(i)-x(j)));
    end
    coSo(i,:) = p;
end
heSo = y*coSo;
tinhTai = @(z) tinhLagrange(x, y, z);
end

function v = tinhLagrange(x, y, z)
n = numel(x);
v = zeros(size(z));
for i = 1:n
    li = ones(size(z));
    for j = [1:i-1, i+1:n]
        li = li.*((z-x(j))/(x(i)-x(j)));
    end
    v = v + y(i)*li;
end
end
