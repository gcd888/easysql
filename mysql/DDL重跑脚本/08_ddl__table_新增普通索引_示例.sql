SET @v_database = (SELECT DATABASE());
SET @v_count = (SELECT IFNULL(COUNT(*),0) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = @v_database AND TABLE_NAME = 'po_policy' AND INDEX_NAME = 'idx_plcno');
SET @execute_sql = IF(@v_count = 0,"ALTER TABLE po_policy ADD INDEX idx_plcno(PlcNo) COMMENT '保单索引';","SELECT 'po_policy idx_plcno 已增加.' AS Message");
PREPARE stmt FROM @execute_sql;
EXECUTE stmt;