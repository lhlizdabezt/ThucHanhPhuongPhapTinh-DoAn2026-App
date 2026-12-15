#import "style.typ": *

#show math.equation.where(block: true): set block(breakable: false)

= CƠ SỞ PHƯƠNG PHÁP VÀ LỜI GIẢI <co-so>

== Nghiệm của phương trình phi tuyến <giai-nghiem>

Các phương pháp trong mục này theo Bài 3 của “Giáo trình thực hành Phương pháp tính 2026”. Để so sánh ba thuật toán trên cùng dữ liệu, xét phương trình $f(x)=x^3+x-3=0$ trên $[1,2]$ với $epsilon=10^(-8)$. Ta có $f(1)=-1$, $f(2)=7$ và $f'(x)=3x^2+1>0$ trên đoạn xét. Vì $f$ liên tục và tăng nghiêm ngặt trên đoạn, hai giá trị trái dấu ở hai đầu xác định một khoảng phân ly có duy nhất một nghiệm.

=== Phương pháp chia đôi

Khởi tạo $(a,b)=(1,2)$, tính $f(a)$ và $f(b)$ rồi kiểm tra hai dấu. Tại mỗi vòng, tính trung điểm $c=(a+b)/2$. Nếu $f(c)=0$, trả về $c$. Nếu $f(a)$ và $f(c)$ trái dấu, đặt $b:=c$. Trong trường hợp còn lại, đặt $a:=c$ và lưu giá trị $f(c)$ cho lần xét dấu kế tiếp. Kết thúc khi $b-a<epsilon$ và lấy trung điểm vừa thử làm nghiệm gần đúng. Trung điểm vừa thử là một đầu mút của khoảng giữ lại nên sai lệch tuyệt đối bị chặn bởi độ dài khoảng đó.

#bang-co-chu-thich(
  bang(
    ([$k$], [$c$], [$f(c)$], [Khoảng giữ lại]),
    (
      ([1], [1.500000000], [1.875000000], [$[1, 1.5]$]),
      ([2], [1.250000000], [0.203125000], [$[1, 1.25]$]),
      ([3], [1.125000000], [−0.451171875], [$[1.125, 1.25]$]),
      ([4], [1.187500000], [−0.137939453], [$[1.1875, 1.25]$]),
      (
        [26],
        [1.213411674],
        [$6.04 times 10^(-8)$],
        [$[1.2134116590, 1.2134116739]$],
      ),
      (
        [27],
        [1.213411666],
        [$2.00 times 10^(-8)$],
        [$[1.2134116590, 1.2134116665]$],
      ),
    ),
    columns: (0.82cm, 1fr, 1fr, 1.8fr),
  ),
  [Các bước đại diện của phương pháp chia đôi],
)

Nếu chưa gặp nghiệm chính xác, độ dài khoảng sau $k$ bước là $(2-1)/2^k$. Tại bước 26, độ dài $2^(-26) approx 1.49012 times 10^(-8)$ còn lớn hơn $epsilon$. Tại bước 27, $2^(-27) approx 7.45058 times 10^(-9)$ đã nhỏ hơn $epsilon$. Với nghiệm đối chiếu $x^* approx 1.213411662762230$, sai lệch $abs(c-x^*) approx 3.69 times 10^(-9)$. Phần dư tuyệt đối khi thế nghiệm xấp xỉ vào phương trình là $abs(f(c)) approx 2.00 times 10^(-8)$.

=== Phương pháp lặp đơn

