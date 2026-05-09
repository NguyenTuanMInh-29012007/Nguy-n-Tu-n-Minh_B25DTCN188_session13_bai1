use RikkeiClinicDB;

DROP Trigger IF EXISTS PreventPastAppointments ;

DELIMITER //
CREATE TRIGGER  PreventPastAppointments
BEFORE UPDATE ON appointments
FOR EACH ROW
BEGIN
	IF NEW.appointment_date < NOW() THEN 
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Lỗi: không thể đặt lịch khám vào thời điểm trong quá khứ!';
	END IF;
END //
DELIMITER ;


-- Bởi vì nếu sử dụng OLD.appointment_date là giá trị cũ , trước khi gửi là giá trị đã có sẵn trong bảng
-- còn phải dùng NEW.appointment_date vì nó sẽ lấy dữ liệu mới phù hợp với bài tập là tiêps tân sẽ nhập sửa đổi lịch khám mới cho bệnh nhân
