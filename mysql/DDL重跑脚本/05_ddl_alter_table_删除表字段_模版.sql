SET @v_database = (SELECT DATABASE());
SET @v_count = (SELECT IFNULL(COUNT(*),0) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = @v_database AND TABLE_NAME = '表名' AND COLUMN_NAME = '字段名');
SET @execute_sql = IF(@v_count = 1,"删除表字段语句","SELECT '表名.字段名 已删除.' AS Message");
PREPARE stmt FROM @execute_sql;
EXECUTE stmt;