Viết $x^3=3-x$ rồi chọn $phi(x)=root(3, 3-x)$. Ảnh của đoạn $[1,2]$ qua $phi$ là $[1,root(3, 2)] subset [1,2]$. Trên đoạn ban đầu, $abs(phi'(x))=1/(3(3-x)^(2/3)) <= 1/3 < 1$. Dãy lặp vì thế nằm trong khoảng phân ly và khoảng cách giữa các lần cập nhật giảm. Chọn trung điểm $x_0=1.5$. Tại mỗi vòng, tính giá trị mới, lưu $f(x_(k+1))$ và kiểm tra độ dịch chuyển.

$ x_(k+1)=phi(x_k), quad |x_(k+1)-x_k|<epsilon " khi dừng." $

Hai bước đầu cho $x_1=root(3, 3-1.5) approx 1.1447142426$ và $x_2=root(3, 3-x_1) approx 1.2287690678$. Tiếp tục thế giá trị vừa cập nhật vào cùng công thức. Tại bước 12, $x_12 approx 1.2134116682$ và $abs(x_12-x_11) approx 2.95 times 10^(-8)$, nên cần lặp thêm. Tại bước 13, $x_13 approx 1.2134116615$ và $abs(x_13-x_12) approx 6.68 times 10^(-9)$. Nghiệm xấp xỉ thỏa điều kiện dừng và có $abs(f(x_13)) approx 6.68 times 10^(-9)$.

=== Phương pháp tiếp tuyến Newton

Vì $f'(x)=3x^2+1$ và $f''(x)=6x$, tại $x_0=2$ có $f(2) f''(2)=84>0$. Đây là điều kiện chọn đầu mút theo giáo trình. Công thức tiếp tuyến và bước đầu tiên là

$
  x_(k+1)=x_k-frac(f(x_k), f'(x_k)), quad
  x_1=2-frac(7, 13) approx 1.4615384615.
$

Ở các vòng tiếp theo, tính giá trị hàm và đạo hàm tại xấp xỉ hiện hành trước khi lấy giao điểm của tiếp tuyến với trục hoành. Đạo hàm khác 0 trên khoảng xét. Các xấp xỉ tiếp theo là $x_2 approx 1.2477881543$, $x_3 approx 1.2141845650$, $x_4 approx 1.2134120639$ và $x_5 approx 1.213411662762338$. Bước thứ 5 còn dịch khoảng $4.01 times 10^(-7)$, còn bước thứ 6 dịch khoảng $1.08 times 10^(-13)$ nên đạt điều kiện dừng. Nghiệm thu được là $x_6 approx 1.213411662762230$. Với dữ liệu và các xấp xỉ đầu đã chọn, Newton dừng sau 6 vòng, lặp đơn sau 13 vòng và chia đôi sau 27 vòng.

Có thể đối chiếu nghiệm bằng cách thế vào phương trình hoặc dùng truy vấn tương ứng. #link("https://www.wolframalpha.com/input?i=x%5E3%2Bx-3%3D0")[Phương trình trên Wolfram|Alpha].

== Nội suy đa thức <giai-noi-suy>

Bài 5 của giáo trình trình bày nội suy Newton bằng tỉ sai phân và nội suy Lagrange bằng các đa thức cơ sở. Với $m$ hoành độ phân biệt $x_i$ và các tung độ $y_i$, tìm đa thức $P$ bậc không quá $m-1$ sao cho $P(x_i)=y_i$ tại mọi mốc. Đánh số các mốc từ $0$ đến $m-1$. Xét dữ liệu $x=(-1,0,1,2)$, $y=(-3,1,3,9)$ và điểm cần nội suy $x_q=0.5$.

=== Đa thức nội suy Newton

Đặt $f[x_i]=y_i$. Mỗi cột tỉ sai phân lấy hiệu của hai phần tử liền kề ở cột trước rồi chia cho hiệu hai mốc biên. Chẳng hạn $f[-1,0]=(1-(-3))/(0-(-1))=4$, còn $f[-1,0,1]=(2-4)/(1-(-1))=-1$. Tỉ sai phân bậc ba là $f[-1,0,1,2]=(2-(-1))/(2-(-1))=1$.

$
  f[x_i,dots,x_(i+j)] =
  frac(f[x_(i+1),dots,x_(i+j)]-f[x_i,dots,x_(i+j-1)], x_(i+j)-x_i).
$

#bang-co-chu-thich(
  bang(
    ([$x_i$], [$f[x_i]$], [Bậc 1], [Bậc 2], [Bậc 3]),
    (
      ([−1], [−3], [4], [−1], [1]),
      ([0], [1], [2], [2], []),
      ([1], [3], [6], [], []),
      ([2], [9], [], [], []),
    ),
    columns: (1fr, 1.2fr, 1.2fr, 1.2fr, 1.2fr),
  ),
  [Bảng tỉ sai phân của bốn mốc nội suy],
) <bang-tsp>

Lấy hàng đầu của @bang-tsp làm hệ số. Nhân lần lượt với các tích bắt đầu từ mốc $-1$.

$ P_N (x) = -3+4(x+1)-(x+1)x+(x+1)x(x-1). $

Tại $x_q=0.5$, giá trị các tích lần lượt là $1.5$, $0.75$ và $-0.375$. Nhân từng tích với hệ số của nó và cộng hệ số tự do trong dạng Newton.

$ P_N (0.5) = -3+4 dot 1.5-0.75-0.375 = 1.875. $

=== Đa thức nội suy Lagrange

Với từng nút $x_i$, thiết lập $L_i$ sao cho $L_i (x_i)=1$ và $L_i (x_j)=0$ tại mọi mốc còn lại. Khi nhân từng cơ sở với tung độ tương ứng và cộng lại, đa thức thỏa điều kiện nội suy.

$
  L_i (x) & = product_(j=0, j != i)^(m-1) frac(x-x_j, x_i-x_j), \
  P_L (x) & = sum_(i=0)^(m-1) y_i L_i (x).
$

Chẳng hạn ở nút $-1$, cơ sở là $L_0(x)=-x(x-1)(x-2)/6$. Thế $x=0.5$ được $L_0(0.5)=-1/16$. Ba cơ sở còn lại lần lượt cho $9/16$, $9/16$ và $-1/16$. Tổng các trọng số bằng 1. Nhân mỗi trọng số với tung độ ứng với nút đó rồi cộng.

$
  P_L (0.5) & = frac(3, 16)+frac(9, 16)+frac(27, 16)-frac(9, 16) \
            & = frac(15, 8) = 1.875.
$

Khai triển hai dạng đều cho $P(x)=x^3-x^2+2x+1$. Thế lần lượt các mốc $-1$, $0$, $1$ và $2$ thu lại bốn tung độ $-3$, $1$, $3$ và $9$. Dạng Newton thuận tiện khi ghép các hạng tỉ sai phân. Dạng Lagrange cho thấy trực tiếp đóng góp của từng tung độ. Nếu đánh giá tại $x_q=2.5$, cả hai cùng cho $P(2.5)=15.375$. Hoành độ này nằm ngoài miền $[-1,2]$ nên ứng dụng đánh dấu kết quả ngoại suy.

== Hồi quy bình phương tối thiểu <giai-hoi-quy>

Bài 6 của giáo trình sử dụng hồi quy tuyến tính và tuyến tính hóa để xử lý dữ liệu thực nghiệm. Xét bốn cặp $x=(1,2,3,4)$, $y=(2,3,5,8)$ và $x_q=2.5$. Đường hồi quy biểu diễn xu hướng của dữ liệu, cho phép có phần dư tại mỗi mốc đo.

=== Mô hình tuyến tính

Với $hat(y)=a_0+a_1 x$, chọn các hệ số làm nhỏ nhất tổng bình phương sai số dư $S_r$. Đặt hai đạo hàm riêng của $S_r$ bằng 0 thu được $n a_0+a_1 sum_i x_i=sum_i y_i$ và $a_0 sum_i x_i+a_1 sum_i x_i^2=sum_i x_i y_i$.

$
  S_r=sum_(i=1)^n (y_i-a_0-a_1x_i)^2, quad
  S_t=sum_(i=1)^n (y_i-macron(y))^2.
$
$
  a_1 &= frac(n sum_i x_i y_i-(sum_i x_i)(sum_i y_i), n sum_i x_i^2-(sum_i x_i)^2), \
  a_0 &= macron(y)-a_1 macron(x).
$

Mã lấy hiệu so với giá trị trung bình trước khi tính hệ số góc. Đây là cách viết tương đương của công thức trên.

$ a_1=frac(sum_i (x_i-macron(x))(y_i-macron(y)), sum_i (x_i-macron(x))^2). $

Nếu mọi hoành độ có cùng một giá trị, mẫu số bằng 0 và hệ số góc không xác định. Với dữ liệu đang xét, $n=4$, $sum_i x_i=10$, $sum_i y_i=18$, $sum_i x_i^2=30$ và $sum_i x_i y_i=55$. Thay các tổng vào biểu thức.

$
          a_1 & = frac(4 dot 55-10 dot 18, 4 dot 30-10^2)=2, \
          a_0 & = 4.5-2 dot 2.5=-0.5, \
  hat(y)(2.5) & = -0.5+2 dot 2.5 = 4.5.
$

Tại bốn mốc, các giá trị dự báo là $(1.5,3.5,5.5,7.5)$, cho phần dư $(0.5,-0.5,-0.5,0.5)$. Bình phương và cộng được $S_r=1$. Với $S_t=21$, hệ số xác định theo bài giảng là $R^2=(S_t-S_r)/S_t=20/21 approx 0.952381$.

=== Tuyến tính hóa các mô hình còn lại

Sau biến đổi, dùng phép tính trên với các cặp $(X,Y)$ và khớp đường thẳng $Y=A_0+A_1 X$. Mô hình lũy thừa $y=a x^b$ ứng với mục “hồi quy hàm mũ” trong bảng chấm và cách gọi của Bài 6. Lấy logarit cơ số 10 ở hai vế cho dạng này, lấy logarit tự nhiên ở hai vế cho dạng $y=a e^(b x)$. Với mô hình logarit trong hình giao diện mẫu của đề, đặt $X=ln x$ và giữ $Y=y$ để dùng cùng công thức hồi quy tuyến tính. Kiểm tra miền xác định của từng phép biến đổi trước khi khớp.

#bang-co-chu-thich(
  bang(
    ([Dạng], [Biến đổi], [Khôi phục mô hình], [Điều kiện]),
    (
      (
        [Lũy thừa],
        [$X=log_10 x$ \ $Y=log_10 y$],
        [$hat(y)=10^(A_0) x^(A_1)$],
        [$x>0$, $y>0$],
      ),
      (
        [Mũ tự nhiên],
        [$X=x$ \ $Y=ln y$],
        [$hat(y)=e^(A_0) e^(A_1 x)$],
        [$y>0$],
      ),
      ([Logarit], [$X=ln x$ \ $Y=y$], [$hat(y)=A_0+A_1 ln x$], [$x>0$]),
    ),
    columns: (1fr, 1.3fr, 1.7fr, 1.15fr),
  ),
  [Biến đổi để đưa mô hình phi tuyến về hồi quy đường thẳng],
)

