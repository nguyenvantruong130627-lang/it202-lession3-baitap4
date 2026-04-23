
use store;



CREATE TABLE ORDERS (
	OrderID INT PRIMARY KEY AUTO_INCREMENT,
	CustomerName VARCHAR(100),
	OrderDate DATETIME,
	TotalAmount DECIMAL(18, 2),
	Status VARCHAR(20),
	IsDeleted TINYINT(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
( 'Nguyên Văn A', '2023-01-10', 500000, 'Completed' ),
( 'Khách hàng vang lai', '2023-02-15', 1200000, 'Canceled' ), 
('Trần Thị B', '2023-05-20', 300000, 'Canceled' ),
('Lê Văn C', '2024-01-05', 850000, 'Completed' );

update ORDERS
SET IsDeleted = 1
where Status =  'Completed';

--  xóa luôn thì nó nhanh đỡ tốn dữ liệu  nhưng mà khi cần lại thì không có nên không  nên sài các này
-- để isDelete để nhận biết thì nó tốn dữ liệu và truy vấn không nhanh nhưng mà nó lại nên chọn vì khi cần để lấy dữ liệu 

select * from ORDERS
where IsDeleted = 0;

