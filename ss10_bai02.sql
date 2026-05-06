CREATE DATABASE patient_information;
USE patient_information;

CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);

-- tạo 500.000 dòng dữ liệu
DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (CONCAT('Patient ', i), CONCAT('090', i), FLOOR(RAND()*100), 'Ho Chi Minh City');
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

CALL SeedPatients();

EXPLAIN SELECT * FROM Patients WHERE Phone = '102345';
CREATE INDEX idx_phone ON Patients(Phone);
EXPLAIN SELECT * FROM Patients WHERE Phone = '102345';

-- Chèn 1000 dòng mới
DELIMITER //
CREATE PROCEDURE InsertTest_NoIndex()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 1000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (CONCAT('NewPatient ', i), CONCAT('091', i), FLOOR(RAND()*100), 'Hanoi');
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

CALL InsertTest_NoIndex();

DELIMITER //
CREATE PROCEDURE InsertTest_WithIndex()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 1000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (CONCAT('NewPatient ', i), CONCAT('092', i), FLOOR(RAND()*100), 'Hanoi');
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

CALL InsertTest_WithIndex();

-- Tốc độ đọc (SELECT) được cải thiện nhanh hơn khi có index
-- Tốc độ ghi (INSERT) chậm hơn khi có index