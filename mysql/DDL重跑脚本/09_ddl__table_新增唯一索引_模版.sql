SET @v_database = (SELECT DATABASE());
SET @v_count = (SELECT IFNULL(COUNT(*),0) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = @v_database AND TABLE_NAME = '表名' AND INDEX_NAME = '索引名');
SET @execute_sql = IF(@v_count = 0,"ALTER TABLE 表名 ADD UNIQUE INDEX 索引名(字段名)","SELECT '表名 索引名 已增加.' AS Message");
PREPARE stmt FROM @execute_sql;
EXECUTE stmt;