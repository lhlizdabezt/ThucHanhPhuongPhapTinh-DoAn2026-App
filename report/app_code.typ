#import "style.typ": codelink
#import "code_layout.typ": code-part, code-title, dong, source-lines

#code-title([Chuyển sự kiện và bố trí – `XuLyPhuongPhapTinh.m`]) <ma-dieu-phoi>
#let xu-ly = source-lines("XuLyPhuongPhapTinh.m")

#code-part(xu-ly, 1, 22, (
  (
    1,
    3,
    [Nhận ứng dụng, hành động, mã chủ đề và khai báo năm thẻ tính toán có cùng cấu trúc điều khiển.],
  ),
  (4, 6, [Khi kích thước đổi, gọi hàm bố trí cho các thẻ tính toán.]),
  (
    7,
    12,
    [Khi khởi động, bố trí lại, sau đó nạp bộ mẫu và tính kết quả cho từng thẻ.],
  ),
  (
    13,
    15,
    [Khi người dùng chọn Nạp mẫu, đặt mẫu và tính lại trên thẻ hiện tại.],
  ),
  (
    16,
    18,
    [Khi người dùng sửa dữ liệu, cập nhật các trường theo chế độ mới rồi xóa kết quả cũ.],
  ),
  (
    19,
    22,
    [Khi người dùng chọn Tính, chuyển tác vụ cho hàm `tinh` của chủ đề đã chọn.],
  ),
))

#code-part(xu-ly, 24, 57, (
  (24, 25, [Mở hàm đổi bố cục và đọc vị trí cùng kích thước cửa sổ.]),
  dong(
    26,
    [Tính kích thước mới theo chiều rộng và chiều cao tối thiểu lần lượt là 540 và 560 điểm ảnh.],
  ),
  (
    27,
    29,
    [Nếu phải chỉnh kích thước, giữ nguyên tọa độ cửa sổ và ghi lại hai kích thước.],
  ),
  (
    30,
    34,
    [Dùng dòng phụ rút gọn dưới 600 điểm ảnh. Ở kích thước lớn hơn, hiển thị thêm mã lớp.],
  ),
  (
    35,
    38,
    [Duyệt từng chủ đề, lấy lưới, khung nhập và khung kết quả theo tên thuộc tính.],
  ),
  (
    39,
    43,
    [Dưới 840 điểm ảnh, chuyển khung kết quả xuống hàng hai trước khi thu lưới về một cột.],
  ),
  (
    44,
    47,
    [Ở bố cục hai cột, cố định chiều rộng khung nhập và đặt khung kết quả ở bên phải.],
  ),
  (
    48,
    53,
    [Khi cửa sổ thấp hơn 680 điểm ảnh, giữ hàng nội dung cao 535 điểm ảnh để có thể cuộn. Ở chiều cao lớn hơn, cho hàng giãn theo khung.],
  ),
  (
    54,
    57,
    [Giữ khung nhập ở ô đầu tiên, kết thúc lượt xử lý và đóng hàm sau khi duyệt đủ các thẻ.],
  ),
))

#code-title([Nạp mẫu và đồng bộ trường nhập])

#code-part(xu-ly, 59, 96, (
  (
    59,
    61,
    [Đặt phương pháp về mục đầu tiên của danh sách rồi chọn bộ dữ liệu minh họa theo chủ đề.],
  ),
  (
    62,
    67,
    [Nạp phương trình, khoảng phân ly, sai số và số lượt tối đa. Để trống điểm đầu để minh họa chọn tự động.],
  ),
  (
    68,
    70,
    [Nạp hàm lặp $g$ và hai đạo hàm của phương trình cho lặp đơn và Newton.],
  ),
  (71, 74, [Nạp hai dãy của bốn mốc nội suy và đặt điểm hỏi tại $x=0.5$.]),
  (75, 78, [Nạp bốn cặp quan sát và đặt điểm dự đoán hồi quy tại $x=2.5$.]),
  (
    79,
    83,
    [Chọn nguồn hàm số và nạp $x^3+x$. Chuẩn bị các cặp quan sát của hàm tại năm mốc nguyên cho chế độ bảng.],
  ),
  (84, 86, [Đặt điểm tính $x=1$, bước $h=0.1$ và cấp sai số một.]),
  (
    87,
    91,
    [Chọn nguồn hàm số cho tích phân và nạp $e^x$ trên $[0,1]$ với 12 đoạn.],
  ),
  (
    92,
    94,
    [Chuẩn bị bảy cặp của $y=1+x^2+x^3$. Sáu đoạn đều thỏa điều kiện về số đoạn của cả hai quy tắc Simpson.],
  ),
  (95, 96, [Đồng bộ trường nhập với lựa chọn vừa nạp, rồi kết thúc hàm.]),
))

