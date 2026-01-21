-- PHẦN 1: DDL – THIẾT KẾ CSDL (15 ĐIỂ
create database hospital;
use hospital;

--  BẢNG 1: PATIENTS
create table patients(
patient_id int primary key auto_increment,
full_name varchar(225) not null,
phone_number varchar(10) unique,
gender enum('Male','Female') not null,
date_of_birth date
);

--  BẢNG 2: DOCTORS
create table doctors(
doctor_id int primary key auto_increment,
full_name varchar(225) not null,
specialty varchar(225) not null,
phone_number varchar(10) unique,
rating float default(5) check(rating between 0 and 5)
);
-- BẢNG 3: APPOINTMENTS
create table appointments(
appointment_id int primary key auto_increment,
patient_id int,
doctor_id int,
appointment_time datetime not null,
fee int check (fee>=0),
status enum('Booked','Completed','Cancelled'),

foreign key(patient_id)references patients(patient_id),
foreign key(doctor_id) references doctors(doctor_id)
);
-- BẢNG 4: MEDICAL_RECORDS
create table medical_records(
record_id int primary key auto_increment,
appointment_id int,
symptoms text not null,
diagnosis text not null,
prescription text not null,
record_date datetime default(current_timestamp()),
foreign key (appointment_id)references appointments(appointment_id)
);
-- BẢNG 5: VISIT_LOG
create table visit_log(
log_id int primary key auto_increment,
record_id int,
doctor_id int,
log_time datetime not null,
note text,
foreign key(record_id)references medical_records(record_id),
foreign key(doctor_id)references doctors(doctor_id)
);


-- PHẦN 2: DML – INSERT, UPDATE, DELETE (20 ĐIỂM)
--   Câu 1 – INSERT (10 điểm)
--   PATIENTS
insert into patients(full_name,phone_number,gender,date_of_birth)
value
('Nguyen Thi Lan','901234567','Female','1999-12-03'),
('Tran Van Minh','902345678','Male','1996-11-25'),
('Le Hoai Phuong','913456789','Female','2001-07-08'),
('Pham Duc Anh','984567890','Male','1998-01-19'),
('Hoang Ngoc Mai','975678901','Female','2000-09-30');
 
--   DOCTORS
insert into doctors (full_name,specialty,phone_number,rating)
value
('BS. Nguyen Van Hai','Noi','931112223',4.8),
('BS. Tran Thu Ha','Nhi','932223334',5),
('BS. Le Quoc Tuan','Ngoai','933334445',4.6),
('BS. Pham Minh Chau','Da lieu','934445556',4.9),
('BS. Hoang Gia Bao','Tim mach','935556667',4.7);

--   APPOINTMENTS
insert into appointments(appointment_id,patient_id,doctor_id,appointment_time,fee,`status`)
value
(7001,1,1,'2024-05-20 08:00:00',200000,'Booked'),
(7002,2,2,'2024-05-20 09:30:00',250000,'Completed'),
(7003,3,3,'2024-05-20 10:15:00',300000,'Booked'),
(7004,4,5,'2024-05-21 07:00:00',350000,'Completed'),
(7005,5,4,'2024-05-21 08:45:00',220000,'Cancelled');

--  MEDICAL_RECORDS
insert into medical_records
value
(8001,7002,'Sốt cao, ho','Viêm họng','Paracetamol + siro ho','2024-05-20 08:30:00'),
(8002,7004,'Đau ngực nhẹ','Theo dõi tim mạch','Vitamin + tái khám','2024-05-21 8:00:00'),
(8003,7001,'Đau bụng','Rối loạn tiêu hóa','Men tiêu hóa','2024-05-20 9:00:00'),
(8004,7003,'Đau vai gáy','Căng cơ','Giảm đau + nghỉ ngơi','2024-05-20 11:00:00'),
(8005,7005,'Ngứa da','Dị ứng','Thuốc bôi ngoài da','2024-05-21 9:00:00');

--  VISIT_LOG
insert into visit_log
value
(1,8003,1,'2024-05-20 9:05:00','Đã khám lần đầu'),
(2,8001,2,'2024-05-20 10:05:00','Hoàn tất khám'),
(3,8004,3,'2024-05-20 11:10:00','Tư vấn vật lý trị liệu'),
(4,8002,5,'2024-05-21 8:10:00','Hướng dẫn tái khám'),
(5,8005,4,'2024-05-21 9:05:00','Bệnh nhân hủy hẹn');


--   Câu 2 – UPDATE & DELETE (10 điểm)
update appointments a
join patients p on p.patient_id = a.patient_id
set a.fee = a.fee * 1.1
where a.status = 'Completed' and p.date_of_birth < '2000-01-01';
  
delete from visit_log
where log_time<'2024-05-20 00:00:00';

-- PHẦN 3: TRUY VẤN CƠ BẢN (15 ĐIỂM)
--    Câu 1 (5 điểm): Liệt kê các thông tin bác sĩ gồm full_name, specialty và rating của những
-- bác sĩ có rating lớn hơn 4.7 hoặc thuộc chuyên khoa “Nhi”.

select full_name,specialty,rating
from doctors
where rating>4.7 or specialty='Nhi';

-- Câu 2 (5 điểm): Liệt kê các thông tin bệnh nhân gồm full_name và phone_number của những bệnh nhân có ngày sinh trong
-- khoảng từ 1998-01-01 đến 2001-12-31 và số điện thoại bắt đầu bằng “090”.

select *
from patients
where (date_of_birth between '1998-01-01' and'2001-12-31')and (phone_number like '90%') ;

-- Câu 3 (5 điểm): Liệt kê các phiếu hẹn gồm appointment_id, appointment_time và fee,
-- trong đó danh sách được sắp xếp theo fee giảm dần và chỉ hiển thị 2 phiếu ở trang thứ hai.
select appointment_id,appointment_time,fee
from appointments
order by fee desc 
limit 2 offset 2;

-- PHẦN 4: TRUY VẤN NÂNG CAO (15 ĐIỂM)
-- Câu 1 (5 điểm): Liệt kê các thông tin khám gồm họ tên bệnh nhân, họ tên bác sĩ, chuyên khoa, phí khám và thời điểm hẹn khám,
-- với dữ liệu được lấy từ các bảng liên quan trong hệ thống.
select p.full_name,d.full_name,d.specialty,a.fee,a.appointment_time
from patients p
join appointments a on p.patient_id=a.patient_id
join doctors d on a.doctor_id=a.doctor_id;
-- Câu 2 (5 điểm): Liệt kê các thông tin bác sĩ gồm họ tên bác sĩ và tổng phí khám mà bác sĩ đó đã thực hiện
-- (chỉ tính phiếu Completed), chỉ hiển thị những bác sĩ có tổng phí lớn hơn 500.000.
select
  d.full_name ,
  SUM(a.fee) 
from appointments a
join doctors d on d.doctor_id = a.doctor_id
where a.status = 'Completed'
group by d.doctor_id, d.full_name
having SUM(a.fee) > 500000;

-- Câu 3 (5 điểm): Liệt kê các thông tin bác sĩ gồm doctor_id, full_name và rating của những bác sĩ có điểm đánh giá cao nhất.
select doctor_id, full_name, rating
from doctors
where rating = (select max(rating) from doctors);

-- PHẦN 5: INDEX & VIEW (10 ĐIỂM)
-- Câu 1 (5 điểm): Tạo một chỉ mục trên bảng appointments dựa trên hai thông tin là trạng thái hẹn khám
-- và phí khám nhằm phục vụ việc tối ưu truy vấn.
create index idx_status_fee on appointments(fee,status);


-- Câu 2 (5 điểm): Tạo một khung nhìn dữ liệu hiển thị họ tên bác sĩ, tổng số phiếu hẹn mà bác sĩ đã nhận và
-- tổng doanh thu phí khám mà bác sĩ đó mang lại, trong đó không tính các phiếu bị hủy.
create or replace view vw_doctor as
select
  d.doctor_id,
  d.full_name as doctor_name,
  COUNT(a.appointment_id) as total_appointments,
  SUM(a.fee) as total_revenue
from doctors d
left join appointments a
  on a.doctor_id = d.doctor_id
  and a.status in ('Booked','Completed')
group by d.doctor_id, d.full_name;
select * from vw_doctor;

-- PHẦN 6: TRIGGER (10 ĐIỂM)
--   Câu 1 (5 điểm): Viết một trigger sao cho khi trạng thái của một phiếu hẹn trong bảng appointments được cập nhật sang giá trị
-- Completed thì hệ thống tự động thêm một bản ghi mới vào bảng visit_log với các thông tin sau:
  --  -  appointment_id/record_id: hồ sơ tương ứng của phiếu vừa cập nhật
   -- -  doctor_id: bác sĩ của phiếu hẹn
   -- -  note: Visit completed
   -- -  log_time: thời gian hiện tại của hệ thống
   
   delimiter //
   create trigger trg_addlog 
   after update
   on appointments for each row
   begin 
   if new.status='completed' then
   
   insert into visit_log(appointment_id,record_id,doctor_id,log_time,note)
   value(old.appointment_id,(select record_id from medical_records r 
   join appointments a on a.appointment_id =r.appointment_id
   where r.appointment_id=old.appointment_id),old.doctor_id,now(),'visit completed');
   end if;
   end //
   delimiter ;
   

delimiter //
create trigger trg_appointments_insert_completed_rating
after insert on appointments
for each row
begin
if new.status = 'Completed' then
    update doctors
    set rating = least(5.0, rating + 0.1)
 where doctor_id = new.doctor_id;
  end if;
end //
delimiter ;
-- PHẦN 7: STORED PROCEDURE (15 ĐIỂM)

--   Câu 1 (5 điểm): Viết một stored procedure nhận vào mã bác sĩ và trả về một thông báo kết quả, trong đó:
 --   -  Nếu tổng phí khám Completed của bác sĩ > 1,000,000 thì trả về High revenue.
 --   -  Nếu bằng nhau thì trả về Target met.
 --   -  Nếu nhỏ hơn thì trả về Normal.
   
   
