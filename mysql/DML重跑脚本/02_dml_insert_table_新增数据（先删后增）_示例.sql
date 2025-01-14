DELETE FROM po_policy WHERE seqno = '1';
INSERT INTO po_policy(Seqno,ProNo,ProVer,PlcNo,BizSource,CustNo,TtlPrm,AddRate,InputDate,InputOpt) 
VALUES('1','812024000101',1,'110240001','01','2024810117000000001',1234.12,0.1000,'2024-12-26 14:10:55','T001');