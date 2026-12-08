function evaluate = BieuThucMotBien(expression)
% Chuyển biểu thức một biến thành hàm số bằng ngữ pháp số học giới hạn.
arguments
    expression (1,1) string
end

input = regexprep(strtrim(char(expression)), '^@\(\s*x\s*\)\s*', '');
if isempty(input) || numel(input) > 240
    error('PPT:Input:BieuThuc', 'Nhập biểu thức của x dài từ 1 đến 240 ký tự.');
end
numberPattern = '(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][+-]?\d+)?';
pattern = ['\s+|' numberPattern '|[A-Za-z][A-Za-z0-9_]*|\.[*/^]|.'];
tokens = regexp(input, pattern, 'match');
tokens = tokens(~cellfun(@(token) all(isspace(token)), tokens));
position = 1;
allowedNames = {'sin','cos','tan','cot','asin','acos','atan','acot', ...
    'sind','cosd','tand','sinh','cosh','tanh','log','ln','log10','log2','exp','sqrt','abs'};
allowedFunctions = {@sin,@cos,@tan,@cot,@asin,@acos,@atan,@acot, ...
    @sind,@cosd,@tand,@sinh,@cosh,@tanh,@log,@log,@log10,@log2,@exp,@sqrt,@abs};
evaluate = parseSum();
if position <= numel(tokens)
    error('PPT:Input:DauToanTu', 'Cần dấu toán tử hoặc dấu ngoặc đúng vị trí.');
end

    function fn = parseSum()
        fn = parseProduct();
        while any(strcmp(peek(), {'+','-'}))
            operation = take();
            fn = combine(fn, parseProduct(), operation);
        end
    end

    function fn = parseProduct()
        fn = parseUnary();
        while any(strcmp(peek(), {'*','/','.*','./'}))
            operation = take();
            fn = combine(fn, parseUnary(), operation(end));
        end
    end

    function fn = parseUnary()
        if any(strcmp(peek(), {'+','-'}))
            operation = take();
            fn = parseUnary();
            if strcmp(operation, '-')
                fn = combine(@(x) 0, fn, '-');
            end
        else
            fn = parsePower();
        end
    end

    function fn = parsePower()
        fn = parseAtom();
        hasPower = false;
        while isPower()
            take();
            signToken = peek();
            signedExponent = any(strcmp(signToken, {'+','-'}));
            if signedExponent
                take();
            end
            exponent = parseAtom();
            if signedExponent && (hasPower || isPower())
                error('PPT:Input:ThuTuLuyThua', ...
                    'Dùng dấu ngoặc cho số mũ có dấu trong chuỗi lũy thừa.');
            end
            if strcmp(signToken, '-')
                exponent = combine(@(x) 0, exponent, '-');
            end
            fn = combine(fn, exponent, '^');
            hasPower = true;
        end
    end

    function found = isPower()
        found = any(strcmp(peek(), {'^','.^'}));
    end

    function fn = parseAtom()
        token = take();
        if strcmp(token, '(')
            fn = parseSum();
            requireClose();
        elseif strcmp(token, 'x')
            fn = @(x) x;
        elseif strcmp(token, 'pi')
            fn = @(x) pi;
        elseif strcmp(token, 'e')
            fn = @(x) exp(1);
        elseif ~isempty(regexp(token, ['^' numberPattern '$'], 'once'))
            literal = str2double(token);
            if ~isfinite(literal)
                error('PPT:Input:HuuHan', 'Hằng số trong biểu thức phải hữu hạn.');
            end
            fn = @(x) literal;
        else
            index = find(strcmp(allowedNames,token), 1);
            if isempty(index) || ~strcmp(take(), '(')
                error('PPT:Input:KyHieu', 'Ký hiệu hoặc hàm “%s” không hợp lệ.', token);
            end
            argument = parseSum();
            requireClose();
            operation = allowedFunctions{index};
            fn = @(x) operation(argument(x));
        end
    end

    function requireClose()
        if ~strcmp(take(), ')')
            error('PPT:Input:Ngoac', 'Thiếu dấu ngoặc đóng trong biểu thức.');
        end
    end

    function token = peek()
        token = '';
        if position <= numel(tokens)
            token = tokens{position};
        end
    end

    function token = take()
        token = peek();
        if isempty(token)
            error('PPT:Input:BieuThuc', 'Biểu thức chưa hoàn chỉnh.');
        end
        position = position + 1;
    end
end

function fn = combine(left, right, operation)
% Mỗi nút chỉ thực hiện một toán tử số học đã biết.
switch operation
    case '+'
        fn = @(x) left(x) + right(x);
    case '-'
        fn = @(x) left(x) - right(x);
    case '*'
        fn = @(x) left(x) .* right(x);
    case '/'
        fn = @(x) left(x) ./ right(x);
    case '^'
        fn = @(x) left(x) .^ right(x);
end
end
