function [d, moc, giaTri] = DaoHam(phuongPhap, nguon, y, xq, h, bac)
%DAOHAM Tính gần đúng đạo hàm bậc nhất bằng sai phân trên lưới cục bộ.
% Nguon là hàm f và y=[] hoặc là vectơ x với vectơ y đi kèm.
arguments
    phuongPhap (1,1) string
    nguon
    y double {mustBeReal, mustBeFinite}
    xq (1,1) double {mustBeReal, mustBeFinite}
    h double {mustBeReal, mustBeFinite} = []
    bac double {mustBeReal, mustBeFinite} = []
end
if isempty(bac)
    bac = 1 + (phuongPhap == "central");
end
assert(isscalar(bac) && any(bac == [1, 2]), 'DoAn:BacSaiSo', ...
    'Chọn cấp sai số O(h) hoặc O(h²).');
[lech, congThuc] = mauSaiPhan(phuongPhap, bac);
assert(isempty(h) || (isscalar(h) && h > 0), 'DoAn:BuocDaoHam', ...
    'Bước h phải là một số dương.');
if isa(nguon, 'function_handle')
    assert(~isempty(h), 'DoAn:BuocDaoHam', 'Cần nhập bước h khi dùng hàm số.');
    doLech = h*lech;
    moc = xq+doLech;
    assert(all(isfinite(moc)) && all(diff(moc) > 0), 'DoAn:MocDaoHam', ...
        'Các mốc sai phân không phân biệt hoặc vượt miền số hữu hạn.');
    dungSai = min(8*eps(max(abs([moc, xq]))), h*1e-6);
    assert(all(abs((moc-xq)-doLech) <= dungSai), 'DoAn:LuoiDaoHam', ...
        'Lưới sai phân thay đổi do làm tròn. Hãy dùng h lớn hơn hoặc đổi thang x.');
    giaTri = arrayfun(nguon, moc);
    assert(isnumeric(giaTri) && isreal(giaTri) && all(isfinite(giaTri)), ...
        'DoAn:GiaTriHam', 'Hàm số phải cho giá trị thực hữu hạn tại mọi mốc sai phân.');
else
    [moc, giaTri, h] = layMocDuLieu(nguon, y, xq, lech, h);
end
assert(bac == 1 || isfinite(2*h), 'DoAn:BuocDaoHam', ...
    'Hai lần bước h vượt miền số hữu hạn.');
d = congThuc(giaTri, h);
assert(isfinite(d), 'DoAn:DaoHamVuotMien', 'Đạo hàm vượt miền số hữu hạn.');
end

function [lech, congThuc] = mauSaiPhan(phuongPhap, bac)
switch phuongPhap
    case "forward"
        if bac == 1
            lech = [0, 1];
            congThuc = @haiDiem;
        else
            lech = [0, 1, 2];
            congThuc = @tienBaDiem;
        end
    case "backward"
        if bac == 1
            lech = [-1, 0];
            congThuc = @haiDiem;
        else
            lech = [-2, -1, 0];
            congThuc = @luiBaDiem;
        end
    case "central"
        assert(bac == 2, 'DoAn:BacTrungTam', 'Sai phân trung tâm dùng cấp O(h²).');
        lech = [-1, 1];
        congThuc = @trungTam;
    otherwise
        error('DoAn:PhuongPhap', 'Phương pháp đạo hàm không hợp lệ.');
end
end

function [moc, giaTri, h] = layMocDuLieu(x, y, xq, lech, h)
assert(isnumeric(x) && isreal(x) && isvector(x) && isvector(y) && ...
    all(isfinite(x)) && numel(x) == numel(y) && numel(x) >= 2, ...
    'DoAn:DuLieuDaoHam', 'Cần ít nhất hai cặp (x, y) thực hữu hạn.');
[x, viTri] = sort(double(x(:).'));
y = y(viTri);
assert(all(diff(x) > 0), 'DoAn:MocTrung', 'Các hoành độ phải phân biệt.');
[khoangCach, k] = min(abs(x-xq));
assert(khoangCach <= 8*eps(max(abs(x(k)), abs(xq))), 'DoAn:KhongTrungMoc', ...
    'Điểm tính đạo hàm phải trùng một hoành độ trong bảng dữ liệu.');
chiSo = k+lech;
assert(all(chiSo >= 1 & chiSo <= numel(x)), 'DoAn:ThieuMoc', ...
    'Thiếu mốc ở phía cần dùng. Hãy đổi phương pháp, cấp sai số hoặc điểm tính.');
moc = x(chiSo);
giaTri = y(chiSo);
cacBuoc = diff(x(min([chiSo, k]):max([chiSo, k])));
if isempty(h)
    h = cacBuoc(1);
end
dungSai = min(8*eps(max(abs(moc))), h*1e-6);
assert(isfinite(h) && all(abs(cacBuoc-h) <= dungSai), 'DoAn:LuoiDaoHam', ...
    'Các mốc lân cận cần cách đều theo bước h đã chọn.');
end

function d = haiDiem(y, h)
d = (y(2)-y(1))/h;
end

function d = tienBaDiem(y, h)
d = (4*(y(2)-y(1))-(y(3)-y(1)))/(2*h);
end

function d = luiBaDiem(y, h)
d = (4*(y(3)-y(2))-(y(3)-y(1)))/(2*h);
end

function d = trungTam(y, h)
d = (y(2)-y(1))/(2*h);
end
