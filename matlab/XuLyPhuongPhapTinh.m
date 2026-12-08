function XuLyPhuongPhapTinh(app, action, topic)
% Điều phối sự kiện và hiển thị của ứng dụng PhuongPhapTinh.
topics = ["Nghiem", "NoiSuy", "HoiQuy", "DaoHam", "TichPhan"];
switch action
    case "resize"
        doiBoCuc(app, topics);
    case "startup"
        doiBoCuc(app, topics);
        for name = topics
            datMau(app, name);
            tinh(app, name);
        end
    case "mau"
        datMau(app, topic);
        tinh(app, topic);
    case "sua"
        dongBoCheDo(app, topic);
        xoaKetQua(app, topic);
    case "tinh"
        tinh(app, topic);
end
end

function doiBoCuc(app, topics)
position = app.UIFigure.Position;
dimensions = max(position(3:4), [540, 560]);
if any(dimensions ~= position(3:4))
    app.UIFigure.Position = [position(1:2), dimensions];
end
if dimensions(1) < 600
    app.DongPhu.Text = 'Đồ án cuối kỳ  ·  Lương Hải Long';
else
    app.DongPhu.Text = 'Đồ án cuối kỳ  ·  Lương Hải Long  ·  24DTV_DKD3';
end
for topic = topics
    grid = app.("Luoi" + topic);
    input = app.("BangNhap" + topic);
    output = app.("BangRa" + topic);
    if dimensions(1) < 840
        grid.RowHeight = {530, 460};
        output.Layout.Column = 1;
        output.Layout.Row = 2;
        grid.ColumnWidth = {'1x'};
    else
        grid.ColumnWidth = {342,'1x'};
        output.Layout.Row = 1;
        output.Layout.Column = 2;
        if dimensions(2) < 680
            grid.RowHeight = {535};
        else
            grid.RowHeight = {'1x'};
        end
    end
    input.Layout.Row = 1;
    input.Layout.Column = 1;
end
end

function datMau(app, topic)
app.("PP" + topic).Value = app.("PP" + topic).ItemsData{1};
switch topic
    case "Nghiem"
        app.FNghiem.Value = 'x^3 + x - 3';
        app.KhoangNghiem.Value = '[1 2]';
        app.SaiSoNghiem.Value = 1e-8;
        app.SoLapNghiem.Value = 100;
        app.XDauNghiem.Value = '';
        app.GNghiem.Value = '(3 - x)^(1/3)';
        app.DFNghiem.Value = '3*x^2 + 1';
        app.DDFNghiem.Value = '6*x';
    case "NoiSuy"
        app.XNoiSuy.Value = '[-1 0 1 2]';
        app.YNoiSuy.Value = '[-3 1 3 9]';
        app.DiemNoiSuy.Value = 0.5;
    case "HoiQuy"
        app.XHoiQuy.Value = '[1 2 3 4]';
        app.YHoiQuy.Value = '[2 3 5 8]';
        app.DiemHoiQuy.Value = 2.5;
    case "DaoHam"
        app.NguonDaoHam.Value = 'function';
        app.FDaoHam.Value = 'x^3 + x';
        app.XDaoHam.Value = '[-1 0 1 2 3]';
        app.YDaoHam.Value = '[-2 0 2 10 30]';
        app.DiemDaoHam.Value = 1;
        app.HDaoHam.Value = 0.1;
        app.BacDaoHam.Value = '1';
    case "TichPhan"
        app.NguonTichPhan.Value = 'function';
        app.FTichPhan.Value = 'exp(x)';
        app.KhoangTichPhan.Value = '[0 1]';
        app.SoDoanTichPhan.Value = 12;
        app.XTichPhan.Value = '[0 0.5 1 1.5 2 2.5 3]';
        app.YTichPhan.Value = '[1 1.375 3 6.625 13 22.875 37]';
end
dongBoCheDo(app, topic);
end