Ở mô hình lũy thừa, cặp đầu biến thành $(log_10 1,log_10 2) approx (0,0.3010300000)$. Trên bốn cặp biến đổi, $macron(X) approx 0.3450528104$, $macron(Y) approx 0.5950528104$, tổng tích độ lệch là $0.1995370261$ và tổng bình phương độ lệch của $X$ là $0.2044942152$. Chia hai tổng được $A_1 approx 0.9757587807$, rồi tính $A_0 approx 0.2583645009$. Khôi phục $a=10^(A_0) approx 1.8128609781$ và $b=A_1$. Thế $x_q=2.5$ vào $a x^b$ cho $hat(y)(2.5) approx 4.432594043$.

Ở mô hình mũ tự nhiên, giữ $X=x$ và biến đổi $Y_i=ln y_i$. Khi đó $macron(Y) approx 1.3701597308$, tổng tích độ lệch là $2.3348543536$ và tổng bình phương độ lệch của $X$ là $5$. Suy ra $A_1 approx 0.4669708707$ và $A_0 approx 0.2027325541$. Với $a=e^(A_0) approx 1.2247448714$ và $b=A_1$, thế $x=2.5$ vào $a e^(b x)$ cho $hat(y)(2.5) approx 3.935979343$.

Ở mô hình logarit, cặp đầu biến thành $(ln 1,2)=(0,2)$. Trên thang mới, $macron(X) approx 0.7945134576$ và $macron(Y)=4.5$. Tỷ số của tổng tích độ lệch và tổng bình phương độ lệch của $X$ là $4.3616156374/1.0842074933 approx 4.0228606282$. Từ đó $A_0 approx 1.3037830929$. Thay $ln 2.5$ vào đường hồi quy cho $hat(y)(2.5) approx 4.989893002$.

