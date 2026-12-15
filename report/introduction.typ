#import "style.typ": *

= GIỚI THIỆU ĐỀ TÀI <gioi-thieu>

== Bối cảnh và mục tiêu

Tìm nghiệm giúp xác định điểm làm việc của diode. Nội suy và hồi quy giúp ước lượng giá trị từ số liệu đo. Đạo hàm và tích phân số cho phép xấp xỉ tốc độ biến thiên và đại lượng tích lũy. Đồ án đưa năm bài toán này vào MATLAB App Designer để người học đổi phương pháp, xem đồ thị và đối chiếu kết quả với phép tính tay.

== Phạm vi và căn cứ triển khai

Đề “Bài tập Phương pháp tính và MATLAB” quy định sáu thẻ và yêu cầu tổ chức các phương pháp thành hàm. “Giáo trình thực hành Phương pháp tính 2026” là căn cứ triển khai tìm nghiệm ở Bài 3, nội suy ở Bài 5, hồi quy ở Bài 6, đạo hàm và tích phân ở Bài 7. Các bộ dữ liệu trong báo cáo được thiết lập để kiểm chứng những chức năng của đồ án.

#bang-co-chu-thich(
  bang(
    ([Thành phần], [Nội dung]),
    (
      (
        [Tìm nghiệm],
        [Chia đôi, lặp đơn và tiếp tuyến Newton. Hiển thị nghiệm gần đúng, số lần lặp và đồ thị.],
      ),
      (
        [Nội suy],
        [Newton và Lagrange. Hiển thị đa thức, giá trị tại điểm yêu cầu, các mốc và đường nội suy.],
      ),
      (
        [Hồi quy],
        [Tuyến tính, lũy thừa, mũ tự nhiên và logarit. Hiển thị mô hình, dự đoán, điểm đo và đường hồi quy.],
      ),
      (
        [Đạo hàm],
        [Sai phân tiến, lùi và trung tâm với bậc sai số phù hợp. Đầu vào là hàm số hoặc bảng giá trị.],
      ),
      (
        [Tích phân],
        [Hình thang, Simpson 1/3 và Simpson 3/8. Đầu vào là hàm số hoặc bảng giá trị.],
      ),
      (
        [Giới thiệu],
        [Thông tin sinh viên và nội dung thực hiện đồ án cá nhân.],
      ),
    ),
    columns: (3.05cm, 1fr),
  ),
  [Phạm vi chức năng của sáu thẻ trong ứng dụng],
) <bang-pham-vi>

== Thông tin thực hiện

#bang-co-chu-thich(
  bang(
    ([TT], [Họ và tên], [Lớp], [Ghi chú]),
    (([1], [Lương Hải Long], [24DTV\_DKD3], [Đồ án cá nhân]),),
    columns: (0.83cm, 1.25fr, 1.1fr, 1.05fr),
  ),
  [Thông tin sinh viên thực hiện],
)

Phần việc cá nhân được trình bày ở @ket-luan.
