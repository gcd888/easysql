SET @v_database = (SELECT DATABASE());
SET @v_count = (SELECT IFNULL(COUNT(*),0) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = @v_database AND TABLE_NAME = 'po_policy' AND COLUMN_NAME = 'InputOpt');
SET @execute_sql = IF(@v_count = 1,"ALTER TABLE po_policy MODIFY COLUMN InputOpt varchar(100) DEFAULT NULL COMMENT '录单人员';","SELECT 'po_policy.InputOpt 不存在.' AS Message");
PREPARE stmt FROM @execute_sql;
EXECUTE stmt;