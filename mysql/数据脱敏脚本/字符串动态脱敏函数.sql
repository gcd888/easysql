/*
脱敏规则：
盐值的定义：字符串进入时会生成一个区间[0-5]的数值，定义为盐值，用于下列脱敏，每一次调用函数时都会生成一个盐值
1、中英文常见符号：不进行替换；
2、大写字母A-Z：
	大写字母A的ASCII值为65,大写字母Z的ASCII值为90,
	因此拿到字符的ASCII+上述生成的盐值，
	若结果值>90，则将该值-90+65，得到新的结果值，否则直接拿到结果值，
	最后将结果值转为对应字母；
3、小写字母a-z:
	小写字母a的ASCII值：97,小写字母z的ASCII值：122,
	因此拿到字符的ASCII+上述生成的盐值，
	若结果值>122，则将该值-122+97，得到新的结果值，否则直接拿到结果值，
	最后将结果值转为对应字母；
4、其他字符：
	获取字符的Unicode编码值+上述生成的盐值，
	判断转换后的字符是否是UTF-8，是则输出转换后的字符，否则输出原字符
*/

CREATE FUNCTION `mask_str_dynamic`(input_str VARCHAR(255)) RETURNS varchar(255) CHARSET utf8mb4
    DETERMINISTIC
    COMMENT '字符串动态脱敏'
BEGIN
	DECLARE i INT DEFAULT 1;-- 遍历下标
	DECLARE output_str VARCHAR(255) DEFAULT '';-- 输出的字符串
	DECLARE current_char CHAR(1) DEFAULT '';-- 当前下标的字符
	-- 产生[i,j]范围正整数：select round(rand()*(j-i+1)+i-0.5)
	DECLARE salt_value INT DEFAULT ROUND(RAND()*(5-1+1)+1-0.5);-- 区间[0-5]随机盐值
	
	
	WHILE i <= CHAR_LENGTH(input_str) DO
			
		SET current_char = SUBSTRING(input_str, i, 1);
		
			-- 中英文符号不替换
			IF current_char REGEXP '[-`~!@#$%^&*()_=+\[{]}\\|;:\'",<.>/?]' 
			  OR current_char REGEXP '[-·~！@#$%^&*（）=+【{】}、|；：‘’“”，《。》、？——]' 
			THEN
				SET current_char = current_char;
				
			-- 大写字母替换规则
			ELSEIF BINARY current_char BETWEEN 'A' AND 'Z' 
			THEN
				CASE WHEN ASCII(current_char)+ salt_value > 90 
				THEN
					SET current_char = CHAR(ASCII(current_char) + salt_value - 90 + 65);
				ELSE 
					SET current_char = CHAR(ASCII(current_char) + salt_value);
				END CASE;
			
			-- 小写字母替换规则			
			ELSEIF BINARY current_char BETWEEN 'a' AND 'z' 
			THEN
				CASE WHEN ASCII(current_char) + salt_value > 122 
				THEN SET current_char = CHAR(ASCII(current_char) + salt_value - 122 + 97);
				ELSE SET current_char = CHAR(ASCII(current_char) + salt_value);
				END CASE;
				
			-- 数字替换规则
			ELSEIF current_char BETWEEN '0' AND '9' 
			THEN
				CASE WHEN current_char + salt_value > 9 
				THEN 
					SET current_char = current_char + salt_value - 9;
				ELSE 
					SET current_char = current_char + salt_value;
				END CASE;
				
			-- 其他替换规则（Unicode编码值+随机盐值，判断是否是UTF-8，是则转换，不是则不转换了）
			ELSE
				CASE WHEN CONVERT(UNHEX(HEX(CONV(HEX(current_char), 16, 10) + salt_value)) USING utf8) 
				  = UNHEX(HEX(CONV(HEX(current_char), 16, 10) + salt_value)) 
				THEN
					SET current_char = UNHEX(HEX(CONV(HEX(current_char), 16, 10) + salt_value));
				ELSE 
					SET current_char = current_char;-- 不变
				END CASE;
			END IF;
						
			SET output_str = CONCAT(output_str,IF(current_char = '', ' ', current_char));
			SET i = i + 1;
		END WHILE;
	RETURN output_str;
END