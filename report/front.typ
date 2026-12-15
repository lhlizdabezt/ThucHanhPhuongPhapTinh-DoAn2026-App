#import "style.typ": bang, blue, ink, tom-tat-heading

#let ho-ten = "Lương Hải Long"
#let lop = [24DTV\_DKD3]
#let de-tai = [ỨNG DỤNG CÁC PHƯƠNG PHÁP TÍNH TRÊN MATLAB APP DESIGNER]
#let ten-hoc-phan = [Thực hành Phương pháp tính]

#let dinh-danh() = align(center)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.35em)
  *ĐẠI HỌC QUỐC GIA THÀNH PHỐ HỒ CHÍ MINH* \
  *TRƯỜNG ĐẠI HỌC KHOA HỌC TỰ NHIÊN* \
  *KHOA ĐIỆN TỬ – VIỄN THÔNG* \
  Bộ môn Điện tử
]

#let cover(inner: false) = {
  set par(first-line-indent: 0pt, justify: false)
  let heading-stack = [
    #dinh-danh()
    #v(3pt)
    #align(center)[#line(length: 5cm, stroke: 0.6pt + ink)]
    #v(if inner { 1.65cm } else { 2.72cm })
    #align(center)[
      #text(14pt, weight: "bold")[BÁO CÁO ĐỒ ÁN CUỐI KỲ]
      #v(8pt)
      #text(13pt)[Học phần #ten-hoc-phan, Bài 10]
      #v(1.0cm)
      #block(width: 13.5cm)[
        #set par(leading: 0.34em)
        #text(18pt, weight: "bold")[ỨNG DỤNG CÁC PHƯƠNG PHÁP TÍNH \
          TRÊN MATLAB APP DESIGNER]
      ]
      #v(7pt)
      #line(length: 8.5cm, stroke: 0.6pt + ink)
    ]
  ]
  let student-panel = [
    #set par(leading: 0.34em)
    #grid(
      columns: (4.55cm, 1fr),
      row-gutter: 5pt,
      [*Sinh viên thực hiện*], [#ho-ten],
      [*Lớp học phần*], lop,
      [*Giảng viên hướng dẫn*], [Thạc sĩ Lê Việt Dũng],
      [], [Thạc sĩ Huỳnh Quốc Thịnh],
    )
  ]
  let content = [
    #heading-stack
    #v(if inner { 1.25cm } else { 1.7cm })
    #align(center)[#block(width: 11cm)[#student-panel]]
    #v(1fr)
    #align(center)[*Thành phố Hồ Chí Minh, tháng 12 năm 2026*]
  ]
  if inner {
    block(
      width: 100%,
      height: 100%,
      inset: (top: 0.6cm, bottom: 0.9cm),
      content,
    )
  } else {
    block(
      width: 100%,
      height: 100%,
      stroke: 1.35pt + ink,
      inset: 0.15cm,
      block(
        width: 100%,
        height: 100%,
        stroke: 0.55pt + ink,
        inset: (x: 0.38cm, top: 0.63cm, bottom: 0.68cm),
        content,
      ),
    )
  }
}

#let front-text() = [
  #tom-tat-heading([LỜI CẢM ƠN])

  Em trân trọng cảm ơn thầy Lê Việt Dũng và thầy Huỳnh Quốc Thịnh đã hướng dẫn học phần Thực hành Phương pháp tính. Các bài thực hành về tìm nghiệm, nội suy, hồi quy, đạo hàm và tích phân là cơ sở để em xây dựng từng mô-đun và đối chiếu kết quả của ứng dụng.

  Em cảm ơn Bộ môn Điện tử và Khoa Điện tử – Viễn thông, Trường Đại học Khoa học Tự nhiên, ĐHQG-HCM đã cung cấp tài liệu và môi trường thực hành để triển khai đồ án.

  #pagebreak()
  #tom-tat-heading([LỜI CAM KẾT])

  Tôi cam kết trình bày trung thực dữ liệu, điều kiện áp dụng và kết quả kiểm thử của đồ án. Các bảng trong báo cáo phân biệt giá trị tính bằng ứng dụng với giá trị dùng để đối chiếu. Tên bài giảng và tài liệu kỹ thuật được ghi tại những phần sử dụng tương ứng. Tôi chịu trách nhiệm về nội dung báo cáo nộp cho học phần.

  #v(0.6cm)
  #align(right)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
    *Sinh viên thực hiện* \
    #ho-ten
  ]

  #pagebreak()
  #tom-tat-heading([TÓM TẮT])

  Đồ án xây dựng ứng dụng MATLAB App Designer để thực hành năm nhóm bài toán phương pháp tính. Ứng dụng tổ chức sáu thẻ, gồm tìm nghiệm, nội suy, hồi quy, đạo hàm, tích phân và giới thiệu. Người dùng nhập biểu thức hoặc bộ dữ liệu, chọn phương pháp, đọc kết quả và quan sát đồ thị trên cùng một cửa sổ. Các thuật toán được tổ chức thành các hàm riêng để có thể gọi và kiểm thử độc lập với giao diện.

  Trên MATLAB R2025b, kịch bản giao diện xác nhận 25 tổ hợp hợp lệ và tám ca dữ liệu lỗi. Với bộ thử nội suy bốn mốc, hai phương pháp Newton và Lagrange cùng trả về $1.875$ tại $x=0.5$. Khi tích phân $e^x$ trên $[0,1]$ với 12 đoạn, sai lệch tuyệt đối là $9.94 times 10^(-4)$ cho hình thang và $4.60 times 10^(-7)$ cho Simpson 1/3.

  Báo cáo trình bày từng bước thiết lập công thức, thay số và đối chiếu kết quả, kèm ảnh thao tác trên các thẻ. Phụ lục giải thích mã MATLAB theo số dòng để người đọc lần theo thuật toán và luồng xử lý dữ liệu.

  #v(2pt)
  *Từ khóa* — phương pháp tính, MATLAB App Designer, tìm nghiệm, nội suy, hồi quy, sai phân hữu hạn, tích phân số.
]

#let abbreviations() = [
  #tom-tat-heading([DANH SÁCH CHỮ VIẾT TẮT])
  #bang(
    ([Ký hiệu], [Ý nghĩa]),
    (
      ([ĐHQG-HCM], [Đại học Quốc gia Thành phố Hồ Chí Minh]),
      ([FETEL], [Khoa Điện tử – Viễn thông]),
      ([MATLAB], [Môi trường tính toán số Matrix Laboratory]),
      ([MSSV], [Mã số sinh viên]),
      ([PDF], [Định dạng tài liệu di động]),
      ([ZIP], [Định dạng lưu trữ nén]),
    ),
    columns: (3.1cm, 1fr),
  )
]
