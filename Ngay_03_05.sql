-- 1. Tìm sinh viên trẻ hơn sinh viên có mã 'SV001' (Dựa trên ID = 1)
-- Trẻ hơn nghĩa là ngày sinh lớn hơn (gần hiện tại hơn)
SELECT * 
FROM students 
WHERE date_of_birth > (SELECT date_of_birth FROM students WHERE id = 1);

-- 2. Tìm thủ khoa (có thể nhiều người) của môn 'Tiếng Anh Giao Tiếp'
SELECT s.full_name AS 'Tên SV', s.id AS 'Mã SV', e.score AS 'Điểm'
FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Tiếng Anh Giao Tiếp'
AND e.score = (
    SELECT MAX(score) 
    FROM enrollments e2
    JOIN courses c2 ON e2.course_id = c2.id
    WHERE c2.course_name = 'Tiếng Anh Giao Tiếp'
);

-- 3. Tìm những sinh viên chưa đăng ký bất kỳ khóa học nào
SELECT s.*
FROM students s
LEFT JOIN enrollments e ON s.id = e.student_id
WHERE e.student_id IS NULL;

-- 4. Xóa hoàn toàn khóa học 'Triết học' theo đúng thứ tự ràng buộc
-- Bước 1: Xóa dữ liệu ở bảng tham chiếu (con) trước
DELETE FROM enrollments 
WHERE course_id = (SELECT id FROM courses WHERE course_name = 'Triết học');

-- Bước 2: Xóa dữ liệu ở bảng gốc (cha)
DELETE FROM courses 
WHERE course_name = 'Triết học';