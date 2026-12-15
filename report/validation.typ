#import "style.typ": *

= THỰC NGHIỆM VÀ KIỂM CHỨNG <thuc-nghiem>

== Thiết kế kiểm thử

Thực nghiệm dùng MATLAB R2025b Update 7 trên Windows 64 bit. Kiểm thử ở mức hàm đối chiếu kết quả với phép tính tay và các giá trị chuẩn. Kiểm thử ở mức giao diện mở ứng dụng App Designer, chọn thẻ, đổi phương pháp, sửa ô nhập và bấm nút bằng đối tượng `matlab.uitest.TestCase`. Kịch bản đọc lại bảng số, thông báo và các đối tượng đồ thị sau khi giao diện cập nhật. #link("https://www.mathworks.com/help/matlab/test-apps.html")[Tài liệu MathWorks về kiểm thử ứng dụng].

Kịch bản giao diện kiểm tra 25 tổ hợp hợp lệ và 8 ca dữ liệu lỗi, cùng các thao tác khởi động, nạp lại mẫu và thay đổi kích thước cửa sổ. Bộ kiểm thử hàm có 56 phép đối chiếu số và 34 phép kiểm tra đầu vào bị từ chối. Code Analyzer không ghi nhận chẩn đoán trong tám tệp mã MATLAB. Dung sai của phép đối chiếu kết quả trên giao diện nằm trong khoảng $10^(-11)$ đến $10^(-9)$ tùy đại lượng. Với các ca tìm nghiệm, kịch bản kiểm tra thêm số vòng lặp và điều kiện dừng.

== Nghiệm, nội suy và hồi quy

Ở thẻ *Tìm nghiệm*, ba thuật toán dùng cùng phương trình $x^3+x-3=0$, khoảng $[1,2]$ và $epsilon=10^(-8)$. Giá trị đối chiếu là $1.213411662762230$. Chỉ số dừng trong @bang-nghiem-thu là độ dài khoảng còn lại đối với chia đôi và độ chênh giữa hai lần cập nhật đối với lặp đơn và Newton. Trên dữ liệu này, cả ba chỉ số đều nhỏ hơn $epsilon$.

#bang-co-chu-thich(
  bang(
    ([Phương pháp], [Nghiệm xấp xỉ], [Số bước], [$abs(f(x))$], [Chỉ số dừng]),
    (
      (
        [Chia đôi],
        [1.213411666453],
        [27],
        [$2.00 times 10^(-8)$],
        [$7.45 times 10^(-9)$],
      ),
      (
        [Lặp đơn],
        [1.213411661530],
        [13],
        [$6.68 times 10^(-9)$],
        [$6.68 times 10^(-9)$],
      ),
      (
        [Newton],
        [1.213411662762],
        [6],
        [$4.44 times 10^(-16)$],
        [$1.08 times 10^(-13)$],
      ),
    ),
    columns: (1.2fr, 1.45fr, 0.75fr, 1fr, 1.16fr),
  ),
  [Đối chiếu nghiệm, số vòng lặp và đại lượng dừng cho ba phương pháp],
) <bang-nghiem-thu>

Với dữ liệu nội suy tại @giai-noi-suy, hai cách biểu diễn đều cho $P(0.5)=1.875$ và tái tạo bốn tung độ tại đúng mốc. Sai lệch lớn nhất tại các mốc nhỏ hơn $10^(-12)$ trong bài kiểm tra giao diện. Khi dời điểm hỏi tới $2.5$, ứng dụng hiện thông báo ngoại suy và hàm tính trả giá trị $15.375$.

Bốn mô hình hồi quy dùng chung dữ liệu ở @giai-hoi-quy. Kịch bản đối chiếu hệ số của từng mô hình và giá trị tại $x_q=2.5$ với kết quả tính riêng. Trên giao diện, mỗi mô hình hiển thị điểm quan sát, đường khớp và điểm dự đoán. Với mỗi hàng trong bảng, phần dư bằng tung độ quan sát trừ giá trị khớp.

