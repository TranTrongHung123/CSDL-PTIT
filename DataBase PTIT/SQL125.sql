UPDATE SinhVien
SET TrangThai = 
    CASE 
        WHEN DiemTB >= 5.0 THEN N'Đạt'
        ELSE N'Không đạt'
    END;