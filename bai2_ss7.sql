/*
1. Kiến trúc dữ liệu: "Derived Table" là gì?
Khái niệm:

Derived Table (Bảng dẫn xuất) là một bảng ảo được tạo ra từ kết quả của một câu lệnh SELECT nằm bên trong mệnh đề FROM.
Thay vì truy vấn trực tiếp từ một bảng vật lý có sẵn trong database, bạn đang truy vấn từ một "tập kết quả tạm thời" do một câu lệnh con sinh ra.
Tại sao chuẩn SQL (đặc biệt là MySQL) bắt buộc phải có Alias (Bí danh)?

Tính định danh: Mọi cột dữ liệu trong SQL đều phải thuộc về một bảng nào đó. Khi bạn tạo ra một bảng tạm từ Subquery, hệ thống cần một cái tên để "gọi" bảng đó khi thực hiện các phép tính toán hoặc kết hợp (JOIN) ở tầng truy vấn bên ngoài.
Tránh xung đột: Nếu câu lệnh bên ngoài phức tạp (có JOIN nhiều bảng), việc đặt tên cho Derived Table giúp SQL engine phân biệt được cột total_spent này thuộc về bảng tạm nào, tránh gây nhầm lẫn (Ambiguous).
Quy tắc cú pháp: MySQL coi một Subquery trong FROM là một đối tượng bảng độc lập, và mọi đối tượng bảng trong truy vấn đều cần một tên đại diện.
2. Thực thi: Vá lỗi Syntax
Để sửa lỗi này, bạn chỉ cần thêm một từ khóa đặt tên (Alias) ngay sau dấu đóng ngoặc của Subquery. Bạn có thể đặt tên bất kỳ (như as VIP_Students, as temp_table, hoặc đơn giản là as t).
Câu lệnh SQL chuẩn:
*/

SELECT SUM(total_spent) 
FROM (
    SELECT student_id, SUM(amount) as total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS VIP_Summary; 

/*
Giải thích thay đổi:

AS VIP_Summary: Đây là tên mình đặt cho bảng tạm chứa danh sách các học viên VIP.
Bây giờ, câu lệnh SELECT SUM(total_spent) ở dòng đầu tiên sẽ hiểu là: "Hãy tính tổng cột total_spent từ bảng có tên là VIP_Summary".
Mẹo nhỏ cho Huy:
Trong thực tế, ngoài cách dùng Derived Table như trên, bạn có thể tìm hiểu thêm về CTE (Common Table Expressions) bằng từ khóa WITH. CTE giúp code trông sạch sẽ và dễ đọc hơn rất nhiều so với việc lồng các bảng vào nhau.
Ví dụ viết bằng CTE:
*/

WITH VIP_Summary AS (
    SELECT student_id, SUM(amount) as total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) 
SELECT SUM(total_spent) FROM VIP_Summary;