#import "style.typ": *

#let anh-giao-dien(file, caption, alt, width: 100%) = hinh(
  align(center, image("figures/" + file + ".png", width: width, alt: alt)),
  caption,
)

= THIẾT KẾ VÀ VẬN HÀNH ỨNG DỤNG <van-hanh>

== Tổ chức chương trình

Ứng dụng có sáu thẻ trong một cửa sổ. Năm thẻ tính toán đặt dữ liệu nhập bên trái, đồ thị và kết quả bên phải ở kích thước mặc định. Thẻ *Giới thiệu* nêu đề tài, phần việc cá nhân và giảng viên hướng dẫn. Tệp #codelink(<ma-app>, "PhuongPhapTinh.mlapp") khai báo thành phần giao diện và sự kiện. Hàm #codelink(<ma-dieu-phoi>, "XuLyPhuongPhapTinh.m") nhận tên chủ đề và sự kiện để điều phối đến hàm tính tương ứng.

#let node(body) = block(
  width: 100%,
  inset: (x: 4pt, y: 7pt),
  fill: luma(96%),
  stroke: rule,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.3em)
  #align(center)[#text(10.5pt, weight: "bold")[#body]]
]
#hinh(
  block(width: 100%, inset: 8pt, stroke: rule)[
    #grid(
      columns: (0.94fr, auto, 1fr, auto, 0.95fr, auto, 1.08fr),
      column-gutter: 5pt,
      align: center + horizon,
      node([Chọn thẻ và phương pháp]),
      [→],
      node([Kiểm tra dữ liệu nhập]),
      [→],
      node([Gọi hàm tính theo chủ đề]),
      [→],
      node([Cập nhật bảng, đồ thị và kết quả]),
    )
    #v(4pt)
    #align(center)[#text(
      10.5pt,
    )[Khi dữ liệu không hợp lệ, hiển thị lý do và xóa kết quả cũ.]]
  ],
  [Luồng xử lý một yêu cầu tính toán],
) <hinh-luong>

Khi sửa dữ liệu hoặc đổi lựa chọn, ứng dụng khóa các trường không dùng cho phương pháp hiện hành và xóa kết quả của phép tính trước. Nút *Tính* khởi tạo một lượt mới theo @hinh-luong. Nút *Nạp mẫu* trả thẻ về dữ liệu minh họa và tính lại. Các hàm số học tách khỏi cửa sổ nên có thể kiểm tra bằng lời gọi MATLAB. #link(<phu-luc-ma>)[Phụ lục A] giải thích từng hàm theo số dòng.

== Khởi động và nhập dữ liệu

Giải nén gói mã MATLAB và chọn vị trí vừa giải nén làm thư mục hiện hành. Mở #codelink(<ma-app>, "PhuongPhapTinh.mlapp") trong App Designer rồi chọn *Run*, hoặc gọi `PhuongPhapTinh` từ Command Window. Ứng dụng mở sẵn ví dụ ở năm thẻ tính toán. Các hình được ghi trên MATLAB R2025b Update 7. Môi trường này chỉ cần sản phẩm MATLAB cơ sở để chạy ứng dụng.

Dùng dấu chấm cho phần thập phân. Viết phép nhân bằng `*`, lũy thừa bằng `^` và dùng ngoặc để xác định thứ tự phép tính. Chẳng hạn, `2*x+exp(x)` biểu diễn $2x+e^x$. Có thể phân cách các số trong một dãy bằng khoảng trắng hoặc dấu phẩy, ví dụ `[0 0.5 1]`. Hai phần tử cùng vị trí trong dãy $x$ và $y$ tạo thành một cặp dữ liệu. Khi có lỗi, đọc nguyên nhân trong vùng kết quả rồi sửa trường tương ứng trước khi tính lại.

Biểu thức dùng biến `x`. Với số mũ có dấu trong một chuỗi lũy thừa, đặt dấu trong ngoặc, chẳng hạn `x^(-2)`. Cú pháp đọc biểu thức được giải thích tại #codelink(<ma-bieu-thuc>, "BieuThucMotBien.m").

#pagebreak(weak: true)
== Các bước tính theo chủ đề

Chọn thẻ và phương pháp trước khi nhập dữ liệu. Sau khi nhập đủ các trường theo bảng dưới đây, bấm *Tính* và kiểm tra kết quả. Dùng *Nạp mẫu* để tái hiện các ca ở @co-so và @thuc-nghiem.

