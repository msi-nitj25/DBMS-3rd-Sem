USE startersql; 

CREATE TABLE user_log (
id INT AUTO_INCREMENT PRIMARY KEY,
user_id INT,
name VARCHAR(100),
created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO user_log (id,user_id,name) VALUES
(25124061,61,'msi');

SELECT * FROM user_log;