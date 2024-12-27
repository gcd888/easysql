SET @v_count = (SELECT IFNULL(COUNT(*),0) FROM po_policy WHERE seqno = '1');
SET @execute_sql = IF(@v_count = 1,"DELETE FROM po_policy WHERE seqno = '1';", "select '数据已删除.' AS Message");
PREPARE stmt FROM @execute_sql;
EXECUTE stmt;