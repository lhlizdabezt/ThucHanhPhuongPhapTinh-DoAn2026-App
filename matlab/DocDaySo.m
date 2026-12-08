function values = DocDaySo(textValue, minimumCount, maximumCount)
% Đọc dãy số thực hữu hạn viết dưới dạng thập phân hoặc ký pháp e.
arguments
    textValue (1,1) string
    minimumCount (1,1) double {mustBeInteger,mustBePositive}
    maximumCount (1,1) double {mustBeInteger,mustBePositive}
end

input = strtrim(char(textValue));
if startsWith(input,'[') && endsWith(input,']')
    input = strtrim(input(2:end-1));
end
number = '[+-]?(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][+-]?\d+)?';
separator = '(?:\s*[,;]\s*|\s+)';
pattern = ['^' number '(?:' separator number ')*$'];
if isempty(regexp(input, pattern, 'once'))
    error('PPT:Input:DaySo', ['Nhập số thực, dùng dấu chấm cho phần thập phân ' ...
        'và ngăn cách các phần tử bằng khoảng trắng, dấu phẩy hoặc dấu chấm phẩy.']);
end
values = str2double(regexp(input, number, 'match'));
if numel(values) < minimumCount || numel(values) > maximumCount
    if minimumCount == maximumCount
        error('PPT:Input:SoLuong', 'Trường này cần đúng %d giá trị.', minimumCount);
    end
    error('PPT:Input:SoLuong', 'Số phần tử hợp lệ từ %d đến %d.', ...
        minimumCount, maximumCount);
end
if any(~isfinite(values))
    error('PPT:Input:HuuHan', 'Mỗi số nhập vào phải hữu hạn.');
end
end
