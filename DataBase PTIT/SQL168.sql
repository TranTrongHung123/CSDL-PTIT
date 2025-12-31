SELECT (nv.honv + ' ' + nv.tenlot + ' ' + nv.tennv) AS 'Nhân viên tham gia trên 2 đề án ở TP.HCM'
FROM PHANCONG pc
JOIN NHANVIEN nv
ON pc.MA_NVIEN = nv.MANV
JOIN DEAN de 
ON pc.MADA = de.MADA
GROUP BY nv.honv, nv.tenlot, nv.tennv
HAVING SUM(CASE WHEN de.DDIEM_DA = 'TP.HCM' THEN 1 ELSE 0 END) >= 2;