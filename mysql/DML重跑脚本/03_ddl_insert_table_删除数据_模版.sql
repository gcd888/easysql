SET @v_count = (SELECT IFNULL(COUNT(*),0) FROM 表名 WHERE 主键条件);
SET @execute_sql = IF(@v_count = 1,"DELETE FROM 表名 WHERE 主键条件;", "select '数据已删除.' AS Message");
PREPARE stmt FROM @execute_sql;
EXECUTE stmt;