#import "code_layout.typ": code-title, code-part, dong, source-lines

#code-title([Tìm nghiệm – `TimNghiem.m`]) <ma-tim-nghiem>
#let nghiem = source-lines("TimNghiem.m")

#code-part(nghiem, 1, 37, (
  (1, 3, [Khai báo hàm trả nghiệm và nhật ký bốn cột $k$, $x$, $f(x)$, đại lượng dừng.]),
  (4, 8, [Mở khối `arguments`. Yêu cầu tên phương pháp dạng chuỗi, hàm $f$ và hai đầu mút thực hữu hạn.]),
  (9, 11, [Cho phép để trống $x_0$. Yêu cầu sai số dương và giới hạn lặp nguyên dương, mặc định 1000.]),
  (12, 15, [Đặt $g$, $f'$ và $f''$ là đối số tùy theo phương pháp rồi đóng khối khai báo.]),
  (16, 19, [Kiểm tra thứ tự, độ dài khoảng phân li và giới hạn kích thước nhật ký.]),
  (20, 21, [Kiểm tra tên phương pháp theo ba lựa chọn đã cài đặt.]),
  (22, 23, [Tính $f(a)$ và $f(b)$ qua `giaTriTai`.]),
  (24, 28, [Nếu có nghiệm tại đầu mút, ưu tiên $a$ khi cả hai đầu mút đều là nghiệm.]),
  (29, 31, [Ghi nghiệm đầu mút ở lần lặp 0 và kết thúc sớm.]),
  (32, 33, [Kiểm tra hai giá trị trái dấu qua `sign` để giữ được điều kiện phân li mà tránh nhân hai giá trị có thể tràn số.]),
  (34, 37, [Chuyển riêng phương pháp chia đôi vào `chiaDoi` và trả kết quả.]),
))

#code-part(nghiem, 38, 77, (
  (38, 42, [Phương pháp lặp yêu cầu hàm $g(x)$. Khi $x_0$ để trống, lấy trung điểm khoảng.]),
  dong(43, [Tạo hàm một bước cho phương pháp lặp, thay giá trị đang xét bằng $g(x)$.]),
  (44, 45, [Chuyển sang nhánh Newton và xác nhận đã có $f'$.]),
  (46, 50, [Gọi `diemDauNewton` để chọn điểm khởi đầu nếu cần và tạo hàm thực hiện một bước Newton.]),
  (51, 52, [Kiểm tra $x_0$ là số vô hướng trong khoảng phân li.]),
  (53, 58, [Tính $f(x_0)$. Nếu nhận đúng 0, ghi nghiệm ở lần 0 và dừng.]),
  (59, 61, [Cấp trước nhật ký, bắt đầu vòng lặp và tính xấp xỉ tiếp theo.]),
  (62, 63, [Báo lỗi khi xấp xỉ mới ra ngoài khoảng hoặc vượt miền số hữu hạn.]),
  (64, 66, [Tính phần dư và độ dài bước $abs(x_k-x_(k-1))$, rồi ghi hàng $k$.]),
  (67, 68, [Khi bước lặp bằng 0, kiểm tra phần dư còn nằm trong ngưỡng làm tròn theo thang $min(abs(f(a)),abs(f(b)))$.]),
  (69, 72, [Nếu đạt sai số bước hoặc phần dư bằng 0, cắt các hàng chưa dùng và trả kết quả.]),
  (73, 77, [Chuyển cặp $x,f(x)$ sang lượt sau. Nếu hết lượt, báo chưa đạt sai số.]),
))

#code-part(nghiem, 79, 104, (
  (79, 81, [Mở hàm `chiaDoi`, cấp trước nhật ký và bắt đầu vòng lặp.]),
  (82, 84, [Tính trung điểm $c$, tính $f(c)$ và ghi nhận có thể chia đôi khoảng ở độ chính xác đang dùng.]),
  (85, 87, [Nếu $f(c)=0$, thu cả hai đầu mút về đúng nghiệm $c$.]),
  (88, 89, [Giữ nửa trái khi $f(a)$ và $f(c)$ trái dấu.]),
  (90, 93, [Trong trường hợp còn lại, giữ nửa phải rồi lưu giá trị hàm ở đầu trái mới.]),
  (94, 99, [Tính độ dài khoảng còn lại và ghi nhật ký. Cắt bảng và dừng khi độ dài này nhỏ hơn sai số.]),
  (100, 104, [Báo giới hạn làm tròn khi không biểu diễn được trung điểm ở trong khoảng mở. Báo hết số lần lặp nếu chưa đạt yêu cầu.]),
))

