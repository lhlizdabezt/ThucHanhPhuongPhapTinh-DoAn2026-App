function [x, lichSu] = TimNghiem(phuongPhap, f, a, b, x0, saiSo, toiDa, g, df, ddf)
%TIMNGHIEM Tìm nghiệm thực trong khoảng phân li và trả bảng quá trình lặp.
% Các cột của lichSu lần lượt là lần lặp, x, f(x) và đại lượng dừng.
arguments
    phuongPhap (1,1) string
    f (1,1) function_handle
    a (1,1) double {mustBeReal, mustBeFinite}
    b (1,1) double {mustBeReal, mustBeFinite}
    x0 double {mustBeReal, mustBeFinite}
    saiSo (1,1) double {mustBeReal, mustBeFinite, mustBePositive}
    toiDa (1,1) double {mustBeInteger, mustBePositive} = 1000
    g = []
    df = []
    ddf = []
end
assert(a < b && isfinite(b-a), 'DoAn:KhoangNghiem', ...
    'Khoảng phân li phải có a < b và độ dài hữu hạn.');
assert(toiDa <= 100000, 'DoAn:GioiHanLap', ...
    'Giới hạn lặp phải không lớn hơn 100000.');
assert(any(phuongPhap == ["bisection", "fixedpoint", "newton"]), ...
    'DoAn:PhuongPhap', 'Phương pháp tìm nghiệm không hợp lệ.');
fa = giaTriTai(f, a);
fb = giaTriTai(f, b);
if fa == 0 || fb == 0
    x = a;
    if fb == 0 && fa ~= 0
        x = b;
    end
    lichSu = [0, x, 0, 0];
    return
end
assert(sign(fa) ~= sign(fb), 'DoAn:DoiDau', ...
    'Hai đầu khoảng phân li phải có giá trị f trái dấu.');
if phuongPhap == "bisection"
    [x, lichSu] = chiaDoi(f, a, b, fa, saiSo, toiDa);
    return
end
if phuongPhap == "fixedpoint"
    assert(isa(g, 'function_handle'), 'DoAn:HamLap', 'Cần nhập hàm lặp g(x).');
    if isempty(x0)
        x0 = a + (b-a)/2;
    end
    buoc = @(t, ft) giaTriTai(g, t);
else
    assert(isa(df, 'function_handle'), 'DoAn:DaoHamNghiem', 'Cần nhập đạo hàm f''(x).');
    if isempty(x0)
        x0 = diemDauNewton(f, ddf, a, b, fa, fb);
    end
    buoc = @(t, ft) tiepTuyen(t, ft, df);
end
assert(isscalar(x0) && x0 >= a && x0 <= b, 'DoAn:DiemLapDau', ...
    'Giá trị khởi đầu phải thuộc khoảng phân li [a, b].');
fx0 = giaTriTai(f, x0);
if fx0 == 0
    x = x0;
    lichSu = [0, x, 0, 0];
    return
end
lichSu = zeros(toiDa, 4);
for k = 1:toiDa
    x = buoc(x0, fx0);
    assert(isfinite(x) && x >= a && x <= b, 'DoAn:RaKhoiKhoang', ...
        'Dãy lặp đi ra ngoài khoảng phân li. Hãy kiểm tra hàm lặp hoặc x₀.');
    fx = giaTriTai(f, x);
    buocLap = abs(x-x0);
    lichSu(k,:) = [k, x, fx, buocLap];
    assert(buocLap ~= 0 || abs(fx) <= 8*eps(min(abs([fa, fb]))), 'DoAn:LapDung', ...
        'Dãy lặp ngừng dịch chuyển khi f(x) còn khác 0. Hãy kiểm tra hàm lặp hoặc đạo hàm.');
    if buocLap < saiSo || fx == 0
        lichSu = lichSu(1:k,:);
        return
    end
    x0 = x;
    fx0 = fx;
end
error('DoAn:KhongHoiTu', 'Chưa đạt sai số sau %d lần lặp.', toiDa);
end

function [c, lichSu] = chiaDoi(f, a, b, fa, saiSo, toiDa)
lichSu = zeros(toiDa, 4);
for k = 1:toiDa
    c = a + (b-a)/2;
    fc = giaTriTai(f, c);
    phanDoiDuoc = c > a && c < b;
    if fc == 0
        a = c;
        b = c;
    elseif sign(fa) ~= sign(fc)
        b = c;
    else
        a = c;
        fa = fc;
    end
    doDai = b-a;
    lichSu(k,:) = [k, c, fc, doDai];
    if doDai < saiSo
        lichSu = lichSu(1:k,:);
        return
    end
    assert(phanDoiDuoc, 'DoAn:GioiHanChinhXac', ...
        'Đã đạt giới hạn làm tròn số trước khi độ dài khoảng đạt yêu cầu.');
end
error('DoAn:KhongHoiTu', 'Chưa đạt sai số sau %d lần lặp.', toiDa);
end

function x = diemDauNewton(f, ddf, a, b, fa, fb)
if isa(ddf, 'function_handle')
    if sign(fb) == sign(giaTriTai(ddf, b))
        x = b;
        return
    end
    if sign(fa) == sign(giaTriTai(ddf, a))
        x = a;
        return
    end
end
x = a + (b-a)/2;
assert(giaTriTai(f, x) == 0, 'DoAn:KhoiTaoNewton', ...
    'Hãy nhập x₀ hoặc cung cấp f''''(x) để chọn đầu mút cùng dấu với f.');
end

function x1 = tiepTuyen(x, fx, df)
doc = giaTriTai(df, x);
assert(doc ~= 0, 'DoAn:TiepTuyenNgang', 'Đạo hàm bằng 0 tại xấp xỉ hiện tại.');
x1 = x - fx/doc;
end

function y = giaTriTai(f, x)
y = f(x);
assert(isnumeric(y) && isscalar(y) && isreal(y) && isfinite(y), ...
    'DoAn:GiaTriHam', 'Hàm phải cho một giá trị thực hữu hạn tại x = %.8g.', x);
end
