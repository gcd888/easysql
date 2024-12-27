SET @v_database = (SELECT DATABASE());
SET @v_count = (SELECT IFNULL(COUNT(*),0) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = @v_database AND TABLE_NAME = 'po_policy' AND COLUMN_NAME = 'LoadDate');
SET @execute_sql = IF(@v_count = 1,"ALTER TABLE po_policy DROP COLUMN LoadDate;","SELECT 'po_policy.LoadDate 已删除.' AS Message");
PREPARE stmt FROM @execute_sql;
EXECUTE stmt;