#code-part(xu-ly, 98, 139, (
  (
    98,
    101,
    [Đọc chủ đề. Ở thẻ nghiệm, lấy phương pháp hiện tại để chọn trường cần nhập.],
  ),
  dong(102, [Mở trường $g$ khi chọn lặp đơn.]),
  (
    103,
    105,
    [Mở $f'$ và $f''$ khi chọn Newton. Mở $x_0$ cho lặp đơn và Newton.],
  ),
  (
    106,
    112,
    [Thay lời nhắc theo phương pháp, gồm khoảng phân ly, hàm lặp hoặc dữ liệu khởi đầu cho Newton.],
  ),
  (
    113,
    118,
    [Ở thẻ đạo hàm, mở trường hàm và bước cho nguồn hàm, hoặc hai trường $x,y$ cho nguồn bảng.],
  ),
  (
    119,
    123,
    [Sai phân trung tâm dùng cấp hai cố định. Hai hướng còn lại cho phép chọn cấp sai số.],
  ),
  (
    124,
    130,
    [Ở thẻ tích phân, kiểm tra nguồn để mở các trường hàm, cận và số đoạn hoặc hai dãy số liệu.],
  ),
  (
    134,
    139,
    [Hàm `onOff` đổi giá trị logic sang `'on'` hoặc `'off'` để đặt trạng thái của điều khiển.],
  ),
))

#code-title([Làm mới vùng kết quả và gọi phép tính])

#code-part(xu-ly, 141, 185, (
  (
    141,
    146,
    [Lấy trục của chủ đề, tắt chú giải, xóa đối tượng đồ thị, tắt chồng đồ thị và giữ kiểu trục khi vẽ lại.],
  ),
  dong(147, [Ẩn thanh công cụ trục để tránh che chú giải trong vùng kết quả.]),
  (
    148,
    152,
    [Đưa giới hạn trục về tự động, đặt tiêu đề và nhãn trục mặc định, bật lưới.],
  ),
  (
    153,
    154,
    [Lấy bảng hiện tại và thay dữ liệu bằng ma trận rỗng có đúng số cột.],
  ),
  (
    155,
    158,
    [Lấy vùng kết quả dạng văn bản, đặt màu mặc định và nhắc tính lại với dữ liệu hiện tại.],
  ),
  (
    160,
    163,
    [Khi bắt đầu tính, xóa kết quả cũ rồi lấy phương pháp và trục hiện tại.],
  ),
  (
    164,
    176,
    [Dùng `try` để tiếp nhận kết quả từ hàm chuyên trách ứng với một trong năm chủ đề.],
  ),
  (
    177,
    178,
    [Chỉ ghi bảng và văn bản mới sau khi phép tính của chủ đề hoàn thành.],
  ),
  (
    179,
    185,
    [Nếu xử lý không thành công, dọn cả kết quả dở dang, đổi màu thông báo và trình bày nội dung lỗi.],
  ),
))

#code-title([Thực thi yêu cầu tìm nghiệm])