function dongBoCheDo(app, topic)
switch topic
    case "Nghiem"
        method = app.PPNghiem.Value;
        app.GNghiem.Enable = onOff(strcmp(method, 'fixedpoint'));
        app.DFNghiem.Enable = onOff(strcmp(method, 'newton'));
        app.DDFNghiem.Enable = app.DFNghiem.Enable;
        app.XDauNghiem.Enable = onOff(~strcmp(method, 'bisection'));
        if strcmp(method, 'bisection')
            app.GoiYNghiem.Text = 'Nhập khoảng phân li của hàm liên tục. Chia đôi dùng sai số b − a.';
        elseif strcmp(method, 'fixedpoint')
            app.GoiYNghiem.Text = 'Nhập g(x) sao cho x = g(x). Bỏ trống x₀ để lấy trung điểm.';
        else
            app.GoiYNghiem.Text = 'Nhập f′(x) và x₀. Có thể bỏ trống x₀ khi đã nhập f″(x).';
        end
    case "DaoHam"
        fromFunction = strcmp(app.NguonDaoHam.Value, 'function');
        app.FDaoHam.Enable = onOff(fromFunction);
        app.HDaoHam.Enable = onOff(fromFunction);
        app.XDaoHam.Enable = onOff(~fromFunction);
        app.YDaoHam.Enable = onOff(~fromFunction);
        central = strcmp(app.PPDaoHam.Value, 'central');
        if central
            app.BacDaoHam.Value = '2';
        end
        app.BacDaoHam.Enable = onOff(~central);
    case "TichPhan"
        fromFunction = strcmp(app.NguonTichPhan.Value, 'function');
        app.FTichPhan.Enable = onOff(fromFunction);
        app.KhoangTichPhan.Enable = onOff(fromFunction);
        app.SoDoanTichPhan.Enable = onOff(fromFunction);
        app.XTichPhan.Enable = onOff(~fromFunction);
        app.YTichPhan.Enable = onOff(~fromFunction);
end
end

function value = onOff(flag)
value = 'off';
if flag
    value = 'on';
end
end

function xoaKetQua(app, topic)
ax = app.("Truc" + topic);
legend(ax, 'off');
delete(allchild(ax));
hold(ax, 'off');
ax.NextPlot = 'replacechildren';
ax.Toolbar.Visible = 'off';
axis(ax, 'auto');
title(ax, 'Đồ thị');
xlabel(ax, 'x');
ylabel(ax, 'y');
grid(ax, 'on');
table = app.("BangSo" + topic);
table.Data = zeros(0, numel(table.ColumnName));
output = app.("KetQua" + topic);
output.FontColor = [0.09 0.20 0.33];
output.Value = {'Dữ liệu đã thay đổi. Chọn Tính để cập nhật.'};
end

function tinh(app, topic)
xoaKetQua(app, topic);
method = app.("PP" + topic).Value;
ax = app.("Truc" + topic);
try
    switch topic
        case "Nghiem"
            [summary, data] = tinhNghiem(app, ax, method);
        case "NoiSuy"
            [summary, data] = tinhNoiSuy(app, ax, method);
        case "HoiQuy"
            [summary, data] = tinhHoiQuy(app, ax, method);
        case "DaoHam"
            [summary, data] = tinhDaoHam(app, ax, method);
        case "TichPhan"
            [summary, data] = tinhTichPhan(app, ax, method);
    end
    app.("BangSo" + topic).Data = data;
    app.("KetQua" + topic).Value = summary;
catch problem
    xoaKetQua(app, topic);
    output = app.("KetQua" + topic);
    output.FontColor = [0.61 0.12 0.16];
    output.Value = {'Không thể tính với dữ liệu hiện tại.', problem.message};
end
end

function [summary, data] = tinhNghiem(app, ax, method)
f = BieuThucMotBien(app.FNghiem.Value);
interval = DocDaySo(app.KhoangNghiem.Value, 2, 2);
a = interval(1);
b = interval(2);
g = [];
df = [];
ddf = [];
x0 = [];
if ~strcmp(method,'bisection') && strlength(strtrim(app.XDauNghiem.Value)) > 0
    x0 = DocDaySo(app.XDauNghiem.Value, 1, 1);
end
if strcmp(method,'fixedpoint')
    g = BieuThucMotBien(app.GNghiem.Value);
elseif strcmp(method,'newton')
    df = BieuThucMotBien(app.DFNghiem.Value);
    if strlength(strtrim(app.DDFNghiem.Value)) > 0
        ddf = BieuThucMotBien(app.DDFNghiem.Value);
    end
end
tol = app.SaiSoNghiem.Value;
maxIterations = app.SoLapNghiem.Value;
if ~isscalar(maxIterations) || mod(maxIterations,1) ~= 0 || ...
        maxIterations < 1 || maxIterations > 2000
    error('PPT:App:SoLap', 'Số lần lặp tối đa là số nguyên từ 1 đến 2000.');
