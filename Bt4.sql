create database edu_pro;
use edu_pro;

create table teachers (
    id int primary key auto_increment,
    full_name varchar(100) not null,
    salary decimal(10,2) not null
);

create table courses (
    id int primary key auto_increment,
    course_name varchar(100) not null,
    teacher_id int,
    credits int not null,
    tuition_fee decimal(10,2) not null,
    foreign key (teacher_id) references teachers(id)
);

create table students (
    id int primary key auto_increment,
    full_name varchar(100) not null,
    date_of_birth date not null,
    gender varchar(10) not null
);

create table enrollments (
    id int primary key auto_increment,
    student_id int not null,
    course_id int not null,
    date date not null,
    score decimal(5,2),
    foreign key (student_id) references students(id),
    foreign key (course_id) references courses(id)
);

insert into teachers (full_name, salary) values
('Nguyen Van A', 10000000),
('Tran Thi B', 12000000),
('Le Van C', 11000000);

insert into courses (course_name, teacher_id, credits, tuition_fee) values
('Lap Trinh C', 1, 3, 2000000),
('Co So Du Lieu', 1, 3, 2500000),
('Mang May Tinh', 2, 3, 2200000),
('Tri Tue Nhan Tao', 2, 4, 3000000),
('Ky Nang Mem', 3, 2, 1500000),
('Do Hoa May Tinh', null, 3, 2700000);

insert into students (full_name, date_of_birth, gender) values
('Pham Van D', '2000-01-01', 'Nam'),
('Nguyen Thi E', '2001-02-02', 'Nu'),
('Le Van F', '2000-03-03', 'Nam'),
('Tran Thi G', '2002-04-04', 'Nu'),
('Hoang Van H', '2001-05-05', 'Nam'),
('Do Thi I', '2000-06-06', 'Nu'),
('Bui Van K', '2002-07-07', 'Nam'),
('Dang Thi L', '2001-08-08', 'Nu'),
('Ngo Van M', '2000-09-09', 'Nam'),
('Pham Thi N', '2002-10-10', 'Nu');

insert into enrollments (student_id, course_id, date, score) values
(1,1,'2025-01-01',8.5),
(2,1,'2025-01-02',7.0),
(3,2,'2025-01-03',9.0),
(4,2,'2025-01-04',6.5),
(5,3,'2025-01-05',8.0),
(6,3,'2025-01-06',7.5),
(7,4,'2025-01-07',9.5),
(8,4,'2025-01-08',8.0),
(9,5,'2025-01-09',7.0),
(10,5,'2025-01-10',8.5),
(1,6,'2025-01-11',null),
(2,6,'2025-01-12',null),
(3,1,'2025-01-13',6.0),
(4,3,'2025-01-14',7.8),
(5,2,'2025-01-15',8.2);

update teachers t
join courses c on t.id = c.teacher_id
set t.salary = t.salary * 1.1
where c.course_name like '%it%';