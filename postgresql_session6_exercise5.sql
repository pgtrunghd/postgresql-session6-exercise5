CREATE TABLE Course (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100),
    instructor VARCHAR(50),
    price NUMERIC(10, 2),
    duration INT
);

INSERT INTO
    Course (title, instructor, price, duration)
VALUES
    (
        'Lập trình Java căn bản',
        'Nguyen Van A',
        450000.00,
        25
    ),
    (
        'Khóa học SQL nâng cao',
        'Tran Thi B',
        600000.00,
        35
    ),
    (
        'Cấu trúc dữ liệu và Giải thuật',
        'Le Van C',
        1200000.00,
        40
    ),
    ('Khóa học Demo 1', 'Nguyen Van A', 0.00, 5),
    (
        'Xây dựng Web với SQL và NodeJS',
        'Pham Van D',
        1500000.00,
        45
    ),
    ('Khóa học Demo 2', 'Tran Thi B', 150000.00, 8);

UPDATE
    Course
SET
    price = price * 1.15
WHERE
    duration > 30;

DELETE FROM
    Course
WHERE
    title LIKE '%Demo%';

SELECT id, title, instructor, price, duration FROM Course
WHERE title ILIKE '%SQL%';

SELECT id, title, instructor, price, duration FROM Course
WHERE price BETWEEN 500000 AND 2000000
ORDER BY price DESC
LIMIT 3;
