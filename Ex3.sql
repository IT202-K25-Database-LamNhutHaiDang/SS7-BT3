CREATE DATABASE IF NOT EXISTS edu_platform;
USE edu_platform;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(150) UNIQUE
);

-- 3. TẠO BẢNG PAYMENTS
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

INSERT INTO Students (student_id, full_name, email) VALUES
(1, 'An Nguyen', 'an@gmail.com'),
(2, 'Binh Tran', 'binh@gmail.com'),
(3, 'Chi Le', 'chi@gmail.com'),
(4, 'Dung Pham', 'dung@gmail.com'),
(5, 'Huy Vo', 'huy@gmail.com');

INSERT INTO Payments (student_id, amount, payment_date) VALUES
(1, 200000, '2024-01-10'),
(1, 300000, '2024-03-15'),
(3, 150000, '2024-06-20'),
(5, 500000, '2023-12-25');

/* =========================================================
   6. TRUY VẤN CHÍNH (TECH LEAD APPROACH)
   - NOT EXISTS dùng correlated subquery
   - Short-circuit: gặp 1 bản ghi là dừng ngay
   - Tối ưu hơn NOT IN ở hệ thống lớn (5M users)
   ========================================================= */

SELECT s.email
FROM Students s
WHERE NOT EXISTS (
    SELECT 1
    FROM Payments p
    WHERE p.student_id = s.student_id
      AND YEAR(p.payment_date) = 2024
);

/* =========================================================
   GIẢI THÍCH NGẮN GỌN:
   - Với mỗi student:
     + DB tìm 1 payment năm 2024
     + Nếu có → dừng ngay (short-circuit) → loại student
     + Nếu không có → giữ lại
   - Không cần tạo danh sách lớn như NOT IN
   - Tối ưu hơn về RAM + CPU + index usage
   ========================================================= */