#code-part(nghiem, 106, nghiem.len(), (
  (106, 111, [Mở `diemDauNewton`. Khi đã có $f''$, thử $b$ theo điều kiện $f(b)f''(b)>0$.]),
  (112, 116, [Thử tiếp $a$ theo cùng tiêu chí nếu chưa chọn được $b$.]),
  (117, 120, [Nhận trung điểm tự động nếu $f$ bằng 0 tại đó. Các trường hợp còn lại yêu cầu dữ liệu khởi tạo bổ sung.]),
  (122, 126, [Tính độ dốc, loại tiếp tuyến ngang rồi thực hiện bước $x-f(x)/f'(x)$.]),
  (128, 132, [Lấy giá trị hàm tại đúng một điểm và xác nhận kết quả là số vô hướng thực hữu hạn.]),
))

#code-title([Nội suy – `NoiSuy.m`]) <ma-noi-suy>
#let noi-suy = source-lines("NoiSuy.m")

#code-part(noi-suy, 1, 32, (
  (1, 3, [Khai báo bốn đầu ra gồm giá trị nội suy, hệ số theo lũy thừa giảm dần, hàm đánh giá và tham số theo từng dạng nội suy.]),
  (4, 9, [Kiểm tra mã phương pháp, hai vectơ dữ liệu và mảng điểm truy vấn. Dữ liệu số phải thực và hữu hạn.]),
  (10, 12, [Đưa hai vectơ về dạng hàng và đếm số mốc.]),
  (13, 16, [Kiểm tra số cặp dữ liệu và loại hoành độ trùng trước khi chia.]),
  (17, 18, [Kiểm tra khoảng mốc lớn nhất trừ mốc nhỏ nhất còn biểu diễn được.]),
  (19, 26, [Gọi hàm Newton hoặc Lagrange. Nếu mã phương pháp sai, báo lỗi ngay.]),
  (27, 28, [Kiểm tra các hệ số đa thức đã khai triển thuộc miền hữu hạn.]),
  (29, 32, [Đánh giá tại `xq`, kiểm tra mọi kết quả hữu hạn và trả về.]),
))

#code-part(noi-suy, 34, 55, (
  (34, 36, [Khởi tạo số mốc và mảng $c$ bằng các sai phân chia bậc 0.]),
  (37, 41, [Tăng bậc sai phân chia. Ở mỗi bậc, quét ngược để giữ giá trị bậc trước cho phép tính tiếp theo.]),
  (42, 46, [Khai triển dạng lồng bằng phép nhân với $x-x_j$ qua `conv` rồi cộng hệ số $c_j$ vào số hạng tự do.]),
  (47, 48, [Tạo đối tượng tham chiếu hàm, giữ các mốc $x$ và hệ số $c$ cho lần đánh giá sau.]),
  (50, 55, [Đánh giá dạng Newton lồng từ hệ số bậc cao xuống thấp, giữ nguyên kích thước mảng truy vấn $z$.]),
))

#code-part(noi-suy, 57, noi-suy.len(), (
  (57, 61, [Khai báo Lagrange, cấp ma trận hệ số các đa thức cơ sở rồi đặt tích khởi đầu bằng 1 cho từng mốc.]),
  (62, 66, [Dùng `conv` để nhân từng nhân tử chuẩn hóa ứng với $j != i$. Lưu hệ số của $L_i$ ở hàng $i$.]),
  (67, 69, [Tổ hợp các hàng theo trọng số $y_i$ và trả hàm đánh giá Lagrange.]),
  (71, 75, [Khởi tạo tổng cho mảng cần tính và đặt tích cơ sở bằng 1 cho mỗi mốc.]),
  (76, 81, [Tính tích $L_i(z)$ trên mảng truy vấn, nhân với $y_i$ và cộng vào giá trị đa thức.]),
))

#code-title([Hồi quy – `HoiQuy.m`]) <ma-hoi-quy>
#let hoi-quy = source-lines("HoiQuy.m")

