SET @v_database = (SELECT DATABASE());
SET @v_count = (SELECT IFNULL(COUNT(*),0) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = @v_database AND TABLE_NAME = 'po_policy' AND COLUMN_NAME = 'InputOpt');
SET @execute_sql = IF(@v_count = 0,"ALTER TABLE po_policy ADD COLUMN InputOpt varchar(30) NULL COMMENT '录单人员';","SELECT 'po_policy.InputOpt 已增加.' AS Message");
PREPARE stmt FROM @execute_sql;
EXECUTE stmt;