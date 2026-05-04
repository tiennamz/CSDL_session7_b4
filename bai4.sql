USE sql_session7;
-- NULL trong sql không phải là 0 hay là chuỗi rỗng mà nó là 'một giá trị không tồn tại', nên khi ta sử dụng các toán tử với NULL nó đều trả về UNKNOWN chứ kông phải là TRUE ha FALSE
-- để có thể sửa đc ta cần thêm lệnh WHERE để lọc các id bị NULL do sai sót
SELECT * FROM Courses
WHERE id NOT IN (
SELECT course_id 
FROM Enrollments 
WHERE course_id IS NOT NULL
);