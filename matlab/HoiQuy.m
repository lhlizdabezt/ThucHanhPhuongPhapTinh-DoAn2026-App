function [heSo, yKhop, tinhTai] = HoiQuy(phuongPhap, x, y)
%HOIQUY Khớp mô hình qua bình phương tối thiểu và tuyến tính hóa.
% Hệ số theo thứ tự [a0 a1] (thẳng, logarit) hoặc [a b] (lũy thừa, mũ e).
arguments
    phuongPhap (1,1) string
    x double {mustBeReal, mustBeFinite, mustBeVector}
    y double {mustBeReal, mustBeFinite, mustBeVector}
end
assert(numel(x) >= 2 && numel(x) == numel(y), 'DoAn:DuLieuHoiQuy', ...
    'Cần ít nhất hai cặp dữ liệu x và y có cùng số phần tử.');
kichThuocY = size(y);
x = x(:);
y = y(:);
switch phuongPhap
    case "linear"
        [heSo, tinhTai] = tuyenTinh(x, y);
    case "power"
        [heSo, tinhTai] = luyThua(x, y);
    case "exponential"
        [heSo, tinhTai] = muTuNhien(x, y);
    case "logarithmic"
        [heSo, tinhTai] = logarit(x, y);
    otherwise
        error('DoAn:PhuongPhap', 'Phương pháp hồi quy không hợp lệ.');
end
yKhop = reshape(tinhTai(x), kichThuocY);
assert(all(isfinite(heSo)) && all(isfinite(yKhop)), 'DoAn:KetQuaHoiQuy', ...
    'Hệ số hoặc giá trị khớp vượt miền số hữu hạn.');
end

function [c, tinhTai] = tuyenTinh(x, y)
tx = mean(x);
ty = mean(y);
dx = x-tx;
mau = sum(dx.^2);
assert(mau > 0 && isfinite(mau), 'DoAn:HangHoiQuy', ...
    'Cần các hoành độ phân biệt với phương sai tính được và khác 0.');
a1 = sum(dx.*(y-ty))/mau;
a0 = ty-a1*tx;
c = [a0, a1];
tinhTai = @(z) a0+a1*z;
end

function [c, tinhTai] = luyThua(x, y)
assert(all(x > 0) && all(y > 0), 'DoAn:MienLuyThua', ...
    'Mô hình lũy thừa yêu cầu x > 0 và y > 0.');
A = tuyenTinh(log10(x), log10(y));
c = [10^A(1), A(2)];
assert(c(1) > 0, 'DoAn:KetQuaHoiQuy', 'Hệ số tỷ lệ nhỏ hơn miền số biểu diễn.');
tinhTai = @(z) 10.^(A(1)+A(2)*logCoSo(z, @log10));
end

function [c, tinhTai] = muTuNhien(x, y)
assert(all(y > 0), 'DoAn:MienMu', 'Mô hình mũ e yêu cầu y > 0.');
A = tuyenTinh(x, log(y));
c = [exp(A(1)), A(2)];
assert(c(1) > 0, 'DoAn:KetQuaHoiQuy', 'Hệ số tỷ lệ nhỏ hơn miền số biểu diễn.');
tinhTai = @(z) exp(A(1)+A(2)*z);
end

function [c, tinhTai] = logarit(x, y)
assert(all(x > 0), 'DoAn:MienLogarit', 'Mô hình logarit yêu cầu x > 0.');
c = tuyenTinh(log(x), y);
tinhTai = @(z) c(1)+c(2)*logCoSo(z, @log);
end

function v = logCoSo(z, hamLog)
assert(isreal(z) && all(isfinite(z) & z > 0, 'all'), 'DoAn:MienDuDoan', ...
    'Hoành độ cần dự đoán phải là số thực hữu hạn và dương.');
v = hamLog(z);
end
