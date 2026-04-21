/*
Thứ tự chuẩn của một truy vấn SQL là:
FROM
WHERE
GROUP BY
HAVING
SELECT
ORDER BY

=> Lỗi nằm ở chỗ: SUM(total_price) được dùng trong WHERE
*/

-- cách sửa đúng
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;