#code-part(xu-ly, 187, 225, (
  (
    187,
    191,
    [Đọc hàm $f(x)$ và đúng hai số của khoảng phân li rồi gán hai đầu mút.],
  ),
  (
    192,
    198,
    [Đặt các tham số tùy chọn là rỗng. Đọc $x_0$ khi trường này có giá trị và đang dùng phương pháp lặp.],
  ),
  (
    199,
    206,
    [Đọc $g(x)$ cho lặp đơn hoặc $f'(x)$ cho Newton. Nếu người dùng cấp $f''(x)$, đọc thêm đạo hàm này.],
  ),
  (
    207,
    212,
    [Lấy sai số và số lần lặp tối đa. Số lần lặp tại giao diện phải là số nguyên từ 1 đến 2000.],
  ),
  dong(
    213,
    [Gọi #codelink(<ma-tim-nghiem>, "TimNghiem.m") để nhận nghiệm và toàn bộ bảng lặp.],
  ),
  (
    214,
    218,
    [Lấy 401 điểm, vẽ $f$ trên khoảng phân li và thêm đường tham chiếu $y=0$.],
  ),
  (
    219,
    222,
    [Đánh dấu điểm nghiệm gần đúng rồi gắn tiêu đề, nhãn và chú giải cho trục.],
  ),
  (
    223,
    225,
    [Tạo văn bản kết quả từ nghiệm, số lượt, phần dư và đại lượng dừng của lượt cuối.],
  ),
))

#code-title([Thực thi yêu cầu nội suy và hồi quy])

#code-part(xu-ly, 227, 239, (
  (
    227,
    230,
    [Đọc từ 2 đến 16 giá trị cho mỗi dãy mốc rồi lấy điểm cần nội suy $x_q$.],
  ),
  dong(
    231,
    [Gọi #codelink(<ma-noi-suy>, "NoiSuy.m") để lấy giá trị, các hệ số và hàm đánh giá đa thức.],
  ),
  (
    232,
    234,
    [Lấy 401 điểm bao phủ miền mốc và điểm hỏi. Vẽ đa thức, rồi tạo văn bản hiển thị giá trị và biểu thức khai triển.],
  ),
  (235, 237, [Chuẩn bị dòng thông báo riêng nếu điểm hỏi nằm ngoài miền mốc.]),
  (
    238,
    239,
    [Lập bảng gồm hoành độ, tung độ đã nhập và giá trị đa thức tại từng mốc.],
  ),
))

#code-part(xu-ly, 241, 270, (
  (
    241,
    244,
    [Đọc dữ liệu hồi quy từ hai dãy và lấy điểm dự đoán. Mỗi dãy có từ 2 đến 2001 phần tử.],
  ),
  (245, 247, [Yêu cầu $x_q>0$ cho hai mô hình dùng logarit của hoành độ.]),
  (
    248,
    252,
    [Gọi #codelink(<ma-hoi-quy>, "HoiQuy.m"), đánh giá dự đoán rồi xác nhận dự đoán là một số thực hữu hạn.],
  ),
  (
    253,
    254,
    [Lấy lưới vẽ bao phủ các điểm quan sát và điểm dự đoán, rồi vẽ mô hình.],
  ),
  (
    255,
    257,
    [Khi chọn mô hình đường thẳng, đảo thứ tự hệ số để `daThuc` nhận đúng quy ước theo lũy thừa giảm dần.],
  ),
  (
    258,
    264,
    [Với ba mô hình còn lại, định dạng hệ số theo dạng lũy thừa, mũ tự nhiên hoặc logarit.],
  ),
  (
    265,
    268,
    [Hiển thị biểu thức, dự đoán và thông báo khi dự đoán ngoài miền mẫu quan sát.],
  ),
  (269, 270, [Lập bảng $x$, $y$, $hat(y)$ và phần dư $y-hat(y)$.]),
))

#code-title([Thực thi yêu cầu đạo hàm])

