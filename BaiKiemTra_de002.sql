CREATE DATABASE Gym_DB;
USE Gym_DB;


-- Tạo bảng Members
CREATE TABLE Members (
	member_id VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR (15) NOT NULL,
    membership_type VARCHAR(50) NOT NULL,
    join_date DATE NOT NULL
);

CREATE TABLE Trainers (
	trainer_id VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    specialty VARCHAR(100) NOT NULL,
    experience INT NOT NULL,
    salary DECIMAL(12,2) NOT NULL
);
 CREATE TABLE Classes (
	class_id  VARCHAR(5) PRIMARY KEY NOT NULL,
    class_name VARCHAR(100) NOT NULL UNIQUE,
    trainer_id VARCHAR(5),
    schedule_time DATETIME NOT NULL,
    max_capacity INT NOT NULL,
    fee DECIMAL(10,2) NOT NULL CHECK (fee >= 0 ),
    FOREIGN KEY (trainer_id) REFERENCES Trainers(trainer_id)
 );
 CREATE TABLE Enrollments(
	enrollment_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    class_id VARCHAR(5),
    member_id VARCHAR(5),
    status VARCHAR(20) NOT NULL DEFAULT 'Pending' CHECK (status IN ('Confirmed','Pending','Canceled')),
    enroll_date DATE NOT NULL ,
	FOREIGN KEY (class_id) REFERENCES Classes(class_id),
	FOREIGN KEY (member_id) REFERENCES Members(member_id)
 );
INSERT INTO Members(member_id,full_name,email,phone,membership_type, join_date)
VALUES 
	('M01','Nguyễn Văn An','an.nguyen@gmnail.com','0912345678','Premium','2025-01-15'),
    ('M02','Trần Thị Bình','binh.tran@gmnail.com','0987654321','VIP','2025-02-20'),
    ('M03','Lê Hoàng Cường','cuong.le@gmnail.com','0978123456','Basic','2025-03-10'),
    ('M04','Phạm Minh Dũng','dung.pham@gmnail.com','0909876543','Premium','2025-04-15');
INSERT INTO Trainers (trainer_id, full_name, specialty, experience, salary)
VALUES
	('T01','Coach Alex','Strength Training',8,'2500000000'),
    ('T02','Huấn luyện viên Lan','Yoge & Pilates',6,'1800000000'),
    ('T03','Coach Minh','Functional Fitness',10,'3000000000');
INSERT INTO Classes(class_id,class_name,trainer_id,schedule_time,max_capacity,fee)
VALUES 
	('C01','Morning Strength','T01','2025-11-10 06:30:00',20,'15000000'),
    ('C02','Yoga Flow','T02','2025-11-10 17:30:00',15,'12000000'),
    ('C03','HIIT Burn','T03','2025-11-11 18:00:00',18,'18000000'),
    ('C04','Power Litting','T01','2025-11-12 07:00:00',12,'20000000');
INSERT INTO Enrollments (enrollment_id, class_id,member_id,status, enroll_date)
VALUES 
	(1,'C01','M01','Confirmed','2025-11-01'),
    (2,'C02','M02','Confirmed','2025-11-02'),
    (3,'C01','M03','Canceled','2025-11-03'),
    (4,'C04','M01','Confirmed','2025-11-05'),
    (5,'C03','M04','Pending','2025-11-06');
-- 4
UPDATE classes 
SET fee = fee * 1.2
WHERE class_id = 'C03';
-- 5
UPDATE Members
SET membership_type = 'VIP Elite'
WHERE member_id = 'C02';
-- 6
DELETE FROM Enrollments
WHERE status = 'Canceled';
-- 9 
ALTER TABLE Members
ADD gender VARCHAR(10);
ALTER TABLE Members 
ADD CONSTRAINT check_gender
CHECK (gender IN ('Male','Female','Other'));
-- Phan 2
-- 10
SELECT *
FROM Classes
WHERE trainer_id IN (
    SELECT trainer_id
    FROM Trainers
    WHERE specialty LIKE '%Strength%' OR specialty LIKE '%Fitness%'
);

SELECT full_name, email
FROM Members
WHERE full_name LIKE '%n%';

SELECT class_id, class_name, schedule_time
FROM Classes
ORDER BY schedule_time ASC;

SELECT *
FROM Classes
ORDER BY fee ASC
LIMIT 3;

SELECT class_name,
       (SELECT specialty FROM Trainers WHERE Trainers.trainer_id = Classes.trainer_id)
FROM Classes
LIMIT 2 OFFSET 1;

UPDATE Classes
SET fee = fee * 0.85
WHERE HOUR(schedule_time) < 12;

UPDATE Members
SET full_name = UPPER(full_name);

DELETE FROM Enrollments
WHERE class_id IN (SELECT class_id FROM Classes WHERE fee = 0);

DELETE FROM Classes
WHERE fee = 0;
-- phan 3
-- 18

-- 19 

-- 20
SELECT status, COUNT(*) AS total
FROM Enrollments
GROUP BY status;
-- 21
-- 22
SELECT *
FROM Classes
WHERE fee < (SELECT AVG(fee) FROM Classes);
-- 23
-- 24
SELECT *
FROM Classes
WHERE MONTH(schedule_time) = 11
  AND YEAR(schedule_time) = 2025;