So sánh mức khớp sau khi đưa dự đoán về cùng thang đo $y$. Khi $S_t=0$, hệ số $R^2$ không xác định. Với mô hình được khớp trên $log y$, trị $R^2$ trên thang $y$ có thể thấp dù sai số trên thang biến đổi nhỏ.

== Đạo hàm bằng sai phân hữu hạn <giai-dao-ham>

Theo Bài 7, từ khai triển Taylor tại $x_0$ thu được các công thức sai phân dưới đây. Ký hiệu $f_j=f(x_0+j h)$ với $h>0$. Khi nhập hàm số, lập các mốc $x_0+j h$ rồi tính hàm tại từng mốc của công thức đã chọn. Khi nhập bảng, xác định hàng chứa $x_0$, lấy đủ các mốc lân cận của công thức và kiểm tra bước lưới. Hướng sai phân quyết định phía cần lấy mốc.

#bang-co-chu-thich(
  bang(
    ([Hướng], [Sai số cắt cụt], [Xấp xỉ $f'(x_0)$]),
    (
      ([Tiến], [$O(h)$], [$frac(f_1-f_0, h)$]),
      ([Lùi], [$O(h)$], [$frac(f_0-f_(-1), h)$]),
      ([Tiến], [$O(h^2)$], [$frac(-3f_0+4f_1-f_2, 2h)$]),
      ([Lùi], [$O(h^2)$], [$frac(3f_0-4f_(-1)+f_(-2), 2h)$]),
      ([Trung tâm], [$O(h^2)$], [$frac(f_1-f_(-1), 2h)$]),
    ),
    columns: (1fr, 1.3fr, 2.45fr),
  ),
  [Các hệ số sai phân dùng để tính đạo hàm bậc nhất],
) <bang-sai-phan>

Hai khai triển dùng chung cho công thức trung tâm là

$ f(x_0 plus.minus h)=f(x_0) plus.minus h f'(x_0)+frac(h^2, 2)f''(x_0)+O(h^3). $

Khi lấy hiệu hai khai triển, các hạng chứa $f(x_0)$ và $f''(x_0)$ triệt tiêu. Chia hiệu cho $2h$ còn $f'(x_0)+O(h^2)$. Với công thức tiến cấp $O(h^2)$, tổ hợp $-3f_0+4f_1-f_2$ khử các hạng hằng và bậc hai theo $h$. Phép tính lùi sử dụng các nút đối xứng bên trái.

Xét $f(x)=x^3+x$ tại $x_0=1$. Với đầu vào là hàm số và $h=0.1$, tính tại các mốc từ $0.8$ đến $1.2$ thu được $f_(-2)=1.312$, $f_(-1)=1.629$, $f_0=2$, $f_1=2.431$ và $f_2=2.928$. Với đầu vào là bảng, dùng $x=(-1,0,1,2,3)$, $y=(-2,0,2,10,30)$ và suy ra $h=1$. Quanh $x_0=1$, thứ tự các tung độ từ $f_(-2)$ đến $f_2$ là $-2,0,2,10,30$. Thế hai bộ giá trị vào từng dòng của @bang-sai-phan.

#bang-co-chu-thich(
  bang(
    ([Phương pháp], [Hàm số với $h=0.1$], [Bảng với $h=1$]),
    (
      ([Tiến, $O(h)$], [$(2.431-2)/0.1=4.31$], [$(10-2)/1=8$]),
      ([Lùi, $O(h)$], [$(2-1.629)/0.1=3.71$], [$(2-0)/1=2$]),
      (
        [Tiến, $O(h^2)$],
        [$frac(-3 dot 2+4 dot 2.431-2.928, 0.2)=3.98$],
        [$(-6+40-30)/2=2$],
      ),
      (
        [Lùi, $O(h^2)$],
        [$frac(3 dot 2-4 dot 1.629+1.312, 0.2)=3.98$],
        [$(6-0-2)/2=2$],
      ),
      ([Trung tâm, $O(h^2)$], [$(2.431-1.629)/0.2=4.01$], [$(10-0)/2=5$]),
    ),
    columns: (1.05fr, 1.95fr, 1.40fr),
  ),
  [Thay số vào năm công thức sai phân tại $x_0=1$],
)

