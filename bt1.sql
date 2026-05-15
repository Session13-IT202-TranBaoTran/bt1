-- Cau lenh ban dau
UPDATE Appointments
SET appointment_date = '2025-01-10 08:00:00'
WHERE appointment_id = 104;
-- Giải thích lỗi:
-- OLD.appointment_date là giá trị ngày khám cũ đang tồn tại trước khi UPDATE.
-- NEW.appointment_date là giá trị ngày khám mới sau khi UPDATE.
-- Trigger cũ đã so sánh OLD.appointment_date với NOW(), nên nếu lịch cũ vốn ở tương lai thì điều kiện luôn hợp lệ. Trong khi đó, giá trị cần kiểm tra thực sự phải là NEW.appointment_date vì đây mới là dữ liệu sắp được ghi vào database.

-- code da sua 
DROP TRIGGER IF EXISTS PreventPastAppointments;
DELIMITER //

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF NEW.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Appointment date must be in the future';
    END IF;
END //

DELIMITER ;
 