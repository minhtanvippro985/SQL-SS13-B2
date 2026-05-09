USE rikkeiclinicdb;


DELIMITER //
CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN 
IF OLD.status = 'Completed' THEN
	SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'KHONG DUOC PHEP THAO TAC TREN LICH KHAM NAY';
	END IF;
END // 
DELIMITER ;
DROP TRIGGER PreventStatusRevert;

SELECT * FROM Appointments;
UPDATE Appointments 
SET status = 'Pending'
WHERE appointment_id = 104;

-- nếu chúng ta dùng new , tức là khi đổi sang giá trị mới completed nó sẽ chặn không cho chúng ta thao tác 
-- nếu dùng OLD thì tức là nếu như giá trị CŨ là completed thì  nó sẽ không cho chúng ta thao tác thay đổi 