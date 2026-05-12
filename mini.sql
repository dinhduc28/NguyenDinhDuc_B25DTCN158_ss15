

CREATE DATABASE vynhii28102007 ;
USE vynhii28102007;



CREATE TABLE UNITS (
    unit_id INT PRIMARY KEY,
    unit_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    commander_name VARCHAR(100) NOT NULL
);



CREATE TABLE SOLDIERS (
    soldier_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    rank_level VARCHAR(50),
    phone_number VARCHAR(15) UNIQUE,
    unit_id INT,
    birth_date DATE,
    
    FOREIGN KEY (unit_id)
    REFERENCES UNITS(unit_id)
);

CREATE TABLE MISSIONS (
    mission_id INT PRIMARY KEY,
    mission_name VARCHAR(100) NOT NULL,
    start_date DATE,
    budget DECIMAL(15,2) CHECK (budget > 0),

    status VARCHAR(20)
    CHECK (status IN ('Planned', 'Ongoing', 'Completed'))
);

create table assignments(
	assignment_id int primary key auto_increment,
    soldier_id int,
    foreign key(soldier_id)references soldiers(soldier_id),
    mission_id int,
    foreign key(mission_id)references missions(mission_id),
    role varchar(100),
    assigned_date datetime default current_timestamp
);

CREATE TABLE TRAINING_LOG (
    log_id INT PRIMARY KEY,
    soldier_id INT,
    activity_name VARCHAR(100),

    result_score DECIMAL(3,1)
    DEFAULT 5.0
    CHECK (result_score BETWEEN 0.0 AND 10.0),

    log_date DATE,

    FOREIGN KEY (soldier_id)
    REFERENCES SOLDIERS(soldier_id)
);


-- 1. DỮ LIỆU BẢNG UNITS

INSERT INTO UNITS VALUES
(1, 'Sư đoàn Bộ binh 1', 'Hà Nội', 'Nguyễn Chí Thanh'),
(2, 'Lữ đoàn Đặc công 2', 'Nha Trang', 'Phạm Văn Trà'),
(3, 'Trung đoàn Pháo binh 3', 'Đà Nẵng', 'Trần Can'),
(4, 'Sư đoàn Không quân 4', 'Biên Hòa', 'Lê Trọng Tấn'),
(5, 'Bộ tư lệnh Vùng 5 Hải quân', 'Phú Quốc', 'Nguyễn Văn Hiến');

-- 2. DỮ LIỆU BẢNG SOLDIERS

INSERT INTO SOLDIERS VALUES
(101, 'Nguyễn Văn Quyết', 'Thượng úy', '090111222', 1, '1995-05-15'),
(102, 'Trần Minh Chiến', 'Trung úy', '090333444', 1, '1998-11-20'),
(103, 'Lê Hồng Anh', 'Thiếu tá', '091555666', 2, '1985-02-10'),
(104, 'Phạm Đức Thắng', 'Thượng úy', '098777888', 3, '2001-07-25'),
(105, 'Hoàng Phi Hổ', 'Binh nhất', '097999000', 5, '2003-12-30');

-- 3. DỮ LIỆU BẢNG MISSIONS

INSERT INTO MISSIONS VALUES
(501, 'Chiến dịch Xanh', '2024-01-01', 600000000, 'Ongoing'),
(502, 'Cứu hộ bão lũ', '2024-05-10', 200000000, 'Completed'),
(503, 'Chiến dịch Biên giới', '2024-06-15', 1500000000, 'Planned'),
(504, 'Diễn tập thực địa', '2024-03-20', 450000000, 'Completed'),
(505, 'Tuần tra biển đảo', '2024-02-15', 800000000, 'Ongoing');

-- 4. DỮ LIỆU BẢNG ASSIGNMENTS

INSERT INTO ASSIGNMENTS VALUES
(1, 101, 501, 'Chỉ huy mũi nhọn', '2024-01-01'),
(2, 102, 501, 'Trinh sát', '2024-01-01'),
(3, 103, 502, 'Đội trưởng cứu hộ', '2024-05-10'),
(4, 104, 504, 'Pháo thủ', '2024-03-20'),
(5, 105, 505, 'Tuần tra viên', '2024-02-15');

-- 5. DỮ LIỆU BẢNG TRAINING_LOG

