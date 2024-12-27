SET @v_database = (SELECT DATABASE());
SET @v_count = (SELECT IFNULL(COUNT(*),0) FROM information_schema.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = @v_database AND TABLE_NAME = '表名' AND CONSTRAINT_NAME = 'PRIMARY');
SET @execute_sql = IF(@v_count = 0,"ALTER TABLE 表名 ADD PRIMARY KEY (字段列表)","SELECT '表名 PRIMARY KEY 已增加.' AS Message");
PREPARE stmt FROM @execute_sql;
EXECUTE stmt;