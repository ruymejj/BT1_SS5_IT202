-- 1. Phân tích nguyên nhân cốt lõi
-- Lỗi nằm ở dòng WHERE district = 'Quận 1' OR district = 'Quận 3' AND rating > 4.0;.
-- Trong SQL, toán tử AND có thứ tự ưu tiên cao hơn toán tử OR. Vì vậy, hệ thống sẽ hiểu và thực thi câu lệnh theo nhóm như sau:
-- Nó kiểm tra điều kiện: (district = 'Quận 3' AND rating > 4.0) trước.
-- Sau đó nó mới kết hợp với điều kiện: district = 'Quận 1'.
-- Kết quả là: Câu lệnh sẽ lấy tất cả các nhà hàng ở Quận 1 (bất kể rating cao hay thấp) và chỉ lọc các nhà hàng có rating > 4.0 ở Quận 3. Điều này giải thích tại sao Marketing báo cáo vẫn thấy các quán có rating thấp (2.0 - 3.0) ở Quận 1 xuất hiện trong danh sách.
-- Sửa lỗi

SELECT restaurant_name, address, rating
FROM Restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3') 
  AND rating > 4.0;