Đạo hàm đúng ở mốc này là $3x_0^2+1=4$. Với công thức trung tâm, độ lệch tuyệt đối là $0.01$ trên lưới $h=0.1$ và $1$ trên lưới $h=1$. Tại đầu bảng, công thức tiến dùng các mốc bên phải nếu có đủ điểm. Tại cuối bảng, công thức lùi dùng các mốc bên trái. Công thức trung tâm cần có đủ hai phía.

== Tích phân xác định <giai-tich-phan>

Với nguồn là hàm số, nhập $a<b$ rồi chia đoạn thành $N$ khoảng con. Đặt $h=(b-a)/N$ và $f_i=f(a+i h)$ với $i=0,dots,N$. Với nguồn là bảng, hai cận là mốc đầu và mốc cuối của dãy, số đoạn bằng số cặp dữ liệu trừ 1. Nếu nhập mốc theo thứ tự giảm, các bước mang dấu âm, phù hợp với tích phân khi đảo cận.

=== Hình thang ghép

Giữa hai mốc liên tiếp, thay đồ thị bằng đường thẳng qua $(x_i,f_i)$ và $(x_(i+1),f_(i+1))$. Tính diện tích có dấu của từng hình thang rồi cộng.

$ I_T=sum_(i=0)^(N-1) frac(x_(i+1)-x_i, 2) lr((f_i+f_(i+1))). $

