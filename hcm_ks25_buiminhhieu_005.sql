create database  Warehouse;
use  Warehouse ;

create table produscts (
product_id int primary key auto_increment,
product_name varchar(50) not null,
sku_code varchar(50) not null unique,
category varchar(255) not null,
manufacture_date date
);

create table employees (
empoyee_id int primary key auto_increment,
full_name varchar(255) not null,
roles varchar(50)  not null,
phone_number int not null,
performance_score int default(5.0)
);

create table stock_orders (
order_id int primary key auto_increment,
product_id int ,
employee_id int ,
order_time datetime not null,
quantity int,
status varchar(250)
);

create table transaction_logs (
log_id int primary key auto_increment,
detail_id int,
employee_id int,
log_time datetime not null,
note text
);

create table order_details (
detail_id int primary key,
order_id int,
storage_zone is not null,
condition_check is not null,
handling_method text ,
detail_date datetime
);

insert into produscts (product_id, product_name, sku_code, category, manufacture_date)
values
('1' , 'laptop Dell XPS' , 'DELL01' , 'điện tử','2023-12-03'),
('2' , 'Bàn phím cơ' , 'key02' , 'phụ kiện','1996-11-25'),
('3' , 'Chuột logitech' , 'Log03' , 'điện tử','2001-07-08'),
('4' , 'Màn hình LG' , 'LG04' , 'điện tử','1998-01-19'),
('5' , 'tai nghe sony' , 'sony05' , 'Âm thanh','2000-09-30');

insert into employees (empoyee_id,full_name, roles, phone_number,performance_score)
values 
('1','Nguyễn Văn Hải','Chủ kho','0931112223','4.8'),
('2','Trần Thu Hà','Thủ kho','0932223334','5.0'),
('3','Lê Quốc Tuấn','Tài Xế','0933334445','4.6'),
('4','Phạm Minh Châu','Kiểm Kho','0934445556','4.9'),
('5','Hoàng Gia Bảo','Thủ kho','09335556667','4.7');

insert into stock_orders (order_id,product_id,employee_id,order_time,quantity,status)
values
('7001','1','1','2024-05-20 08:00','200','Pending'),
('7002','2','2','2024-05-20 09:30','250','Completed'),
('7003','3','3','2024-05-20 10:15','300','Pending'),
('7004','4','5','2024-05-21 07:00','350','Completed'),
('7005','5','4','2024-05-21 08:45','220','Cancelled');

insert into order_details(detail_id,order_id,employee_id,condition_check,handling_method,detail_date)
values
('8001','7002','Khu A1','Bao bì nguyên vẹn','Nhập Kho','2024-05-20 10:00'),
('8002','7004','Khu B2','Thùng móp nhẹ','Kiểm tra + nhập','2024-05-21 08:00'),
('8003','7001','Khu C1','Đang tháo dỡ','Phân loại','2024-05-20 09:00'),
('8004','7003','Khu A2','Chờ xe nâng','Sắp xếp pallet','2024-05-20 11:00'),
('8005','7005','Khu D1','sai mã hàng','Trả về ncc','2024-05-21 09:00');

insert into transaction_logs (log_id,detail_id,employee_id,log_time ,note)
values
('1','8003','1','2024-05-20 09:05' ,' Bắt đầu dỡ hàng'),
('2','8001','2','2024-05-20 10:05' ,' Hoàn tất nhập kho'),
('3','8003','3','2024-05-20 11:10' ,' đang vận chuyển nội bộ'),
('4','8002','4','2024-05-21 08-10' ,' chờ phê duyệt ngoại lệ'),
('5','8005','5','2024-05-21 09:05' ,' Huỷ do sai  mã');

update quantity
set quantity = quantity * 1.1
where status = 'completed';

delete transaction_logs
where log_time < (2024-05-20);


select full_name,roles,performance_score
from employees
where score > '4.7' and role = 'Thủ thư';

select product_name,sku_code
from produscts
where 

