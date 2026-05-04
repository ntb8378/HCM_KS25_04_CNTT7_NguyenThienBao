create database  SmartPhoneStore;
use  SmartPhoneStore;

create table Product (
ProductId int primary key auto_increment,
ProductName char(50) not null,
ProductType char(100),
ProductPrice decimal(10,2),
ProductQuantity int
);

create table Customer (
CustomertId int primary key auto_increment,
CustomerName char(50) not null,
Email char(100),
PhoneNumber char(20),
MembershipLevel char(10) ,
    check (MembershipLevel in ('Gold', 'Silver', 'Bronze'))
);

create table Orders(
OrdersId int primary key auto_increment,
OrdersDate date,
Total decimal(10,2),
CustomertId int,
foreign key (CustomertId )
references Customer(CustomertId )
);

create table Order_Detail (
OrdersId int primary key,
ProductId int,
QuantityBuy int,
RealPrice decimal(10,2),

foreign key (OrdersId)
references Orders(OrdersId),

foreign key (ProductId )
references Product(ProductId )

);

alter table Product
add column warrantyTime date;

-- không biết sao nó bị lỗi
alter table Customer
rename column MembershipLevel to MembersLevel;

drop table Order_Detail , Orders ;

insert into Product (ProductName, ProductType, ProductPrice, ProductQuantity, warrantyTime)
values
('Gimbal', 'Accessories', 32000000, 10, '2026-12-31'),
('Samsung Galaxy S24', 'device', 25000000, 15, '2026-11-30'),
('Xiaomi 14', 'device', 18000000, 20, '2026-10-15'),
('Oppo Reno11','device', 15000000, 25, '2026-09-01'),
('Tripot', 'Accessories', 12000000, 30, '2026-08-20');

insert into  Customer (CustomerName, Email, PhoneNumber,MembershipLevel )
values
('Nguyen Van A', 'vana@gmail.com', '0901234567', 'Gold'),
('Tran Thi B', 'thib@gmail.com', '0902345678', 'Silver'),
('Le Van C', 'vanc@gmail.com', '0903456789', 'Bronze'),
('Pham Thi D', 'thid@gmail.com', '0904567890', 'Gold'),
('Hoang Van E', 'vane@gmail.com', '0905678901', 'Silver');


insert into  Orders (OrdersDate, Total, CustomertId)
values
('2026-05-01', 64000000, 1),
('2026-05-02', 25000000, 2),
('2026-05-03', 33000000, 3),
('2026-05-04', 15000000, 4),
('2026-05-05', 12000000, 5);


insert into Order_Detail (OrdersId, ProductId, QuantityBuy, RealPrice)
values
(1, 1, 2, 32000000),
(2, 2, 1, 25000000),
(3, 3, 2, 18000000),
(4, 4, 1, 15000000),
(5, 5, 1, 12000000);

update Product
set ProductPrice = ProductPrice *0.9
where ProductType='Accessories';

delete from Orders
where Total = 0;

select * from Product
where ProductPrice > 15000000;

select * from Customer 
where MembershipLevel = 'Gold' or  MembershipLevel = 'Silver';

-- không biết Liệt kê các đơn hàng được thực hiện trong tháng 05 năm 2026.
-- không Tìm được tất cả sản phẩm có tên bắt đầu bằng chữ 'Samsung' 

select * from Product
where ProductName ='Samsung'
or ProductQuantity > 20

-- không biết Hiển thị mã đơn hàng và tính toán một cột mới là tổng tiền từ bảng Order_Detail cho các sản phẩm có mã là 101.