#code-part(xu-ly, 272, 303, (
  (272, 274, [Đọc điểm cần tính và đổi cấp sai số từ mã chuỗi sang số.]),
  (
    275,
    280,
    [Nếu nguồn là hàm, đọc biểu thức và gọi #codelink(<ma-dao-ham>, "DaoHam.m") với bước đã nhập. Lấy 241 điểm để vẽ trên miền cục bộ.],
  ),
  (
    281,
    287,
    [Nếu nguồn là bảng, đọc hai dãy và gọi cùng hàm với bước suy ra từ dữ liệu. Sau đó sắp các cặp theo hoành độ để vẽ.],
  ),
  (
    289,
    292,
    [Vẽ đường dữ liệu, giữ hình cũ và đánh dấu các nút được dùng trong sai phân.],
  ),
  (
    293,
    295,
    [Thêm đường đứng qua $x_q$, tắt chế độ giữ hình rồi đặt tên và chú giải trục.],
  ),
  (
    296,
    299,
    [Xác định $h$ từ bước nhỏ nhất giữa các nút. Với sai phân trung tâm, hai nút cách nhau $2h$.],
  ),
  (
    300,
    303,
    [Hiển thị đạo hàm gần đúng, bước và cấp sai số cắt cụt. Đưa hai dãy mốc đã dùng vào bảng.],
  ),
))

#code-title([Thực thi yêu cầu tích phân])

#code-part(xu-ly, 305, 333, (
  (305, 309, [Nếu nguồn là hàm, đọc biểu thức, hai cận và số đoạn.]),
  (
    310,
    315,
    [Yêu cầu số đoạn nguyên từ 1 đến 2000 và cận dưới nhỏ hơn cận trên.],
  ),
  (316, 317, [Tạo $N+1$ nút cách đều và đánh giá hàm ở từng nút.]),
  (318, 321, [Nếu nguồn là bảng, đọc dãy hoành độ và tung độ đã nhập.]),
  dong(
    322,
    [Gọi #codelink(<ma-tich-phan>, "TichPhan.m") với quy tắc đã chọn, nhận giá trị tích phân và các nút.],
  ),
  (
    323,
    325,
    [Ghép hai điểm trên trục hoành với các nút để tô đa giác dưới đường nối các mẫu.],
  ),
  (
    326,
    329,
    [Giữ miền đã tô, vẽ đường nối và điểm đánh dấu tại các nút rồi đặt nhãn và chú giải.],
  ),
  (
    330,
    333,
    [Hiển thị giá trị, hai đầu miền và số đoạn. Ghi các cặp $(x_i,y_i)$ vào bảng.],
  ),
))

#code-title([Lấy mẫu, vẽ và định dạng đa thức])

#code-part(xu-ly, 335, 359, (
  (
    335,
    340,
    [Lấy mẫu để vẽ, đánh dấu các giá trị phức hoặc không hữu hạn rồi thay chúng bằng `NaN` để ngắt nét tại đó.],
  ),
  (
    342,
    343,
    [Mở hàm vẽ chung cho nội suy và hồi quy. Vẽ đường đa thức hoặc đường mô hình trước.],
  ),
  (
    344,
    347,
    [Giữ đường đang có, đánh dấu dữ liệu quan sát bằng vòng tròn và điểm dự đoán bằng hình thoi.],
  ),
  (348, 350, [Tắt chế độ giữ hình và gọi hàm đặt nhãn.]),
  (
    352,
    359,
    [Bật lưới, đặt tiêu đề, nhãn trục và chú giải. Tắt xử lý cú pháp TeX cho các chuỗi hiển thị.],
  ),
))

#code-part(xu-ly, 361, xu-ly.len(), (
  (
    361,
    364,
    [Cấp chỗ cho các số hạng của đa thức rồi suy bậc từ thứ tự hệ số.],
  ),
  (365, 367, [Bỏ số hạng có hệ số bằng 0.]),
  (
    368,
    375,
    [Tạo chuỗi cho hạng tự do, hạng bậc một hoặc hạng bậc cao. Ghi dấu ngay trong chuỗi định dạng của hệ số.],
  ),
  (376, 378, [Xóa các chuỗi rỗng. Nếu không còn số hạng, trả chuỗi `'0'`.]),
  (
    379,
    385,
    [Ghép các số hạng, đổi sang chuỗi ký tự và bỏ dấu cộng thừa ở đầu.],
  ),
  (387, 389, [Trả bộ ba thành phần màu xanh cho đường biểu diễn.]),
  (391, 393, [Trả bộ ba thành phần màu cam cho điểm đánh dấu.]),
))
