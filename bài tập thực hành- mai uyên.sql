create database Training_Management;
use Training_Management;
create table course(
  course_id char(10) primary key,
  course_name varchar(100),
  category varchar(100),
  start_date date,
  end_date date,
  fee float
);

create table student(
  student_id char(10) primary key,
  student_full_name varchar(150) not null,
  student_email varchar(255) unique,
  student_phone char(15) unique,
  student_dob date,
  gender enum('Male','Female','Other')
);

create table enrollment(
  enrollment_id int primary key auto_increment,
  student_id char(10),
  foreign key(student_id) references student(student_id),
  course_id char(10),
  foreign key(course_id) references course(course_id),
  enroll_date date,
  enrollment_status enum('Confirmed','Cancelled','Pending'),
  slot_count int not null default(1)
);

create table payment(
  payment_id int primary key auto_increment,
  enrollment_id int not null,
  foreign key(enrollment_id) references enrollment(enrollment_id),
  payment_method enum('Credit','Bank Transfer','Cash'),
  payment_amount float,
  payment_date date,
  payment_status enum('success','Failed','Pending')
);

-- 2  Thêm dữ liệu cho mỗi bảng
insert into course
values('STUPTIT001','Quản trị căn bản','Quản trị học','2025-09-06','2025-12-15',1500000),
('STUPTIT002','Marketing căn bản','Marketing','2025-09-08','2026-01-15',1700000),
('STUPTIT003','Toán cao cấp 1','Giải tích 1','2025-09-10','2026-02-15',2000000),
('STUPTIT004','Tin học cơ sở 1','Tin học văn phòng','2025-7-06','2025-11-20',1600000),
('STUPTIT005','Kinh tế vi mô 1','Kinh tế vi mô','2025-05-06','2025-10-10',2500000);

insert into student
values('SVPTIP0001','Trần Nguyễn Khánh Ly','khanhly@gmail.com',0918882990,'2007-10-22','Male'),
('SVPTIP0002','Ngô Thị Như','ngonhu@gmail.com',0918882991,'2007-04-15','Male'),
('SVPTIP0003','Phan Mạnh Cường','phancuong@gmail.com',0918882992,'2007-02-10','Female'),
('SVPTIP0004','Vũ Tuấn Anh','tuananh@gmail.com',0918882993,'2007-05-22','Female'),
('SVPTIP0005','Phạm Thị Tú Linh','tulinh@gmail.com',0918882994,'2007-03-09','Male');

insert into enrollment
values(1,'SVPTIP0001','STUPTIT001','2022-01-11','Confirmed',1),
(2,'SVPTIP0002','STUPTIT002','2022-02-12','Cancelled',1),
(3,'SVPTIP0003','STUPTIT003','2023-03-14','Pending',1),
(4,'SVPTIP0004','STUPTIT004','2021-04-15','Confirmed',1),
(5,'SVPTIP0005','STUPTIT005','2024-05-16','Pending',1);

insert into payment
values(1,1,'Credit','1500.000','2024-02-03','success'),
(2,2,'Bank Transfer','1500.000','2024-02-04','Pending'),
(3,3,'Credit','1200.000','2024-02-05','Failed'),
(4,4,'Credit','1600.000','2024-02-06','success'),
(5,5,'Cash','2500.000','2024-02-07','success');

-- 3 Viết câu lệnh update
update payment
set payment_status='success'
where payment_amount>0 and payment_method like 'Credit';

set sql_safe_updates = 0;
set sql_safe_updates = 1;

update payment 
set payment_status='Pending'
where payment_status like 'Bank Transfer' and payment_amount <100;

update payment
set payment_status= 'Pending'
where payment_date < '2025-11-21';

-- 4 Xóa các bản ghi
delete from payment
where payment_status like 'Pending' and payment_method like 'Cash';


-- 5 Thực hiện lệnh truy vấn
select s.student_id, s.student_full_name, s.student_email, s.student_dob, s.gender
from student s 
order by s.student_full_name asc
limit 5;

select c.course_id, c.course_name, c.category
from course c
order by fee desc;

select s.student_id, s.student_full_name, e.course_id, e.enrollment_status 
from student s
inner join enrollment e
on s.student_id=e.enrollment_id
where e.enrollment_status like 'Cancelled'; 

select c.course_id, e.student_id,e.course_id,e.slot_count
from enrollment e 
inner join course c on c.course_id=e.enrollment_id
where e.enrollment_status like 'Confirmed' 
order by e.slot_count asc;

select c.course_id, s.student_full_name, e.course_id, e.slot_count
from enrollment e
inner join course c on c.course_id=e.course_id
inner join student s on s.student_id= e.studentt_id 
where e.slot_count in (2,3) 
order by s.student_full_name asc ;

select * from enrollment e
where e.slot_count >= 2 
and e.enrollment_status like 'success';

select e.student_id, s.student_full_name, e.slot_count
from enrollment e inner join student s on s.studen_id=e.student_id
where e.slot_count>1 
order by e.slot_count asc;

select sum(slot_count) from enrollment;

select * from student,payment
where student_dob < '2000-01-01' and payment_status like 'susscess' 






