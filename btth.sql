create database btth;
use btth;

CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(50)
);

CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY,
    hotel_name VARCHAR(50),
    star_rating INT
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    user_id INT,
    hotel_id INT,
    status VARCHAR(15),
    total_price INT
);

-- - GROUP BY:
--   + GROUP BY theo user_name va star_rating
--   + Dam bao moi cap (user + hang sao) la 1 nhom rieng
--   + Mot khach co the xuat hien nhieu dong (vi du 4 sao va 5 sao)

-- - Xu ly du lieu am:
--   + Dat dieu kien total_price > 0 o WHERE
--   + Ket hop voi status = 'COMPLETED' de loc du lieu sach tu dau

SELECT 
    u.user_name,
    h.star_rating,
    SUM(b.total_price) AS total_spent
FROM Bookings b
JOIN Users u ON b.user_id = u.user_id
JOIN Hotels h ON b.hotel_id = h.hotel_id
WHERE b.status = 'COMPLETED'
GROUP BY u.user_name, h.star_rating
HAVING SUM(b.total_price) > 50000000
ORDER BY h.star_rating DESC, total_spent DESC;
