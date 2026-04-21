use virtusa;

create table Books(
book_id int primary key auto_increment,
title varchar(150),
author varchar(150),
category varchar(50)
);

create table Students(
student_id int primary key auto_increment,
name varchar(150),
join_date date
);

create table IssuedBooks(
issue_id int primary key auto_increment,
student_id int,
book_id int,
issue_date date,
return_date date,

foreign key(student_id) references Students(student_id),
foreign key(book_id) references Books(book_id)
);

insert into Students (name, join_date) values
('Ganesh','2021-08-19'),
('Ananth','2020-12-22'),
('Bhargav','2019-07-01'),
('Pradeep','2018-04-12'),
('Lakshma','2017-05-11');

insert into Books (title,author,category) values
('Data Structures','ABC','Education'),
('Quantum Physics','PQR','Science'),
('World War','XYZ','History'),
('Java','DEF','Education'),
('Sci-Fi','KLM','Fiction');

insert into IssuedBooks(student_id,book_id,issue_date,return_date) values
(1,1,curdate()-interval 20 day,NULL),
(2,2,curdate()-interval 5 day,NULL),
(3,3,curdate()-interval 14 day,curdate()),
(4,4,curdate()-interval 25 day,curdate()-interval 10 day),
(5,5,curdate()-interval 3 year-interval 14 day,curdate()-interval 3 year);


select s.student_id,s.name 
from IssuedBooks i 
join Students s on i.student_id=s.student_id 
where i.return_date is NULL 
and i.issue_date < curdate()-interval 14 day;

select b.category,count(*) as total_borrows
from IssuedBooks i
join Books b on i.book_id=b.book_id
group by b.category
order by total_borrows DESC;


select distinct student_id
from IssuedBooks
where issue_date<curdate()-interval 3 year;

select s.name,b.title,i.issue_date,datediff(curdate(),i.issue_date)-14 as Penalty_days
from IssuedBooks i
join Students s on i.student_id=s.student_id
join Books b on i.book_id=b.book_id
where i.return_date is NULL 
and issue_date < curdate()-interval 14 day;