Công thức này dùng trực tiếp được cho bảng có khoảng cách giữa các mốc khác nhau, vì mỗi hình thang mang độ rộng riêng. Với lưới đều, đưa $h/2$ ra khỏi tổng. Các nút trong được tính hai lần, còn mỗi đầu mút tính một lần.

$ I_T=frac(h, 2) lr((f_0+f_N+2 sum_(i=1)^(N-1) f_i)). $

=== Simpson 1/3 ghép

Theo Bài 7, thay mỗi cặp đoạn con dài $h$ bằng đa thức nội suy Newton tiến bậc hai. Đặt $t=(x-x_j)/h$ trên cặp đoạn bắt đầu ở $x_j$. Với $Delta f_j=f_(j+1)-f_j$ và $Delta^2 f_j=f_(j+2)-2f_(j+1)+f_j$, đa thức được viết dưới dạng

$ p(x_j+h t)=f_j+t Delta f_j+frac(t(t-1), 2) Delta^2 f_j. $

Ba hàm cơ sở $1$, $t$ và $t(t-1)/2$ có tích phân trên $[0,2]$ lần lượt là $2$, $2$ và $1/3$. Sau khi nhân với $h$ và thay các sai phân, đóng góp của cặp đoạn là $h(f_j+4f_(j+1)+f_(j+2))/3$. Ghép các cặp có $j=0,2,dots,N-2$. Nút chung giữa hai cặp mang trọng số 2, còn mỗi nút nằm giữa một cặp mang trọng số 4. Số đoạn $N$ phải chẵn và bước lưới phải đều.

$
  I_(1/3) = frac(h, 3)
  lr((f_0+f_N+4 sum_(i " lẻ") f_i+2 sum_(i " chẵn") f_i)).
