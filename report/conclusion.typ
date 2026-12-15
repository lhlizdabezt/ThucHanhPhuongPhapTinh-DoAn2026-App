#import "style.typ": *

= KẾT LUẬN <ket-luan>

== Kết quả và phạm vi sử dụng

Ứng dụng đã triển khai ba phương pháp tìm nghiệm, hai phương pháp nội suy, bốn mô hình hồi quy, năm công thức sai phân và ba quy tắc tích phân. Các bảng ở @thuc-nghiem cho biết giá trị đối chiếu và sai lệch trên những bộ dữ liệu có thể tính lại. Đồ thị, bảng lặp và bảng phần dư hỗ trợ kiểm tra kết quả tại từng bước.

== Giới hạn và hướng phát triển

Phép tìm nghiệm dựa trên khoảng phân ly và các giá trị hàm được lấy mẫu. Với đầu vào tự chọn, cần kiểm tra tính liên tục trên đoạn, tính phù hợp của hàm lặp và điều kiện khởi tạo Newton. Nếu đồ thị có nhiều giao điểm với trục hoành, nên tách thành các khoảng nhỏ rồi kiểm tra riêng từng khoảng. Dãy lặp có thể ra ngoài khoảng khi chọn điểm đầu không phù hợp. Có thể điều chỉnh lại khoảng, hàm lặp hoặc điểm đầu trước khi tăng số lần lặp.

Nội suy sử dụng tối đa 16 mốc để hạn chế sai lệch khi khai triển hệ số. Giá trị ngoại suy phụ thuộc mạnh vào cách chọn mốc. Khi cần dự đoán xa khoảng quan sát, có thể bổ sung dữ liệu và kiểm tra lại sai lệch tại những điểm có giá trị đối chiếu. Với các mô hình hồi quy cần logarit, kiểm tra miền trước khi biến đổi và đọc phần dư trên thang đo $y$ ban đầu.

Đạo hàm từ bảng sử dụng các mốc liền kề cách đều. Ở biên, có thể chọn công thức tiến hoặc lùi nếu đủ mốc. Hai quy tắc Simpson cần lưới đều và đúng số đoạn theo công thức. Khi khoảng đo không đều thì cộng theo hình thang trên từng đoạn. Với hàm số, có thể tăng số đoạn phù hợp và so sánh hai lần tính trên cùng cận. Kiểm chứng ứng dụng được thực hiện trên đúng môi trường MATLAB đã ghi ở Chương 4.

== Quản lý mã và phần việc cá nhân

#{
  let evidence = json("git-proof.json")
  [
    Mã ứng dụng được quản lý bằng Git trong #link(evidence.repo)[kho GitHub công khai của đồ án] theo giấy phép MIT. Bản mã đối chiếu là #link(evidence.commit-url)[bản ghi #raw(evidence.commit)] thuộc #link(evidence.release)[bản phát hành #raw(evidence.tag)]. Gói `CK_LuongHaiLong.zip` chứa phiên bản đã kiểm thử của ứng dụng và các hàm MATLAB đi kèm.
  ]
}

Phần việc của Lương Hải Long gồm phân tích yêu cầu, hiện thực các phương pháp, tích hợp giao diện, thiết lập ca thử, ghi nhận kết quả và biên soạn báo cáo.