INSERT INTO TRAINING_LOG VALUES
(1, 101, 'Bắn súng AK47', 9.5, '2024-01-10'),
(2, 102, 'Chạy vũ trang 10km', 4.5, '2023-12-15'),
(3, 103, 'Chiến thuật đặc công', 8.0, '2024-02-20'),
(4, 104, 'Kỹ thuật pháo binh', 2.5, '2023-11-05'),
(5, 105, 'Bơi sinh tồn', 7.0, '2024-03-01');


-- c1.1. Tăng budget (ngân sách) thêm 15% cho các nhiệm vụ có trạng thái Ongoing và có ngân sách dưới 500,000,000.
UPDATE MISSIONS
SET budget = budget+(budget * 1.15)
WHERE status = 'Ongoing'
AND (mission_id='501' or mission_id='505');
 
 -- c2.2. Xóa các nhật ký huấn luyện (training_log) có điểm result_score dưới 3.0 và ghi nhận trước năm 2024.
 delete from  training_log
 where result_score<3.0 and  log_date<'2024-12-31';
 
 -- c3.3. Liệt kê full_name, rank_level và unit_id của các quân nhân có cấp bậc là "Thượng úy" hoặc thuộc đơn vị có ID là 1.
 
 select full_name,rank_level,unit_id from soldiers
 where rank_level='Thượng úy'  or unit_id=1;
 
 -- c4.4. Liệt kê các nhiệm vụ có ngân sách từ 100tr đến 500tr và tên nhiệm vụ bắt đầu bằng chữ "Chiến dịch".
 
 select * from missions
 where budget between 100000 and 500000 and  mission_name like 'chiên dịch%';
 
 -- c5 5. Hiển thị danh sách quân nhân sắp xếp theo ngày sinh tăng dần, chỉ lấy 3 người ở trang thứ 2 (sử dụng LIMIT, OFFSET).
 select * from soldiers
 order by birth_date asc limit 3 offset 3;
 
 -- c6.6. Hiển thị danh sách gồm: Họ tên quân nhân, Tên đơn vị, Tên nhiệm vụ và Vai trò của quân nhân đó trong nhiệm vụ.
 
 SELECT s.full_name AS soldier_name,u.unit_name,m.mission_name,a.role
FROM SOLDIERS s
JOIN UNITS u
    ON s.unit_id = u.unit_id
JOIN ASSIGNMENTS a
    ON s.soldier_id = a.soldier_id
JOIN MISSIONS m
    ON a.mission_id = m.mission_id;
 
 -- c7 7. Thống kê tổng ngân sách các nhiệm vụ Completed theo từng đơn vị (hiển thị Tên đơn vị và Tổng ngân sách), chỉ lấy đơn vị có tổng trên 1 tỷ.
 SELECT u.unit_name,SUM(m.budget) AS total_budget FROM UNITS u
JOIN SOLDIERS s
    ON u.unit_id = s.unit_id
JOIN ASSIGNMENTS a
    ON s.soldier_id = a.soldier_id
JOIN MISSIONS m
    ON a.mission_id = m.mission_id
WHERE m.status = 'Completed'
GROUP BY u.unit_name
HAVING SUM(m.budget) > 1000000000;
 
-- c9 9. Tạo Index trên bảng SOLDIERS cho cột full_name và rank_level để tối ưu tìm kiếm.
CREATE INDEX idx_full_name
ON SOLDIERS(full_name);

CREATE INDEX idx_rank_level
ON SOLDIERS(rank_level);

-- c10 10. Tạo một View tên vw_UnitSummary hiển thị: Tên đơn vị, Số lượng quân nhân thuộc đơn vị đó, và Số nhiệm vụ đơn vị đó đang tham gia.
CREATE VIEW vw_UnitSummary AS SELECT u.unit_name,
    COUNT(DISTINCT s.soldier_id) AS total_soldiers,
    COUNT(DISTINCT a.mission_id) AS total_missions
FROM UNITS u
LEFT JOIN SOLDIERS s
    ON u.unit_id = s.unit_id
LEFT JOIN ASSIGNMENTS a
    ON s.soldier_id = a.soldier_id
GROUP BY u.unit_id, u.unit_name;


-- c11 11. Viết Trigger: Khi một nhiệm vụ được cập nhật sang trạng thái Completed,
-- tự động ghi vào training_log một bản ghi cho tất cả quân nhân tham gia 
-- nhiệm vụ đó với nội dung "Mission Accomplished".

delimiter //
drop trigger if exists c_capnhattrangthai;
create trigger c_capnhattrangthai
before update on missions
for each row
begin
	
end//
 delimiter ;
 
 
 