#bang-co-chu-thich(
  bang(
    ([Thẻ], [Dữ liệu và lựa chọn], [Đọc kết quả]),
    (
      (
        [Tìm nghiệm],
        [Nhập $f(x)$, khoảng phân ly, sai số và số lần lặp tối đa. Lặp đơn cần $g(x)$. Newton cần $f'(x)$ và điểm đầu hoặc $f''(x)$.],
        [Đọc nghiệm, phần dư, chỉ số dừng và bảng từng lần lặp ở @hinh-app-nghiem.],
      ),
      (
        [Nội suy],
        [Nhập hai dãy mốc $x,y$, chọn Newton hoặc Lagrange rồi nhập hoành độ cần tính.],
        [Đọc đa thức và giá trị tại điểm hỏi. Đối chiếu cột giá trị nội suy với dữ liệu gốc tại từng mốc ở @hinh-app-noi-suy.],
      ),
      (
        [Hồi quy],
        [Chọn mô hình, nhập các cặp quan sát và hoành độ cần dự đoán. Với mô hình có logarit, kiểm tra miền của biến được biến đổi.],
        [Đọc hệ số qua phương trình, so sánh đường hồi quy với điểm đo và kiểm tra cột phần dư ở @hinh-app-hoi-quy.],
      ),
      (
        [Đạo hàm],
        [Ở chế độ hàm số, nhập biểu thức, hoành độ và bước $h$. Ở chế độ bảng, chọn hoành độ có trong bảng và cung cấp đủ mốc lân cận. Chọn hướng và cấp sai số.],
        [Đọc đạo hàm gần đúng, bước và các nút sai phân. @hinh-app-dao-ham minh họa hai nút của công thức trung tâm.],
      ),
      (
        [Tích phân],
        [Nhập hàm, cận và số đoạn $N$, hoặc nhập hai dãy để suy ra $N$. Simpson 1/3 cần $N$ chẵn, Simpson 3/8 cần $N$ chia hết cho ba.],
        [Đọc tích phân, hai đầu miền và bảng nút. @hinh-app-tich-phan minh họa đồ thị của hàm tại các nút.],
      ),
    ),
    columns: (2.05cm, 1.12fr, 1fr),
  ),
  [Dữ liệu nhập và kết quả theo từng thẻ tính toán],
) <bang-thao-tac>

Khi đổi phương pháp hoặc nguồn dữ liệu, chỉ nhập các trường được mở. Ví dụ, công thức trung tâm tự đặt cấp hai, còn tích phân từ bảng dùng các hoành độ đã nhập thay cho cận và số đoạn nhập riêng.

#pagebreak(weak: true)
== Thẻ Tìm nghiệm và Nội suy <dung-nghiem>

#anh-giao-dien(
  "app_nghiem",
  [Thẻ Tìm nghiệm với phương pháp chia đôi và bảng các lần lặp],
  "Đồ thị của x lập phương cộng x trừ ba, nghiệm gần đúng trên đoạn từ một đến hai và bảng lặp.",
) <hinh-app-nghiem>

#anh-giao-dien(
  "app_noisuy",
  [Thẻ Nội suy cho bốn mốc, phương pháp Lagrange và giá trị tại $x=0.5$],
  "Đường nội suy Lagrange đi qua bốn mốc dữ liệu và đánh dấu điểm cần tính.",
) <hinh-app-noi-suy>

#pagebreak(weak: true)
== Thẻ Hồi quy và Đạo hàm <dung-hoi-quy>

#anh-giao-dien(
  "app_hoiquy",
  [Thẻ Hồi quy với mô hình mũ cơ số $e$ và bốn điểm quan sát],
  "Đường hồi quy mũ, bốn điểm dữ liệu và dấu hình thoi tại điểm dự đoán.",
) <hinh-app-hoi-quy>

#anh-giao-dien(
  "app_daoham",
  [Thẻ Đạo hàm tính sai phân trung tâm từ hàm $f(x)=x^3+x$ tại $x=1$],
  "Đồ thị hàm x lập phương cộng x, hai nút sai phân được đánh dấu, kết quả 4.01.",
) <hinh-app-dao-ham>

#pagebreak(weak: true)
== Thẻ Tích phân và Giới thiệu <dung-tich-phan>

#anh-giao-dien(
  "app_tichphan",
  [Thẻ Tích phân dùng Simpson 3/8 cho $e^x$ trên $[0,1]$ với $N=12$],
  "Miền tích phân của hàm mũ trên đoạn từ không đến một, các nút cách đều và kết quả Simpson ba phần tám.",
) <hinh-app-tich-phan>

#anh-giao-dien(
  "app_gioithieu",
  [Thẻ Giới thiệu và thông tin thực hiện đồ án cá nhân],
  "Trang giới thiệu với thông tin sinh viên Lương Hải Long và hai giảng viên hướng dẫn.",
) <hinh-app-gioi-thieu>

#pagebreak(weak: true)
== Bố cục khi thu hẹp cửa sổ <dung-thu-hep>

Khi cửa sổ rộng dưới 840 điểm ảnh, thẻ chuyển sang một cột. Vùng nhập và vùng kết quả nằm trên cùng một luồng cuộn. Kích thước tối thiểu được đặt là $540 times 560$ điểm ảnh. Hai trạng thái ở chiều rộng 690 điểm ảnh được minh họa ở @hinh-app-hep và @hinh-app-hep-ket-qua. #link("https://www.mathworks.com/help/matlab/creating_guis/manage-programmatic-app-resize-behavior.html")[Tài liệu MathWorks về thay đổi kích thước ứng dụng].

#anh-giao-dien(
  "app_cua_so_hep",
  [Vùng nhập của thẻ Tìm nghiệm ở chiều rộng 690 điểm ảnh],
  "Cửa sổ hẹp hiển thị phần nhập liệu một cột và thanh cuộn dọc.",
  width: 66%,
) <hinh-app-hep>

#anh-giao-dien(
  "app_cua_so_hep_ket_qua",
  [Đồ thị, nghiệm và bảng lặp hiển thị sau khi cuộn xuống],
  "Cùng cửa sổ hẹp sau khi cuộn đến đồ thị phương trình và bảng lặp.",
  width: 66%,
) <hinh-app-hep-ket-qua>