$

Hai tổng chỉ lấy các nút trong $1<=i<=N-1$.

=== Simpson 3/8 ghép

Đề đồ án yêu cầu quy tắc Simpson 3/8. Từ cách lấy tích phân của đa thức nội suy ở Bài 7, chọn đa thức Lagrange qua bốn nút theo Bài 5. Trên một cụm, đổi biến $x=x_j+h t$ để các nút chuẩn là $0,1,2,3$. Hai cơ sở đầu là

$
  L_0 (t) & = -frac((t-1)(t-2)(t-3), 6), \
  L_1 (t) & = frac(t(t-2)(t-3), 2).
$

Khai triển rồi lấy tích phân từng đa thức. Chẳng hạn, với cơ sở thứ nhất,

$
  integral_0^3 L_0 (t) dif t
  = lr([-frac(t^4, 24)+frac(t^3, 3)-frac(11t^2, 12)+t]_0^3)
  = 3/8.
$

Làm tương tự cho $L_1$ được $9/8$. Hai cơ sở còn lại thỏa $L_2 (t)=L_1 (3-t)$ và $L_3 (t)=L_0 (3-t)$, nên có tích phân lần lượt là $9/8$ và $3/8$. Vì $dif x=h dif t$, ghép bốn trọng số với bốn tung độ để tính đóng góp của một cụm.

$ I_j=frac(3h, 8) lr((f_j+3f_(j+1)+3f_(j+2)+f_(j+3))). $

Ghép các cụm có $j=0,3,dots,N-3$. Nút chung giữa hai cụm có trọng số 2. Hai nút nằm bên trong mỗi cụm có trọng số 3. Điều kiện sử dụng là lưới đều và $N$ chia hết cho 3. Gọi $S_2$ là tổng $f_i$ tại các nút trong có chỉ số chia hết cho 3, $S_3$ là tổng tại các nút trong còn lại. Khi đó

$ I_(3/8)=frac(3h, 8) lr((f_0+f_N+3 S_3+2 S_2)). $

=== Thay số với đầu vào là hàm số

Chọn $f(x)=e^x$ trên $[0,1]$. Dùng chung $N=12$ và $h=1/12$ để áp dụng đủ ba quy tắc trên cùng lưới. Hai đầu mút cho $f_0=1$ và $f_12=e approx 2.718281828459$. Tại mỗi nút, tính $f_i=e^(i/12)$. Ba giá trị đầu ở trong đoạn là $f_1 approx 1.086904049521$, $f_2 approx 1.181360412866$ và $f_3 approx 1.284025416688$.

Với hình thang, đoạn đầu đóng góp $h(f_0+f_1)/2 approx 0.086954335397$. Với Simpson 1/3, cặp đầu đóng góp $h(f_0+4f_1+f_2)/3 approx 0.181360461415$. Với Simpson 3/8, cụm đầu đóng góp $3 h (f_0+3f_1+3f_2+f_3)/8 approx 0.284025587620$. Cộng các tung độ theo từng nhóm trọng số để thu được các tổng dưới đây.

#bang-co-chu-thich(
  bang(
    ([Nhóm các nút trong], [Chỉ số $i$ trên lưới], [Tổng $f_i$]),
    (
      ([Toàn bộ], [$1,dots,11$], [18.772172159127]),
      ([Chỉ số lẻ], [$1,3,5,7,9,11$], [10.297768118528]),
      ([Chỉ số chẵn], [$2,4,6,8,10$], [8.474404040599]),
      ([Chia hết cho 3], [$3,6,9$], [5.049746704001]),
      ([Các chỉ số còn lại], [$1,2,4,5,7,8,10,11$], [13.722425455127]),
    ),
    columns: (1.25fr, 1.4fr, 1.08fr),
  ),
  [Các tổng dùng trong công thức ghép khi $N=12$],
)

Thế từng tổng vào quy tắc tương ứng. Các số trung gian được làm tròn khi trình bày. Tính kết quả từ các tung độ trước khi làm tròn.