#bang-co-chu-thich(
  bang(
    ([Mô hình], [Hệ số thứ nhất], [Hệ số thứ hai], [$hat(y)(2.5)$]),
    (
      ([Tuyến tính], [−0.500000000], [2.000000000], [4.500000000]),
      ([Lũy thừa], [1.812860978], [0.975758781], [4.432594043]),
      ([Mũ cơ số $e$], [1.224744871], [0.466970871], [3.935979343]),
      ([Logarit], [1.303783093], [4.022860628], [4.989893002]),
    ),
    columns: (1.05fr, 1.2fr, 1.2fr, 1.15fr),
  ),
  [Hệ số và giá trị dự đoán của bốn mô hình trên cùng bộ dữ liệu],
) <bang-hoi-quy-thu>

== Sai phân và tích phân

Cho $f(x)=x^3+x$, tính đạo hàm tại $x_0=1$. Đạo hàm đúng bằng 4. Hai bộ mẫu đánh giá cùng năm công thức ở hai bước lưới. Trên dữ liệu này, khi giảm $h$ từ 1 xuống 0.1, cả năm xấp xỉ tiến gần 4 hơn.

#bang-co-chu-thich(
  bang(
    ([Sai phân], [Bậc sai số], [Hàm số, $h=0.1$], [Bảng, $h=1$]),
    (
      ([Tiến], [$O(h)$], [4.31], [8]),
      ([Tiến], [$O(h^2)$], [3.98], [2]),
      ([Lùi], [$O(h)$], [3.71], [2]),
      ([Lùi], [$O(h^2)$], [3.98], [2]),
      ([Trung tâm], [$O(h^2)$], [4.01], [5]),
    ),
    columns: (1.15fr, 1.1fr, 1.25fr, 1.05fr),
  ),
  [Đạo hàm tại $x_0=1$ trên hai loại đầu vào của ứng dụng],
)

Để kiểm tra bậc sai số theo giáo trình, dùng $f(x)=sin x$ tại $x_0=0.5$ với hai bước $h=0.01$ và $h/2$. Giá trị đúng là $cos(0.5)$. Đặt $E_h$ là độ lệch tuyệt đối ở bước $h$. Tỷ số $E_h/E_(h/2)$ xấp xỉ 2 với công thức bậc một và xấp xỉ 4 với công thức bậc hai trong phép thử này.

#bang-co-chu-thich(
  bang(
    ([Phương pháp], [Bậc một], [Bậc hai]),
    (
      ([Tiến], [2.0061], [3.9917]),
      ([Lùi], [1.9939], [4.0081]),
      ([Trung tâm], [—], [4.0000]),
    ),
    columns: (1.48fr, 1fr, 1fr),
  ),
  [Tỷ số sai số khi giảm một nửa bước sai phân trên hàm sin],
)

Với tích phân của $e^x$ trên $[0,1]$ và $N=12$, cả ba phương pháp khớp các giá trị tính ở @giai-tich-phan trong dung sai $10^(-10)$ trên giao diện. Với bảng bảy nút của $1+x^2+x^3$ trên $[0,3]$, hình thang cho $32.9375$ và mỗi quy tắc Simpson cho $32.25$. Đảo thứ tự tất cả các cặp $(x_i,y_i)$ làm đổi dấu kết quả của cả ba công thức. Với bảng mốc không đều ở @giai-tich-phan, hình thang cho $37.3125$, còn Simpson 3/8 từ chối lưới.

Hai kết quả trên nguồn bảng được minh họa ở @hinh-dao-ham-tu-bang và @hinh-tich-phan-tu-bang.

#hinh(
  image(
    "figures/app_daoham_bang.png",
    width: 100%,
    alt: "Sai phân trung tâm tại hoành độ một từ bảng năm cặp dữ liệu, kết quả năm.",
  ),
  [Sai phân trung tâm từ bảng $x,y$ tại $x_0=1$ với kết quả $5$],
) <hinh-dao-ham-tu-bang>

#hinh(
  image(
    "figures/app_tichphan_bang.png",
    width: 100%,
    alt: "Simpson ba phần tám tích phân bảng bảy nút trên đoạn từ không đến ba, kết quả 32,25.",
  ),
  [Tích phân Simpson 3/8 từ bảng bảy mốc của đa thức $1+x^2+x^3$],
) <hinh-tich-phan-tu-bang>

#pagebreak(weak: true)
== Dữ liệu không hợp lệ và phục hồi

