create database if not exists company_db1;
use company_db1;

-- Xóa bảng cũ để tránh trùng dữ liệu khi chạy lại
drop table if exists Employees;

-- Tạo bảng lưu thông tin nhân viên
create table Employees (
    ID int primary key,
    EmpName varchar(100) not null,
    Phone varchar(15),
    Department varchar(50)
);

-- Thêm dữ liệu mẫu vào bảng
insert into Employees (ID, EmpName, Phone, Department) 
values
(101, 'Nguyen Van Anh', '0901234567', 'IT'),
(102, 'Tran Thi Bich', '0912345678', 'HR'),
(103, 'Le Van Chi', '0923456789', 'Marketing');

-- Truy vấn lấy toàn bộ dữ liệu trong bảng
select * from Employees;

-- Truy vấn chỉ lấy các cột cần thiết theo thứ tự yêu cầu
select EmpName, Phone, ID, Department from Employees;

-- Truy vấn 
select 
    ID as 'Mã nhân viên',
    EmpName as 'Tên nhân viên',
    Phone as 'Số điện thoại',
    Department as 'Phòng ban'
from Employees;

drop database company_db1;