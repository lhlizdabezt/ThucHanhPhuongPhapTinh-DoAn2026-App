#import "style.typ": bang, bang-co-chu-thich, codecomma, codelink
#import "code_layout.typ": code-fragment, dong

#let app-code = json("app_listing.json")

Số trong lề trái của mỗi khối MATLAB là số dòng trong mã dùng để nộp. Bảng liền sau diễn giải từng câu lệnh hoặc một nhóm lệnh liên tiếp thực hiện chung một thao tác. Dấu `end` khép khối `arguments`, `if`, `switch`, vòng lặp hoặc định nghĩa hàm đang mở. Dòng trống đánh dấu ranh giới giữa các phần.

Luồng từ giao diện đến phép tính đi qua #codelink(<ma-app>, "PhuongPhapTinh.mlapp") và #codelink(<ma-dieu-phoi>, "XuLyPhuongPhapTinh.m"). Năm tệp tính chính lần lượt là #codecomma("TimNghiem.m", dest: <ma-tim-nghiem>) #codecomma("NoiSuy.m", dest: <ma-noi-suy>) #codecomma("HoiQuy.m", dest: <ma-hoi-quy>) #codelink(<ma-dao-ham>, "DaoHam.m") và #codelink(<ma-tich-phan>, "TichPhan.m").

#heading(level: 2, numbering: none)[A.1. Mã sự kiện của App Designer] <ma-app>

Mỗi điều khiển tính toán mang một giá trị `UserData` cho biết chủ đề. Ba sự kiện sửa dữ liệu, tính và nạp mẫu chuyển giá trị này sang #codelink(<ma-dieu-phoi>, "XuLyPhuongPhapTinh.m"). Hai sự kiện ở cấp cửa sổ dùng đối số chủ đề rỗng vì cùng áp dụng cho toàn bộ ứng dụng.

#{
  let s = app-code.callbacks
  let first = app-code.editable.line
  code-fragment(app-code.editable.source, first, (
    dong(first, [Mở nhóm phương thức riêng của lớp ứng dụng.]),
    dong(
      s.InputChanged.line,
      [Nhận thông báo ô nhập hoặc danh sách chọn vừa đổi giá trị.],
    ),
    dong(
      s.InputChanged.line + 1,
      [Đọc chủ đề từ điều khiển gửi sự kiện, chuyển sang kiểu chuỗi và yêu cầu làm sạch kết quả cũ.],
    ),
    dong(s.CalculatePushed.line, [Nhận sự kiện chọn nút Tính.]),
    dong(
      s.CalculatePushed.line + 1,
      [Chuyển sự kiện `"tinh"` và mã chủ đề cho bộ điều phối.],
    ),
    dong(s.SamplePushed.line, [Nhận sự kiện chọn nút Nạp mẫu.]),
    dong(
      s.SamplePushed.line + 1,
      [Chuyển sự kiện `"mau"` và mã chủ đề để nạp dữ liệu rồi tính.],
    ),
    dong(s.WindowResized.line, [Nhận sự kiện đổi kích thước cửa sổ.]),
    dong(s.WindowResized.line + 1, [Gọi xử lý `"resize"` cho toàn bộ các thẻ.]),
    dong(
      s.startupFcn.line,
      [Khai báo hàm khởi động được App Designer gọi một lần.],
    ),
    dong(
      s.startupFcn.line + 1,
      [Yêu cầu phân bố giao diện và tính kết quả của các bộ mẫu mặc định.],
    ),
  ))
}

Phần khai báo thành phần, thiết lập bố cục và vòng đời do App Designer biểu diễn từ mô hình thiết kế. Bảng dưới đây chỉ vị trí các khối tương ứng trong mã của ứng dụng. Có thể kiểm tra thuộc tính và cách gán sự kiện bằng Chế độ thiết kế của App Designer.

#{
  let range-text(numbers) = box[#numbers.at(0)–#numbers.at(1)]
  let tabs = app-code.tabs
  bang-co-chu-thich(
    bang(
      ([Dòng], [Trách nhiệm của khối mã]),
      (
        (
          range-text(app-code.header),
          [Khai báo lớp kế thừa `matlab.apps.AppBase` và mở vùng thuộc tính.],
        ),
        (
          range-text(app-code.properties),
          [Khai báo các thuộc tính mang kiểu tương ứng với cửa sổ, thẻ, lưới, trường nhập, trục và bảng.],
        ),
        (
          range-text(app-code.create),
          [Tạo cửa sổ và lưới gốc. Đặt tiêu đề, tên học phần và nhóm thẻ.],
        ),
        (
          range-text(tabs.Nghiem),
          [Tạo các trường cho phương trình, khoảng phân ly, phương pháp và điều kiện dừng. Gắn đồ thị và bảng lặp.],
        ),
        (
          range-text(tabs.NoiSuy),
          [Tạo các trường mốc, giá trị, điểm hỏi và phương pháp nội suy. Gắn bảng kết quả và đồ thị.],
        ),
        (
          range-text(tabs.HoiQuy),
          [Tạo các trường dữ liệu hồi quy, lựa chọn mô hình và điểm dự đoán. Gắn bảng phần dư và đồ thị.],
        ),
        (
          range-text(tabs.DaoHam),
          [Tạo lựa chọn nguồn, công thức, cấp sai số và các trường lấy mẫu đạo hàm. Gắn bảng mốc và đồ thị.],
        ),
        (
          range-text(tabs.TichPhan),
          [Tạo lựa chọn nguồn, quy tắc cầu phương, cận, số đoạn và bảng mẫu. Gắn bảng nút và đồ thị.],
        ),
        (
          range-text(tabs.GioiThieu),
          [Tạo thẻ giới thiệu và nội dung hướng dẫn. Gắn sự kiện đổi kích thước và hiển thị cửa sổ.],
        ),
        (
          range-text(app-code.lifecycle),
          [Tạo thành phần, đăng ký cửa sổ với App Designer, chạy hàm khởi động và giải phóng cửa sổ khi hủy ứng dụng.],
        ),
      ),
      columns: (2.25cm, 1fr),
    ),
    [Các khối khai báo, thiết lập giao diện và vòng đời của ứng dụng],
  )
}

#heading(level: 2, numbering: none)[A.2. Điều phối và xử lý đầu vào]
#include "app_code.typ"
#include "input_code.typ"

#heading(level: 2, numbering: none)[A.3. Các hàm phương pháp tính]
#include "core_code.typ"