end
[root, data] = TimNghiem(method,f,a,b,x0,tol,maxIterations,g,df,ddf);
xp = linspace(a,b,401);
plot(ax,xp,giaTriVe(f,xp),'Color',xanh(),'LineWidth',1.8, ...
    'DisplayName','f(x)');
hold(ax,'on');
yline(ax,0,'Color',[0.55 0.60 0.66],'HandleVisibility','off');
plot(ax,root,f(root),'o','MarkerFaceColor',doCam(),'Color',doCam(), ...
    'MarkerSize',8,'DisplayName','Nghiệm gần đúng');
hold(ax,'off');
chuGiai(ax,'Đồ thị phương trình','x','f(x)');
summary = {sprintf('Nghiệm x ≈ %.12g     |     Số lần lặp: %d',root,data(end,1)); ...
    sprintf('f(x) = %.6g     |     Chỉ số dừng = %.6g',data(end,3),data(end,4))};
end

function [summary, data] = tinhNoiSuy(app, ax, method)
x = DocDaySo(app.XNoiSuy.Value, 2, 16);
y = DocDaySo(app.YNoiSuy.Value, 2, 16);
xq = app.DiemNoiSuy.Value;
[predicted, coeff, evaluate] = NoiSuy(method,x,y,xq);
xp = linspace(min([x xq]),max([x xq]),401);
drawFit(ax,x,y,xp,giaTriVe(evaluate,xp),xq,predicted,'Đa thức nội suy');
summary = {sprintf('P(%.10g) ≈ %.12g',xq,predicted); ['P(x) = ' daThuc(coeff)]};
if xq < min(x) || xq > max(x)
    summary{3} = 'Điểm hỏi nằm ngoài khoảng mốc (ngoại suy).';
end
data = [x(:) y(:) arrayfun(evaluate,x(:))];
end

function [summary, data] = tinhHoiQuy(app, ax, method)
x = DocDaySo(app.XHoiQuy.Value, 2, 2001);
y = DocDaySo(app.YHoiQuy.Value, 2, 2001);
xq = app.DiemHoiQuy.Value;
if any(strcmp(method, {'power','logarithmic'})) && xq <= 0
    error('PPT:App:MienHoiQuy', 'Giá trị dự đoán của mô hình này cần x > 0.');
end
[coeff, fitted, evaluate] = HoiQuy(method,x,y);
predicted = evaluate(xq);
if ~isscalar(predicted) || ~isreal(predicted) || ~isfinite(predicted)
    error('PPT:App:DuDoan', 'Giá trị dự đoán vượt miền thực hữu hạn.');
