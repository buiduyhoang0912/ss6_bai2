/*
Lỗi này là do khi dùng GROUP BY hotel_id, một khách sạn có nhiều tên phòng nên MySQL không biết phải hiện cái tên nào cho đúng. Theo quy tắc, 
mọi cột ở SELECT đều phải nằm trong hàm tính toán hoặc trong GROUP BY để tránh dữ liệu bị nhập nhằng. Vì vậy, mình chỉ cần bỏ room_name đi là
 câu lệnh chạy mượt ngay!
*/
SELECT hotel_id, room_name, price_per_night
FROM Rooms
WHERE (hotel_id, price_per_night) IN (
    SELECT hotel_id, MIN(price_per_night)
    FROM Rooms
    GROUP BY hotel_id
);