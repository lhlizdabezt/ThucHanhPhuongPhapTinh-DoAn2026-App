#import "code_layout.typ": code-file, code-part, code-title, dong, source-lines

#code-title([Đọc vectơ số – `DocDaySo.m`]) <ma-doc-day-so>

#code-file("DocDaySo.m", (
  (1, 2, [Định nghĩa hàm trả vectơ số thực hữu hạn nhận từ trường nhập.]),
  (3, 7, [Yêu cầu một chuỗi và hai giới hạn kích thước nguyên dương.]),
  dong(9, [Đổi chuỗi thành vectơ ký tự và bỏ khoảng trắng ở hai đầu.]),
  (
    10,
    12,
    [Nếu dãy có cặp ngoặc vuông ngoài cùng, bóc cặp ngoặc và bỏ khoảng trắng bên trong.],
  ),
  (
    13,
    15,
    [Định nghĩa mẫu số có dấu, phần thập phân và số mũ thập phân. Xác định dấu tách hợp lệ rồi ghép mẫu khớp trọn dãy.],
  ),
  (
    16,
    19,
    [Kiểm tra toàn bộ dãy bằng `regexp` và chỉ rõ cách nhập khi chuỗi sai định dạng.],
  ),
  dong(20, [Tách từng token số theo thứ tự xuất hiện và đổi sang `double`.]),
  (
    21,
    24,
    [Kiểm tra số phần tử. Khi hai giới hạn về số phần tử bằng nhau, báo đúng số phần tử bắt buộc.],
  ),
  (25, 27, [Nếu cho phép một khoảng số phần tử, báo cả hai cận.]),
  (
    28,
    30,
    [Loại phần tử vượt miền biểu diễn hữu hạn, chẳng hạn số mũ quá lớn.],
  ),
))

#code-title([Đọc biểu thức một biến – `BieuThucMotBien.m`]) <ma-bieu-thuc>
#let bt = source-lines("BieuThucMotBien.m")

#code-part(bt, 1, 23, (
  (1, 5, [Khai báo hàm chuyển một chuỗi biểu thức thành hàm số của biến `x`.]),
  dong(7, [Bỏ khoảng trắng ngoài và tiền tố `@(x)` nếu được gõ ở đầu chuỗi.]),
  (
    8,
    10,
    [Yêu cầu biểu thức có từ 1 đến 240 ký tự để giới hạn độ dài đầu vào.],
  ),
  (
    11,
    12,
    [Đặt mẫu nhận số, định danh và phép toán theo phần tử. Ký tự còn lại được giữ để kiểm tra ở bước cú pháp.],
  ),
  (
    13,
    15,
    [Tách chuỗi thành token, bỏ token khoảng trắng và bắt đầu tại vị trí 1.],
  ),
  (
    16,
    19,
    [Lập danh sách tên hàm cho phép và các hàm MATLAB tương ứng. `ln` và `log` cùng gọi logarit tự nhiên.],
  ),
  dong(20, [Phân tích biểu thức từ mức ưu tiên cộng và trừ.]),
  (
    21,
    23,
    [Nếu còn token sau khi đã đọc biểu thức, báo vị trí toán tử hoặc ngoặc chưa đúng.],
  ),
))

#code-part(bt, 25, 51, (
  (25, 26, [Hàm `parseSum` bắt đầu bằng cách đọc một tích.]),
  (
    27,
    31,
    [Khi gặp dấu cộng hoặc trừ, lấy dấu rồi ghép tích tiếp theo vào kết quả theo thứ tự từ trái sang phải.],
  ),
  (33, 34, [Hàm `parseProduct` bắt đầu bằng toán hạng có thể có dấu một ngôi.]),
  (
    35,
    39,
    [Nhận phép nhân hoặc chia có hoặc không có dấu chấm. Lấy ký tự cuối để dùng chung phép toán theo phần tử.],
  ),
  (41, 44, [Khi gặp dấu một ngôi, đọc đệ quy phần toán hạng đi sau dấu.]),
  (
    45,
    47,
    [Với dấu âm, tạo hiệu của hằng 0 và toán hạng. Với dấu dương, giữ nguyên toán hạng đã đọc.],
  ),
  (
    48,
    51,
    [Nếu đầu biểu thức không có dấu một ngôi, chuyển xuống mức ưu tiên lũy thừa.],
  ),
))

#code-part(bt, 53, 78, (
  (
    53,
    55,
    [Đọc toán hạng đầu tiên và ghi nhận rằng chuỗi chưa có phép lũy thừa nào được ghép.],
  ),
  (
    56,
    57,
    [Khi token tiếp theo là lũy thừa, lấy toán tử và tiếp tục đọc số mũ.],
  ),
  (
    58,
    63,
    [Kiểm tra dấu của số mũ. Nếu có dấu, lấy dấu rồi đọc nguyên tử đi sau.],
  ),
  (
    64,
    67,
    [Yêu cầu dùng ngoặc khi số mũ có dấu xuất hiện trong một chuỗi nhiều phép lũy thừa.],
  ),
  (68, 70, [Đổi dấu của hàm số mũ nếu dấu vừa đọc là dấu âm.]),
  (
    71,
    74,
    [Ghép toán tử vào kết quả hiện tại, tiếp tục xử lý chuỗi lũy thừa theo thứ tự từ trái sang phải.],
  ),
  (
    76,
    78,
    [Hàm `isPower` nhận biết `^` và `.^` tại vị trí chưa đọc tiếp theo.],
  ),
))

#code-part(bt, 80, 113, (
  (80, 81, [Mở `parseAtom` và lấy token kế tiếp.]),
  (
    82,
    84,
    [Khi gặp ngoặc mở, phân tích biểu thức bên trong rồi yêu cầu ngoặc đóng.],
  ),
  (85, 90, [Tạo hàm đồng nhất cho biến `x` hoặc hàm hằng cho `pi` và `e`.]),
  (91, 95, [Nhận token số theo mẫu, đổi kiểu và yêu cầu giá trị hữu hạn.]),
  dong(96, [Tạo hàm nhận `x` và luôn trả lại hằng số vừa đọc.]),
  (
    97,
    101,
    [Tra tên trong danh sách cho phép. Tên phải có ngoặc mở ngay sau nó.],
  ),
  (
    102,
    105,
    [Đọc đối số, xác nhận ngoặc đóng, lấy hàm tương ứng rồi hợp hàm với đối số đã đọc.],
  ),
  (
    109,
    113,
    [Hàm `requireClose` lấy token tiếp theo và báo lỗi nếu token đó khác dấu đóng ngoặc.],
  ),
))

#code-part(bt, 115, bt.len(), (
  (
    115,
    120,
    [Hàm `peek` xem token tại vị trí hiện tại. Mặc định trả chuỗi rỗng khi đã hết token.],
  ),
  (
    122,
    128,
    [Hàm `take` đọc token đang xét, báo thiếu thành phần khi token rỗng rồi tăng vị trí đọc thêm một.],
  ),
  (
    131,
    133,
    [Hàm `combine` chọn một phép trong tập toán tử đã khai báo và trả hàm kết hợp hai toán hạng.],
  ),
  (134, 135, [Tạo phép cộng giá trị của hai toán hạng tại cùng `x`.]),
  (136, 137, [Tạo phép trừ theo thứ tự toán hạng trái trừ toán hạng phải.]),
  (138, 139, [Tạo phép nhân theo phần tử.]),
  (140, 141, [Tạo phép chia theo phần tử.]),
  (142, 143, [Tạo phép lũy thừa theo phần tử.]),
))
