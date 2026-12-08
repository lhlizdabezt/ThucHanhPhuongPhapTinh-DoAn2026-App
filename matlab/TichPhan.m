function [I, moc, giaTri] = TichPhan(phuongPhap, x, y)
%TICHPHAN Tính tích phân có dấu từ bảng các mốc theo thứ tự lấy tích phân.
% Với hàm số, sinh lưới gồm N+1 điểm và lấy mẫu rồi truyền bảng vào đây.
arguments
    phuongPhap (1,1) string
    x double {mustBeReal, mustBeFinite, mustBeVector}
    y double {mustBeReal, mustBeFinite, mustBeVector}
end
moc = x(:).';
giaTri = y(:).';
N = numel(moc)-1;
assert(N >= 1 && numel(giaTri) == N+1, 'DoAn:DuLieuTichPhan', ...
    'Cần ít nhất hai cặp dữ liệu x và y có cùng số phần tử.');
buoc = diff(moc);
assert(all(isfinite(buoc)) && (all(buoc > 0) || all(buoc < 0)), ...
    'DoAn:ThuTuTichPhan', 'Các mốc x phải tăng hoặc giảm nghiêm ngặt.');
switch phuongPhap
    case "trapezoid"
        I = hinhThang(buoc, giaTri);
    case "simpson13"
        h = buocSimpson(moc, buoc, N, 2);
        I = simpsonMotPhanBa(h, giaTri);
    case "simpson38"
        h = buocSimpson(moc, buoc, N, 3);
        I = simpsonBaPhanTam(h, giaTri);
    otherwise
        error('DoAn:PhuongPhap', 'Phương pháp tích phân không hợp lệ.');
end
assert(isfinite(I), 'DoAn:TichPhanVuotMien', 'Tích phân vượt miền số hữu hạn.');
end

function I = hinhThang(buoc, y)
I = sum(buoc.*(y(1:end-1)/2+y(2:end)/2));
end

function h = buocSimpson(x, buoc, N, moiCum)
assert(mod(N, moiCum) == 0, 'DoAn:SoDoanSimpson', ...
    'Số đoạn con N phải chia hết cho %d với công thức này.', moiCum);
h = (x(end)-x(1))/N;
dungSai = min(8*eps(max(abs(x))), abs(h)*1e-6);
assert(isfinite(h) && h ~= 0 && all(abs(buoc-h) <= dungSai), ...
    'DoAn:LuoiSimpson', 'Công thức Simpson cần lưới x cách đều.');
end

function I = simpsonMotPhanBa(h, y)
I = h/3*(y(1)+y(end)+4*sum(y(2:2:end-1))+2*sum(y(3:2:end-1)));
end

function I = simpsonBaPhanTam(h, y)
trong = y(2:end-1);
chiaHet = mod(1:numel(trong), 3) == 0;
I = 3*h/8*(y(1)+y(end)+3*sum(trong(~chiaHet))+2*sum(trong(chiaHet)));
end
