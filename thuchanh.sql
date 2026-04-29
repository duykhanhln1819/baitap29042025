
create database LibraryManagement;
use LibraryManagement;

create table Book(
    book_id int primary key auto_increment,
    book_name varchar(100) not null,
    author varchar(100),
    nam_xuat_ban int,
    quantity int default 0
);

create table Reader(
    reader_id int primary key auto_increment,
    reader_name varchar(100) not null,
    email varchar(100),
    phone varchar(15),
    birth_date date
);

create table Borrow_Card(
    card_id varchar(10) primary key,
    reader_id int,
    borrow_date date,
    return_date date,
    foreign key (reader_id) references Reader(reader_id)
);

create table Borrow_Detail(
    card_id varchar(10),
    book_id int,
    status varchar(10),
    fee int,
    primary key(card_id, book_id),
    foreign key (card_id) references Borrow_Card(card_id),
    foreign key (book_id) references Book(book_id)
);

alter table Reader
add address varchar(255);

alter table Book
change nam_xuat_ban nam_phat_hanh int;

-- drop table Borrow_Detail;
-- drop table Borrow_Card;

insert into Book(book_name, author, nam_phat_hanh, quantity) values
('cho tôi xin một vé đi tuổi thơ', 'nguyễn nhật ánh', 2015, 10),
('mắt biếc', 'nguyễn nhật ánh', 2018, 8),
('the call of the wild', 'jack london', 2016, 5),
('lập trình sql căn bản', 'abc', 2021, 6),
('harry potter', 'j.k rowling', 2020, 12);

insert into Reader(reader_name, email, phone, birth_date, address) values
('nguyễn văn a', 'a@gmail.com', '0123', '2000-01-01', 'hcm'),
('trần thị b', null, '0456', '2001-02-02', 'hn'),
('lê văn c', 'c@gmail.com', '0789', '1999-03-03', 'đn'),
('phạm thị d', null, '0111', '2002-04-04', 'hp'),
('hoàng văn e', 'e@gmail.com', '0222', '2003-05-05', 'ct');

insert into Borrow_Card values
('PM001',1,'2026-04-10','2026-04-20'),
('PM002',2,'2026-04-15','2026-04-25'),
('PM003',3,'2026-03-10','2026-03-20'),
('PM004',1,'2026-04-22','2026-04-30'),
('PM005',5,'2026-02-10','2026-02-20');

insert into Borrow_Detail values
('PM001',1,'mới',1000),
('PM001',3,'cũ',500),
('PM002',2,'mới',1000),
('PM003',4,'cũ',500),
('PM004',3,'mới',1000);

update Book
set quantity = quantity + 5
where author = 'nguyễn nhật ánh';

delete from Borrow_Card
where reader_id in (
    select reader_id
    from Reader
    where email is null
);

delete from Reader
where email is null;
select *
from Book
where nam_phat_hanh between 2015 and 2023;

select r.reader_name, b.card_id
from Reader r
join Borrow_Card b on r.reader_id = b.reader_id
where month(b.borrow_date) = 4
and year(b.borrow_date) = 2026;

select b.book_name
from Book b
join Borrow_Detail bd on b.book_id = bd.book_id
where bd.card_id = 'PM001';

select r.reader_name, r.phone
from Reader r
join Borrow_Card bc on r.reader_id = bc.reader_id
join Borrow_Detail bd on bc.card_id = bd.card_id
join Book b on bd.book_id = b.book_id
where b.book_name = 'lập trình sql căn bản';

select bc.card_id, b.book_name, bd.status
from Borrow_Card bc
join Borrow_Detail bd on bc.card_id = bd.card_id
join Book b on bd.book_id = b.book_id
where b.author = 'jack london';