#code-part(hoi-quy, 1, 29, (
  (1, 3, [Khai báo ba đầu ra là hệ số mô hình, các giá trị khớp tại mốc đo và hàm dự đoán. Chú thích quy ước thứ tự hệ số.]),
  (4, 8, [Khai báo phương pháp và kiểm tra hai vectơ số thực hữu hạn.]),
  (9, 10, [Yêu cầu ít nhất hai cặp $(x_i,y_i)$ với độ dài hai vectơ bằng nhau.]),
  (11, 13, [Lưu kích thước ban đầu của $y$ và đưa hai vectơ về dạng cột.]),
  (14, 18, [Chọn hàm riêng cho hồi quy tuyến tính hoặc hồi quy lũy thừa.]),
  (19, 25, [Chọn hàm riêng cho hồi quy mũ tự nhiên hoặc logarit. Báo lỗi nếu tên không hợp lệ.]),
  (26, 29, [Dự đoán tại các hoành độ đo, khôi phục kích thước của $y$ và kiểm tra các hệ số và giá trị khớp hữu hạn.]),
))

#code-part(hoi-quy, 31, 59, (
  (31, 35, [Mở `tuyenTinh`. Tính trung bình của $x$ và $y$. Tạo độ lệch $x_i-macron(x)$ và tính tổng bình phương của độ lệch này.]),
  (36, 37, [Kiểm tra mẫu số dương và hữu hạn trước khi tính hệ số góc.]),
  (38, 42, [Tính hệ số góc và hệ số chặn, đóng gói theo thứ tự quy ước và tạo hàm đánh giá đường thẳng.]),
  (44, 46, [Mô hình $a x^b$ dùng logarit cơ số 10, vì vậy yêu cầu các mẫu $x,y$ đều dương.]),
  (47, 51, [Khớp $log_10 y$ theo $log_10 x$, hoàn nguyên hệ số $a$, kiểm tra tràn dưới rồi tạo hàm dự đoán.]),
  (53, 54, [Mô hình $a e^(b x)$ dùng logarit tự nhiên của $y$, vì vậy yêu cầu $y>0$.]),
  (55, 59, [Khớp $ln y$ theo $x$, lấy mũ tự nhiên của hệ số chặn, kiểm tra tràn dưới rồi trả hàm đánh giá mũ.]),
))

#code-part(hoi-quy, 61, hoi-quy.len(), (
  (61, 65, [Kiểm tra $x>0$, khớp $y$ theo $ln x$ rồi tạo hàm dự đoán logarit.]),
  (67, 71, [Kiểm tra miền của biến dự đoán ở mô hình lũy thừa và logarit, sau đó áp dụng hàm logarit theo cơ số đã chọn.]),
))

#code-title([Đạo hàm – `DaoHam.m`]) <ma-dao-ham>
#let dao-ham = source-lines("DaoHam.m")

#code-part(dao-ham, 1, 39, (
  (1, 3, [Trả đạo hàm bậc nhất và các cặp điểm đã dùng. Đối số `nguon` nhận hàm hoặc vectơ hoành độ.]),
  (4, 11, [Kiểm tra phương pháp, tung độ và điểm hỏi. Để $h$ và cấp sai số rỗng theo mặc định.]),
  (12, 16, [Mặc định cấp hai cho sai phân trung tâm và cấp một cho sai phân một phía. Chỉ chấp nhận hai cấp này.]),
  (17, 19, [Lấy tập chỉ số mốc và hàm sai phân tương ứng. Kiểm tra bước $h$ nếu có là số vô hướng dương.]),
  (20, 25, [Nếu nguồn là hàm, yêu cầu $h$, lập danh sách độ lệch và mốc. Kiểm tra mốc hữu hạn, tăng nghiêm ngặt.]),
  (26, 28, [So độ lệch đã biểu diễn với độ lệch danh định, theo dung sai có xét thang tọa độ và bước $h$.]),
  (29, 31, [Lấy mẫu tại các mốc và xác nhận các giá trị đều thực, hữu hạn.]),
  (32, 34, [Khi nguồn là bảng, chọn lưới sai phân cục bộ trong dữ liệu.]),
  (35, 39, [Kiểm tra mẫu số $2h$ nếu dùng cấp hai, tính đạo hàm rồi kiểm tra kết quả hữu hạn.]),
))

#code-part(dao-ham, 41, 66, (
  (41, 46, [Tại nhánh tiến cấp một, dùng điểm hỏi và mốc sau nó, áp dụng `haiDiem`.]),
  (47, 50, [Tại nhánh tiến cấp hai, dùng điểm hỏi và hai mốc sau nó, áp dụng `tienBaDiem`.]),
  (51, 54, [Tại nhánh lùi cấp một, dùng mốc trước điểm hỏi và chính điểm hỏi, áp dụng `haiDiem`.]),
  (55, 58, [Tại nhánh lùi cấp hai, dùng hai mốc trước điểm hỏi và chính điểm hỏi, áp dụng `luiBaDiem`.]),
  (59, 62, [Tại nhánh trung tâm, yêu cầu cấp hai, lấy hai mốc đối xứng và dùng `trungTam`.]),
  (63, 66, [Báo lỗi cho tên phương pháp sai rồi đóng nhánh chọn công thức.]),
))