end
xp = linspace(min([x xq]),max([x xq]),401);
drawFit(ax,x,y,xp,giaTriVe(evaluate,xp),xq,predicted,'Đường hồi quy');
switch method
    case 'linear'
        equation = ['ŷ = ' daThuc(fliplr(coeff(:).'))];
    case 'power'
        equation = sprintf('ŷ = %.10g × x^(%.10g)', coeff(1), coeff(2));
    case 'exponential'
        equation = sprintf('ŷ = %.10g × exp(%.10g × x)', coeff(1), coeff(2));
    case 'logarithmic'
        equation = sprintf('ŷ = %.10g %+.10g × ln(x)', coeff(1), coeff(2));
end
summary = {equation; sprintf('Dự đoán tại x = %.10g     |     ŷ ≈ %.12g',xq,predicted)};
if xq < min(x) || xq > max(x)
    summary{3} = 'Điểm hỏi nằm ngoài miền mẫu quan sát.';
end
data = [x(:) y(:) fitted(:) y(:)-fitted(:)];
end

function [summary, data] = tinhDaoHam(app, ax, method)
xq = app.DiemDaoHam.Value;
order = str2double(app.BacDaoHam.Value);
if strcmp(app.NguonDaoHam.Value,'function')
    source = BieuThucMotBien(app.FDaoHam.Value);
    [derivative, xNodes, yNodes] = DaoHam(method,source,[],xq,app.HDaoHam.Value,order);
    xp = linspace(min(xNodes),max(xNodes),241);
    yp = giaTriVe(source,xp);
    legendName = 'Hàm số';
else
    x = DocDaySo(app.XDaoHam.Value,2,2001);
    y = DocDaySo(app.YDaoHam.Value,2,2001);
    [derivative, xNodes, yNodes] = DaoHam(method,x,y,xq,[],order);
    [xp, orderOfNodes] = sort(x);
    yp = y(orderOfNodes);
    legendName = 'Bảng dữ liệu';
end
plot(ax,xp,yp,'-','Color',xanh(),'LineWidth',1.6,'DisplayName',legendName);
hold(ax,'on');
plot(ax,xNodes,yNodes,'o','MarkerFaceColor',doCam(),'Color',doCam(), ...
    'DisplayName','Mốc dùng tính đạo hàm','MarkerSize',7);
xline(ax,xq,':','Color',[0.55 0.60 0.66],'HandleVisibility','off');
hold(ax,'off');
chuGiai(ax,'Các mốc sai phân','x','y');
h = min(diff(xNodes));
if strcmp(method,'central')
    h = h/2;
end
summary = {sprintf('f′(%.10g) ≈ %.12g',xq,derivative); ...
    sprintf('Bước h = %.10g     |     Sai số cắt cụt theo O(h^%d)',h,order)};
data = [xNodes(:) yNodes(:)];
end

function [summary, data] = tinhTichPhan(app, ax, method)
if strcmp(app.NguonTichPhan.Value,'function')
    f = BieuThucMotBien(app.FTichPhan.Value);
    interval = DocDaySo(app.KhoangTichPhan.Value,2,2);
    N = app.SoDoanTichPhan.Value;
    if mod(N,1) ~= 0 || N < 1 || N > 2000
        error('PPT:App:SoDoan', 'N phải là số nguyên từ 1 đến 2000.');
    end
    if interval(1) >= interval(2)
        error('PPT:App:Khoang', 'Nhập cận dưới nhỏ hơn cận trên.');
    end
    x = linspace(interval(1),interval(2),N+1);
    y = arrayfun(f,x);
else
    x = DocDaySo(app.XTichPhan.Value,2,2001);
    y = DocDaySo(app.YTichPhan.Value,2,2001);
end
[integralValue, nodes, values] = TichPhan(method,x,y);
patch(ax,[nodes(1) nodes nodes(end)],[0 values 0],[0.78 0.90 0.93], ...
    'EdgeColor','none', ...
    'DisplayName','Miền theo các nút');
hold(ax,'on');
plot(ax,nodes,values,'.-','Color',xanh(),'MarkerSize',12,'DisplayName','Nút lấy mẫu');
hold(ax,'off');
chuGiai(ax,'Miền tích phân và các nút lấy mẫu','x','y');
summary = {sprintf('Tích phân I ≈ %.12g',integralValue); ...
    sprintf('Từ %.10g đến %.10g     |     Số đoạn: %d',nodes(1),nodes(end),numel(nodes)-1)};
data = [nodes(:) values(:)];
end

function values = giaTriVe(evaluate, x)
values = arrayfun(evaluate,x);
invalid = ~isfinite(values) | imag(values) ~= 0;
values = real(values);
values(invalid) = NaN;
end

function drawFit(ax,x,y,xp,yp,xq,yq,name)
plot(ax,xp,yp,'Color',xanh(),'LineWidth',1.8,'DisplayName',name);
hold(ax,'on');
plot(ax,x,y,'o','Color',xanh(),'MarkerFaceColor','white','DisplayName','Dữ liệu');
plot(ax,xq,yq,'d','Color',doCam(),'MarkerFaceColor',doCam(), ...
    'MarkerSize',8,'DisplayName','Điểm dự đoán');
hold(ax,'off');
chuGiai(ax,name,'x','y');
end

function chuGiai(ax,name,xname,yname)
grid(ax,'on');
title(ax,name,'Interpreter','none');
xlabel(ax,xname,'Interpreter','none');
ylabel(ax,yname,'Interpreter','none');
legend(ax,'show','Location','best','FontName','Times New Roman', ...
    'FontSize',12,'Interpreter','none');
end

function eq = daThuc(coeff)
terms = strings(1,numel(coeff));
for k = 1:numel(coeff)
    exponent = numel(coeff) - k;
    if coeff(k) == 0
        continue
    end
    if exponent == 0
        terms(k) = sprintf('%+.10g',coeff(k));
    elseif exponent == 1
        terms(k) = sprintf('%+.10g × x',coeff(k));
    else
        terms(k) = sprintf('%+.10g × x^%d',coeff(k),exponent);
    end
end
terms = terms(terms ~= "");
if isempty(terms)
    eq = '0';
else
    eq = char(strjoin(terms, ' '));
    if startsWith(eq,'+')
        eq = eq(2:end);
    end
end
end

function value = xanh()
value = [0.10 0.32 0.54];
end

function value = doCam()
value = [0.73 0.28 0.14];
end
