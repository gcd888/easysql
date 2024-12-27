SET @v_count = (SELECT IFNULL(COUNT(*),0) FROM 表名 WHERE 主键条件);
SET @execute_sql = IF(@v_count = 0,"insert into 表名(列名) values(列名);", "select '数据已存在.' AS Message");
PREPARE stmt FROM @execute_sql;
EXECUTE stmt;