#code-part(dao-ham, 68, dao-ham.len(), (
  (68, 71, [Khai báo bộ chọn mốc và kiểm tra hai vectơ dữ liệu thực, hữu hạn, cùng chiều dài.]),
  (72, 74, [Sắp xếp $x$, chuyển $y$ theo đúng hoán vị và kiểm tra không có mốc trùng.]),
  (75, 77, [Tìm mốc gần điểm hỏi nhất. Chỉ nhận khi sai khác nằm trong dung sai làm tròn.]),
  (78, 80, [Cộng độ lệch vào chỉ số mốc, rồi kiểm tra đủ các mốc ở phía cần dùng.]),
  (81, 83, [Lấy hoành độ, tung độ và bước giữa các mốc cục bộ. Khoảng dùng để xác định bước gồm cả điểm hỏi.]),
  (84, 86, [Dùng bước đầu tiên của dãy cục bộ khi người gọi để trống $h$.]),
  (87, 90, [So các bước thực tế với $h$ theo dung sai xét cả độ chính xác máy và độ lớn của bước.]),
  (92, 94, [Hàm `haiDiem` chia hiệu hai giá trị cho $h$ trong sai phân cấp một.]),
  (96, 98, [Hàm `tienBaDiem` tính tử số tiến ba điểm theo các hiệu so với giá trị tại điểm hỏi rồi chia cho $2h$.]),
  (100, 102, [Hàm `luiBaDiem` tính tử số lùi ba điểm theo các hiệu so với giá trị tại điểm hỏi rồi chia cho $2h$.]),
  (104, 106, [Hàm `trungTam` chia hiệu giá trị hai mốc đối xứng cho $2h$.]),
))

#code-title([Tích phân – `TichPhan.m`]) <ma-tich-phan>
#let tich-phan = source-lines("TichPhan.m")

#code-part(tich-phan, 1, 30, (
  (1, 3, [Trả tích phân có dấu kèm các mốc và mẫu. Chế độ hàm lấy mẫu trên lưới trước khi gọi.]),
  (4, 8, [Kiểm tra tên phương pháp và hai vectơ thực hữu hạn.]),
  (9, 11, [Đưa hai vectơ về dạng hàng và đếm $N$ đoạn con.]),
  (12, 13, [Kiểm tra có ít nhất một đoạn và đủ giá trị ứng với từng mốc.]),
  (14, 16, [Tính hiệu hoành độ kề nhau. Chỉ nhận các mốc tăng hoặc giảm nghiêm ngặt để giữ dấu tích phân.]),
  (17, 19, [Dùng tổng diện tích hình thang có dấu.]),
  (20, 22, [Kiểm tra lưới gồm các cụm hai đoạn đều và gọi Simpson 1/3.]),
  (23, 25, [Kiểm tra lưới gồm các cụm ba đoạn đều và gọi Simpson 3/8.]),
  (26, 30, [Từ chối phương pháp không hợp lệ và kiểm tra tính hữu hạn trước khi trả kết quả.]),
))

#code-part(tich-phan, 32, tich-phan.len(), (
  (32, 34, [Mỗi hạng là bước có dấu nhân trung bình hai giá trị ở đầu đoạn. Cộng tất cả các hạng.]),
  (36, 38, [Kiểm tra $N$ chia hết cho số đoạn của một cụm Simpson.]),
  (39, 43, [Tính bước danh định, xác định dung sai do làm tròn rồi kiểm tra độ đều của lưới.]),
  (45, 47, [Simpson 1/3 dùng trọng số 1 ở hai đầu, 4 ở chỉ số toán học lẻ và 2 ở chỉ số toán học chẵn phía trong.]),
  (49, 51, [Lấy giá trị ở các mốc phía trong và đánh dấu chỉ số toán học chia hết cho 3.]),
  (52, 53, [Simpson 3/8 dùng trọng số 3 ở mốc phía trong chưa đánh dấu và 2 ở mốc đã đánh dấu. Nhân tổng có trọng số với $3h/8$.]),
))
