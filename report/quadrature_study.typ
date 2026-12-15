#import "style.typ": bang, bang-co-chu-thich, hinh

#pagebreak(weak: true)
== Ảnh hưởng của số đoạn tới sai lệch tích phân

Giữ nguyên hàm $f(x)=e^x$ và hai cận 0, 1. Lần lượt lấy $N=6,12,24,48$ để cả ba quy tắc đều dùng được trên cùng một lưới. Với mỗi giá trị $N$, chạy hàm `TichPhan` cho ba phương pháp trên $N+1$ mẫu cách đều. Lấy $I=e-1$ làm giá trị đối chiếu và ghi sai lệch tuyệt đối $abs(I_N-I)$, trong đó $I_N$ là tích phân do từng phương pháp trả về. @bang-sai-lech-tich-phan và @hinh-buoc-tich-phan trình bày kết quả của 12 lượt tính.

#bang-co-chu-thich(
  bang(
    ([$N$], [Hình thang], [Simpson 1/3], [Simpson 3/8]),
    (
      (
        [$6$],
        [$3.97566 times 10^(-3)$],
        [$7.34146 times 10^(-6)$],
        [$1.64640 times 10^(-5)$],
      ),
      (
        [$12$],
        [$9.94261 times 10^(-4)$],
        [$4.59979 times 10^(-7)$],
        [$1.03410 times 10^(-6)$],
      ),
      (
        [$24$],
        [$2.48587 times 10^(-4)$],
        [$2.87665 times 10^(-8)$],
        [$6.47113 times 10^(-8)$],
      ),
      (
        [$48$],
        [$6.21481 times 10^(-5)$],
        [$1.79819 times 10^(-9)$],
        [$4.04571 times 10^(-9)$],
      ),
    ),
    columns: (1.2cm, 1fr, 1fr, 1fr),
  ),
  [Sai lệch tuyệt đối của ba quy tắc khi tăng số đoạn],
) <bang-sai-lech-tich-phan>

#hinh(
  image(
    "quadrature.png",
    width: 100%,
    alt: "Biểu đồ logarit sai lệch tại bốn số đoạn cho hình thang và hai quy tắc Simpson. Sai lệch của cả ba phương pháp đều giảm khi tăng số đoạn.",
  ),
  [Sai lệch tích phân của $e^x$ trên đoạn $[0,1]$ theo số đoạn, với các giá trị do MATLAB tính],
) <hinh-buoc-tich-phan>

Ở các bước tinh chỉnh đã đo, khi số đoạn tăng gấp đôi, sai lệch giảm xấp xỉ bốn lần với hình thang và mười sáu lần với mỗi quy tắc Simpson. Simpson 1/3 có sai lệch nhỏ nhất trong cả bốn lượt so sánh. Kết quả này gắn với hàm trơn và lưới đều đang xét. Khi dữ liệu đo cách không đều, ứng dụng hỗ trợ cộng theo hình thang trên từng đoạn.
