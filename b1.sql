-- goi thu tuc de tai hien loi
CALL CancelAppointment(1);

-- giai thich:
-- thu tuc chi cap nhat status thanh 'Cancelled'
-- ma khong kiem tra trang thai hien tai
-- nen lich da 'Completed' van bi huy


-- PHAN B: SUA MA NGUON

-- xoa thu tuc cu
DROP PROCEDURE IF EXISTS CancelAppointment;


-- tao lai thu tuc da sua
DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    -- chi cho phep huy khi dang la Pending
    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id
      AND status = 'Pending';
END //

DELIMITER ;

-- KIEM TRA LAI

-- truong hop hop le 
CALL CancelAppointment(1);

-- truong hop khong hop le 
CALL CancelAppointment(2);

-- neu la Completed thi se khong bi cap nhat
