/*
脱敏规则：
盐值的定义：字符串进入时会指定一个固定的数值，定义为盐值，用于下列脱敏，每一次调用函数时都是同一个盐值
1、中英文常见符号：不进行替换；
2、大小写字母及数字：按照下列json对应映射表进行替换
3、其他字符：
	获取字符的Unicode编码值+指定的盐值，
	判断转换后的字符是否是UTF-8，是则输出转换后的字符，否则输出原字符
*/
CREATE FUNCTION `mask_str`(input_str VARCHAR(255)) RETURNS varchar(255) CHARSET utf8mb4
    DETERMINISTIC
    COMMENT '字符串脱敏'
BEGIN
    DECLARE i INT DEFAULT 1; -- 遍历下标
    DECLARE output_str VARCHAR(255) DEFAULT ''; -- 输出的字符串
    DECLARE current_char CHAR(1) DEFAULT ''; -- 当前下标的字符
		
	DECLARE mapping JSON DEFAULT 
		'{
			"A":"C", "a":"c",
			"B":"G", "b":"g",
			"C":"I", "c":"i",
			"D":"K", "d":"k",
			"E":"M", "e":"m", 
			"F":"O", "f":"o", 
			"G":"Q", "g":"q", 
			"H":"S", "h":"s", 
			"I":"U", "i":"u",
			"J":"W", "j":"w", 
			"K":"Y", "k":"y",
			"L":"A", "l":"a",
			"M":"B", "m":"b", 
			"N":"D", "n":"d", 
			"O":"E", "o":"e", 
			"P":"F", "p":"f", 
			"Q":"H", "q":"h", 
			"R":"J", "r":"j",
			"S":"L", "s":"l",
			"T":"N", "t":"n", 
			"U":"P", "u":"p",
			"V":"R", "v":"r",
			"W":"T", "w":"t", 
			"X":"V", "x":"v", 
			"Y":"X", "y":"x", 
			"Z":"Z", "z":"z",
			"0":"5",
			"1":"6",
			"2":"1",
			"3":"7",
			"4":"8",
			"5":"9",
			"6":"0",
			"7":"2",
			"8":"3",
			"9":"4" 
		}'; -- 映射表
		
	DECLARE salt_value INT DEFAULT 4; -- 盐值

    WHILE i <= CHAR_LENGTH(input_str) DO
				
        SET current_char = SUBSTRING(input_str, i, 1);
		
		-- 中英文符号不替换
		IF current_char REGEXP '[-`~!@#$%^&*()_=+\[{]}\\|;:\'",<.>/?]' 
			OR current_char REGEXP '[-·~！@#$%^&*（）=+【{】}、|；：‘’“”，《。》、？——]'
		THEN
			SET current_char = current_char;
					
        -- 字母、数字替换规则
		ELSEIF current_char REGEXP '[a-zA-Z0-9]' 
		THEN
			CASE WHEN JSON_UNQUOTE(JSON_EXTRACT(mapping, CONCAT('$."', current_char, '"'))) <> ''
			THEN 
				SET current_char = JSON_UNQUOTE(JSON_EXTRACT(mapping, CONCAT('$."', current_char, '"')));
			ELSE 
				SET current_char = current_char; -- 不变
			END CASE;	
			
		-- 其他替换规则（Unicode编码值+盐值，判断是否是UTF-8，是则转换，不是则不转换了）
		ELSE 
			CASE WHEN CONVERT(UNHEX(HEX(CONV(HEX(current_char),16,10)+salt_value)) USING utf8) 
				= UNHEX(HEX(CONV(HEX(current_char),16,10)+salt_value))
			THEN 
				SET current_char = UNHEX(HEX(CONV(HEX(current_char),16,10)+salt_value));
			ELSE 
				SET current_char = current_char; -- 不变
			END CASE;
        END IF;

        SET output_str = CONCAT(output_str, if(current_char = '',' ',current_char));
        SET i = i + 1;
    END WHILE;

RETURN output_str;
END