$
  I_T & approx frac(1, 24) lr([1+2.718281828+2 dot 18.772172159]) \
      & approx 1.719276089446.
$

$
  I_(1/3) & approx frac(1, 36) lr(
              [1+2.718281828
                + 4 dot 10.297768119 + 2 dot 8.474404041]
            ) \
          & approx 1.718282288438.
$

$
  I_(3/8) & approx frac(1, 32) lr(
              [1+2.718281828
                + 3 dot 13.722425455 + 2 dot 5.049746704]
            ) \
          & approx 1.718282862557.
$

Nguyên hàm của $e^x$ là $e^x$ cộng hằng số. Thay hai cận để tính giá trị đối chiếu.

$
  I & = integral_0^1 e^x dif x \
    & = lr([e^x]_0^1) = e-1 approx 1.718281828459.
$

Ba sai lệch tuyệt đối lần lượt là $9.94261 times 10^(-4)$, $4.59979 times 10^(-7)$ và $1.03410 times 10^(-6)$. Trên lưới 12 đoạn này, hai quy tắc Simpson cho kết quả gần giá trị đối chiếu hơn hình thang. #link("https://www.wolframalpha.com/input?i=integrate+exp%28x%29+from+0+to+1")[Tích phân trên Wolfram|Alpha].

=== Thay số với đầu vào là bảng

Xét các giá trị $y_i=1+x_i^2+x_i^3$ trên đoạn $[0,3]$ theo bảng. Có bảy mốc, nên $N=6$ và $h=0.5$. Lưới này thỏa điều kiện số đoạn của cả hai quy tắc Simpson.

#bang-co-chu-thich(
  bang(
    ([$i$], [0], [1], [2], [3], [4], [5], [6]),
    (
      ([$x_i$], [0], [0.5], [1], [1.5], [2], [2.5], [3]),
      ([$y_i$], [1], [1.375], [3], [6.625], [13], [22.875], [37]),
    ),
  ),
  [Bảng giá trị của đa thức $1+x^2+x^3$ trên lưới đều sáu đoạn],
)

Tổng các tung độ tại nút trong là $46.875$. Tổng ở các nút lẻ là $1.375+6.625+22.875=30.875$, còn tổng ở các nút chẵn là $3+13=16$. Với Simpson 3/8, nút trong có chỉ số chia hết cho 3 duy nhất là $i=3$ với tung độ $6.625$. Các nút trong còn lại cho tổng $40.25$. Áp dụng trọng số của từng quy tắc.

$
      I_T & = frac(0.5, 2) lr([1+37+2 dot 46.875])=32.9375, \
  I_(1/3) & = frac(0.5, 3) lr([1+37+4 dot 30.875+2 dot 16])=32.25, \
  I_(3/8) & = frac(3 dot 0.5, 8) lr([1+37+3 dot 40.25+2 dot 6.625])=32.25.
$

Tính bằng nguyên hàm $x+x^3/3+x^4/4$, tích phân đối chiếu trên $[0,3]$ là $3+9+20.25=32.25$. Hai quy tắc Simpson cho cùng giá trị với phép tính từ nguyên hàm ở bộ dữ liệu bậc ba này.

Nếu chỉ còn các mốc $x=(0,0.5,1.5,3)$ và $y=(1,1.375,6.625,37)$, ba khoảng có độ rộng $0.5$, $1$ và $1.5$. Hình thang xử lý từng khoảng riêng.

$
  I_T & = frac(0.5, 2)(1+1.375)+frac(1, 2)(1.375+6.625) \
      & quad+frac(1.5, 2)(6.625+37) \
      & = 0.59375+4+32.71875=37.3125.
$

Sai lệch tuyệt đối so với giá trị đối chiếu là $5.0625$. Quy tắc Simpson 3/8 từ chối bảng này vì ba đoạn có độ rộng khác nhau. Với Simpson 1/3, ba đoạn còn vi phạm điều kiện $N$ chẵn.
