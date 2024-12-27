CREATE TABLE IF NOT EXISTS po_policy (
	Seqno varchar(32) NOT NULL COMMENT '序列号',
	ProNo varchar(20) NOT NULL COMMENT '建议书编号',
	ProVer int NOT NULL COMMENT '建议书版本号',
	PlcNo varchar(30) NOT NULL COMMENT '保单号',
	BizSource char(2) DEFAULT NULL COMMENT '业务性质dm_BizSource',
	CustNo varchar(30) DEFAULT NULL COMMENT '公司名称',
	TtlPrm decimal(16,2) DEFAULT NULL COMMENT '总保费',
	AddRate decimal(12,4) DEFAULT NULL COMMENT '加费比率',
	InputDate datetime DEFAULT NULL COMMENT '录单时间',
	LoadDate datetime DEFAULT NULL COMMENT '导名单时间',
	PRIMARY KEY (Seqno)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '保单基本表'; 
