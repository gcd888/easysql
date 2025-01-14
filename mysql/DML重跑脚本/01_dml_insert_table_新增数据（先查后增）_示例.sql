SET @v_count = (SELECT IFNULL(COUNT(*),0) FROM po_policy WHERE seqno = '1');
SET @execute_sql = IF(@v_count = 0,"INSERT INTO po_policy(Seqno,ProNo,ProVer,PlcNo,BizSource,CustNo,TtlPrm,AddRate,InputDate,InputOpt) VALUES('1','812024000101',1,'110240001','01','2024810117000000001',1234.12,0.1000,'2024-12-26 14:10:55','T001');
", "select '数据已存在.' AS Message");
PREPARE stmt FROM @execute_sql;
EXECUTE stmt;