Sau khi thay đổi đầu vào, giao diện phải xóa kết quả cũ để người đọc không nhầm với lần tính mới. Với dữ liệu lỗi, kiểm tra ba điều kiện đồng thời. Bảng kết quả trống, đồ thị không giữ đường đánh dấu của lần trước, và ô kết quả nêu lý do. Sau khi chọn *Nạp mẫu*, kết quả phải xuất hiện lại bằng dữ liệu đã biết.

#bang-co-chu-thich(
  bang(
    ([Điều kiện thử trên giao diện], [Kết quả quan sát]),
    (
      (
        [Thay $f(x)$ bằng $x^2+1$ trên $[1,2]$.],
        [Từ chối vì giá trị ở hai đầu khoảng cùng dấu.],
      ),
      (
        [Đặt đạo hàm Newton bằng 0.],
        [Dừng tại bước tiếp tuyến có mẫu số bằng 0.],
      ),
      ([Lặp lại một mốc nội suy.], [Thông báo các mốc phải phân biệt.]),
      (
        [Nhập một tung độ bằng 0 cho mô hình lũy thừa.],
        [Thông báo dữ liệu lấy logarit phải dương.],
      ),
      (
        [Chọn sai phân trung tâm tại mốc biên hoặc điểm ngoài các mốc.],
        [Từ chối do thiếu mốc kề hoặc điểm tính không có trong bảng.],
      ),
      (
        [Chọn $N=5$ cho Simpson 1/3 hoặc $N=4$ cho Simpson 3/8.],
        [Thông báo số đoạn cần chia hết lần lượt cho 2 hoặc 3.],
      ),
    ),
    columns: (1.23fr, 1fr),
  ),
  [Tám ca lỗi xác minh quy tắc kiểm tra đầu vào và trạng thái kết quả],
)

#hinh(
  image(
    "figures/app_loi_simpson.png",
    width: 100%,
    alt: "Thông báo lỗi khi số đoạn là năm cho phương pháp Simpson một phần ba, bảng không còn kết quả cũ.",
  ),
  [Simpson 1/3 từ chối $N=5$ và giữ bảng kết quả trống],
) <hinh-app-loi>

Ở mức hàm, các ca bổ sung gồm sai cú pháp, giá trị phức, mốc không hữu hạn, sai phân trên lưới cục bộ không đều và lặp ra ngoài khoảng phân ly. Khi hai xấp xỉ liên tiếp trùng nhau, hàm kiểm tra phần dư để phát hiện dừng giả.

#pagebreak(weak: true)
== Hiệu năng và kiểm tra trình bày

Lượt kiểm thử ghi nhận thời gian mở ứng dụng là $5.983$ s. Mỗi ca hợp lệ được đo một lần, từ thao tác bấm nút tính đến khi MATLAB xử lý sự kiện và cập nhật giao diện. Việc kết xuất lần đầu có thể ảnh hưởng đến thời gian đo.

#bang-co-chu-thich(
  bang(
    ([Thẻ], [Số ca], [Nhỏ nhất (s)], [Trung vị (s)], [Lớn nhất (s)]),
    (
      ([Tìm nghiệm], [3], [0.760], [0.843], [2.623]),
      ([Nội suy], [2], [0.526], [0.651], [0.777]),
      ([Hồi quy], [4], [0.556], [0.725], [0.877]),
      ([Đạo hàm], [10], [0.712], [0.864], [0.985]),
      ([Tích phân], [6], [0.385], [0.776], [0.904]),
    ),
    columns: (1.2fr, 0.65fr, 1.05fr, 1.05fr, 1.05fr),
  ),
  [Thời gian phản hồi quan sát trong lượt kiểm thử giao diện MATLAB],
)

Đo riêng mười ca gọi hàm bằng `timeit` thu được khoảng $0.0390$–$0.7067$ ms mỗi lần gọi. Ca nội suy Lagrange với 16 mốc mất nhiều thời gian nhất trong phép đo. Các ca xử lý bảng dùng tối đa 2001 mốc. Phép đo này chỉ tính thời gian chạy hàm MATLAB.

Các chiều rộng đã kiểm tra là 1120, 900, 690, 550 và 540 điểm ảnh MATLAB. Khi thu hẹp hơn, cửa sổ giữ ở 540 điểm ảnh.
