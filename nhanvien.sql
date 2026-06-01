--tạo bảng departments
create table departments(
                            dept_id serial primary key,
                            dept_name varchar(100) not null
);
--tao bảng employees với khóa ngoại tham chiếu đến departments
create table employees(
                          emp_id serial primary key,
                          full_name varchar(100) not null,
                          dept_id int references departments(dept_id),
                          salary numeric(10,2) not null,
                          hire_date date not null
);
--tao bảng projects với khóa ngoại tham chiếu đến departments
create table projects(
                         project_id serial primary key,
                         project_name varchar(100) not null,
                         dept_id int references departments(dept_id)
);

--thêm dữ liệu mẫu
INSERT INTO departments (dept_name) VALUES
                                        ('Human Resources'),
                                        ('Information Technology'),
                                        ('Finance'),
                                        ('Marketing'),
                                        ('Sales'),
                                        ('Research & Development'),
                                        ('Customer Support'),
                                        ('Operations'),
                                        ('Legal'),
                                        ('Administration');
INSERT INTO employees (full_name, dept_id, salary, hire_date) VALUES
                                                                  ('Nguyen Van An', 2, 1500.00, '2022-03-15'),
                                                                  ('Tran Thi Binh', 1, 1200.00, '2021-07-10'),
                                                                  ('Le Hoang Nam', 2, 2200.00, '2020-01-20'),
                                                                  ('Pham Thu Trang', 4, 1800.00, '2023-05-12'),
                                                                  ('Hoang Minh Duc', 5, 2500.00, '2019-09-01'),
                                                                  ('Vu Thi Lan', 3, 2000.00, '2022-11-25'),
                                                                  ('Do Quang Huy', 6, 3000.00, '2018-06-18'),
                                                                  ('Bui Ngoc Anh', 7, 1300.00, '2024-01-08'),
                                                                  ('Dang Thanh Son', 8, 1700.00, '2021-04-14'),
                                                                  ('Nguyen Thi Mai', 9, 2100.00, '2020-08-30'),
                                                                  ('Tran Van Khoa', 2, 2800.00, '2017-12-11'),
                                                                  ('Le Thi Huong', 10, 1100.00, '2024-03-05'),
                                                                  ('Pham Gia Bao', 5, 2600.00, '2022-02-17'),
                                                                  ('Vo Minh Chau', 4, 1900.00, '2023-07-21'),
                                                                  ('Ngo Duc Tai', 3, 2400.00, '2019-10-10');
INSERT INTO projects (project_name, dept_id) VALUES
                                                 ('HR Management System', 1),
                                                 ('Cloud Migration', 2),
                                                 ('Payroll Automation', 3),
                                                 ('Digital Marketing Campaign', 4),
                                                 ('Sales Performance Dashboard', 5),
                                                 ('AI Research Platform', 6),
                                                 ('Customer Ticketing System', 7),
                                                 ('Supply Chain Optimization', 8),
                                                 ('Contract Management Portal', 9),
                                                 ('Office Administration Tool', 10),
                                                 ('Cyber Security Upgrade', 2),
                                                 ('Mobile Banking App', 3),
                                                 ('E-Commerce Marketing Strategy', 4),
                                                 ('CRM Enhancement', 5),
                                                 ('Product Innovation Lab', 6);
--1. Hiển thị danh sách nhân viên gồm: Tên nhân viên, Phòng ban, Lương
select e.full_name,d.dept_name,e.salary
from employees e
         join departments d on e.dept_id = d.dept_id;

--2.1 tính Tổng quỹ lương toàn công ty
select sum(salary) as tongquyluong
from employees;

--2.2 tính mức lương trung bình của nhân viên
select avg(salary) as luongtrungbinh
from employees;

--2.3 tinh lương cao nhất và thấp nhất trong công ty
select max(salary) as "Lương cao nhất",min(salary) as "Lương thấp nhất"
from employees;

--2.4 tính số lượng nhân viên trong công ty
select count(emp_id) as "Số lượng nhân viên"
from employees;
--3.a Tính mức lương trung bình của từng phòng ban
select d.dept_name, avg(e.salary) as "Lương trung bình"
from employees e join departments d on e.dept_id = d.dept_id
group by d.dept_name;

--3.b Tìm các phòng ban có mức lương trung bình cao hơn 1500.00
select d.dept_name, avg(e.salary) as "Lương trung bình"
from employees e join departments d on e.dept_id = d.dept_id
group by d.dept_name
having avg(e.salary) > 1500.00;

--4.a Liệt kê danh sách dự án (project) cùng với phòng ban phụ trách và nhân viên thuộc phòng ban đó
select p.project_name,d.dept_name,e.full_name
from projects p join departments d on p.dept_id = d.dept_id
                join employees e on d.dept_id = e.dept_id
order by p.project_name,d.dept_name,e.full_name;

--5.a Tìm nhân viên có mức lương cao nhất trong mỗi phòng ban
select e.full_name,d.dept_name,e.salary
from employees e join departments d on e.dept_id = d.dept_id
where e.salary = (select max(salary) from employees as e2 where e2.dept_id=e.dept_id);

