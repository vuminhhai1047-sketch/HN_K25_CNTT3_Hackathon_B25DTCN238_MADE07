-- Tạo database
CREATE DATABASE hackathon;
USE hackathon;

-- tạo bảng customers
CREATE TABLE customers (
	customer_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE
);


-- Tạo bảng brands
CREATE TABLE brands (
	brand_id VARCHAR(5) PRIMARY KEY,
    brand_name VARCHAR(100) NOT NULL UNIQUE
);

-- Tạo bảng products
CREATE TABLE products (
	product_id VARCHAR(5) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL UNIQUE,
    brand_id VARCHAR(5),
    FOREIGN KEY (brand_id) REFERENCES brands(brand_id),
    price DECIMAL (10,2) NOT NULL CHECK (price > 0),
    stock INT NOT NULL
);

-- Tạo bảng orders
CREATE TABLE orders (
	order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id VARCHAR(5) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    product_id VARCHAR(5) NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    statuss VARCHAR(20) NOT NULL,
    order_date DATE NOT NULL
);


-- Chèn dữ liệu vào bảng customers
INSERT INTO customers ( customer_id , full_name , email , phone ) VALUES
('C01' , 'Nguyễn Văn An' , 'an.nv@gmail.com' , '0911111111'),
('C02' , 'Nguyễn Thị Mai' , 'mai.nt@gmail.com' , '0922222222'),
('C03' , 'Trần Quang Hải' , 'hai.tq@gmail.com' , '0933333333'),
('C04' , 'Phạm Bảo Ngọc' , 'ngoc.pb@gmail.com' , '0944444444'),
('C05' , 'Vũ Đức Đam' , 'dam.vd@gmail.com' , '0955555555');


INSERT INTO brands ( brand_id , brand_name) VALUES
('B01' , 'Apple'),
('B02' , 'Samsung'),
('B03' , 'Sony'),
('B04' , 'Dell');


-- Chèn dữ liệu vào bảng products
INSERT INTO products (product_id , product_name , brand_id , price , stock) VALUES
('P01' , 'iPhone 15 Pro Max' , 'B01' , 30000000.00 , 10),
('P02' , 'MacBook Pro M3' , 'B01' , 45000000.00, 5),
('P03' , 'Galaxy S24 Ultra' , 'B02' , 25000000.00 , 20),
('P04' , 'iPlayStation 5' , 'B03' , 15000000.00 , 8),
('P05' , 'Dell XPS 15' , 'B04' , 35000000.00 , 15);


-- Chèn dữ liệu vào bảng orders
INSERT INTO orders (customer_id , product_id , statuss , order_date) VALUES
('C01' , 'P01' , 'Pending' , '2025-10-01'),
('C02' , 'P03' , 'Completed' , '2025-10-02'),
('C01' , 'P02' , 'Completed' , '2025-10-03'),
('C04' , 'P05' , 'Cancelled' , '2025-10-04'),
('C05' , 'P01' , 'Pending' , '2025-10-05');


-- Câu 3: Sản phẩm 'Dell XPS 15' vừa được nhập thêm hàng, hãy tăng stock thêm 10 sản phẩm và tăng price lên 5%.
UPDATE products
SET stock = stock + 10 ,
	price = price * 1.05
WHERE product_name = 'DELL XPS 15';


-- Câu 4: Cập nhật số điện thoại của khách hàng có customer_id = 'C03' thành '0999999999'.
UPDATE customers
SET phone = '0999999999'
WHERE customer_id = 'C03';


-- Câu 5: Xóa tất cả các bản ghi đơn hàng trong bảng Orders có trạng thái là 'Completed' và được đặt trước ngày '2025-10-03'.
set SQL_SAFE_UPDATES = 1;
set SQL_SAFE_UPDATES = 0;
DELETE FROM orders 
where statuss = 'Completed' AND
	  order_date < '2025-10-03';



-- Câu 6 : Liệt kê các sản phẩm gồm product_id, product_name, price có giá bán từ 15,000,000 đến 30,000,000 và đang có stock > 0.
SELECT product_id,
	   product_name,
       price
FROM products
WHERE (price between 15000000 and 30000000) AND stock > 0;





-- Câu 7: Lấy thông tin full_name, email của những khách hàng có họ là 'Nguyễn'.
SELECT full_name,
	   email
FROM customers
WHERE full_name LIKE 'Nguyễn%';


-- Câu 8: Hiển thị danh sách đơn hàng gồm order_id, customer_id, order_date. Sắp xếp theo order_date giảm dần.
SELECT o.order_id,
	   c.customer_id,
       o.order_date
FROM orders o 
JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.order_date DESC;


-- Câu 9: Lấy ra 3 sản phẩm có giá bán (price) đắt nhất trong cửa hàng.
SELECT product_id , product_name , brand_id , price , stock
FROM products
ORDER BY price DESC
LIMIT 3;


-- câu 10: Hiển thị danh sách product_name, stock từ bảng Products, bỏ qua 2 sản phẩm đầu tiên và lấy 2 sản phẩm tiếp theo (Phân trang).
SELECT product_name,
	   stock
FROM products
ORDER BY product_id ASC
LIMIT 2 OFFSET 2;




-- câu 11:Hiển thị danh sách gồm: order_id, full_name (của khách hàng), product_name (của sản phẩm) và order_date. Chỉ lấy những đơn hàng đang có trạng thái 'Pending'.
SELECT o.order_id,
	   c.full_name,
       p.product_name,
       o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
WHERE o.statuss = 'Pending';




-- Câu 12: Liệt kê tất cả các Thương hiệu (Brand) và tên sản phẩm (product_name) thuộc thương hiệu đó. Hiển thị cả những thương hiệu chưa có sản phẩm nào.
SELECT p.product_name,
	   brand_name
FROM products p
LEFT JOIN brands b ON p.brand_id = b.brand_id;



-- câu 13: Tính tổng số đơn hàng theo từng trạng thái (status). Kết quả gồm hai cột: status và total_orders.
SELECT o.statuss,
	   SUM(p.stock) AS total_orders
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY statuss;


-- Câu 14: Thống kê số lượng sản phẩm mà mỗi khách hàng đã đặt. Chỉ hiển thị tên khách hàng (full_name) có từ 2 đơn đặt hàng trở lên.
SELECT full_name,
	   email,
       phone
FROM customers 
WHERE customer_id = (SELECT COUNT(customer_id) > 2 
					 FROM orders);

-- Câu 15: Lấy thông tin chi tiết các sản phẩm (product_id, product_name, price) có giá bán nhỏ hơn giá bán trung bình của tất cả các sản phẩm trong cửa hàng.
SELECT product_id,
	   product_name,
       price
FROM products
WHERE price < (SELECT AVG(price)
               FROM products);


-- Câu 16 : Hiển thị full_name và phone của những khách hàng đã từng đặt mua sản phẩm có tên là 'iPhone 15 Pro Max'.
SELECT c.full_name,
	   c.phone
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN products p ON o.product_id = p.product_id
WHERE product_name = 'iPhone 15 Pro Max';





