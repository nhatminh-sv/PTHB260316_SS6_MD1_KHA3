create table customer (
    id serial primary key ,
    name varchar(100) ,
    email varchar(100) ,
    phone varchar(20) ,
    points int
);
INSERT INTO customer (name, email, phone, points) VALUES
     ('Nguyễn Văn A', 'a@gmail.com', '0123456789', 100),
     ('Trần Thị B', 'b@gmail.com', '0987654321', 200),
     ('Lê Văn C', 'c@gmail.com', '0911222333', 150),
     ('Phạm Thị D', NULL, '0909090909', 50), -- không có email
     ('Hoàng Văn E', 'e@gmail.com', '0933444555', 300),
     ('Đỗ Thị F', 'f@gmail.com', '0966777888', 120),
     ('Vũ Văn G', 'g@gmail.com', '0977999000', 80);
select * from customer;
--Truy vấn danh sách tên khách hàng duy nhất (DISTINCT)
select distinct name
from customer
where name   = 'Nguyễn Văn A';
--Tìm các khách hàng chưa có email (IS NULL)
select * from customer
where email is null ;
--Hiển thị 3 khách hàng có điểm thưởng cao nhất, bỏ qua khách hàng cao điểm nhất (gợi ý: dùng OFFSET)
select * from customer
order by points desc
limit 3 offset 1;
--Sắp xếp danh sách khách hàng theo tên giảm dần
select * from customer
order by  name desc ;