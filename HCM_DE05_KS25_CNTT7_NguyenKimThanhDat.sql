DROP DATABASE ESportsManagement;

CREATE DATABASE ESportsManagement;

USE ESportsManagement;

CREATE TABLE Team(
	team_id INT PRIMARY KEY AUTO_INCREMENT,
    team_name VARCHAR(100) NOT NULL,
    nation VARCHAR(100) NOT NULL,
    owner VARCHAR(100),
    yearOfEstablishment YEAR NOT NULL
);

CREATE TABLE Player(
	player_id INT PRIMARY KEY AUTO_INCREMENT,
    team_id INT NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    nickname VARCHAR(100) NOT NULL,
    playingPosition VARCHAR(100) NOT NULL,
    salary DECIMAL(12,0) NOT NULL,
    
    FOREIGN KEY (team_id) REFERENCES Team(team_id)
);

CREATE TABLE `Match`(
	match_id INT PRIMARY KEY AUTO_INCREMENT,
    startTime TIME NOT NULL,
	result VARCHAR(20) NOT NULL
);

CREATE TABLE Match_Statistic(
	match_statistic_id INT PRIMARY KEY AUTO_INCREMENT,
    match_id INT NOT NULL,
    player_id INT NOT NULL,
	kills VARCHAR(20) NOT NULL,
    deaths VARCHAR(20) NOT NULL,
    assists VARCHAR(20) NOT NULL,
    
    FOREIGN KEY (match_id) REFERENCES `Match`(match_id),
    FOREIGN KEY(player_id) REFERENCES Player(player_id)
    
);

ALTER TABLE `Match`
ADD GiaiThuong INT;

ALTER TABLE Team
CHANGE nation Khu_Vuc VARCHAR(100) NOT NULL;

DROP TABLE Match_Statistic;
DROP TABLE `Match`;

INSERT INTO Team(team_name,Khu_Vuc,owner,yearOfEstablishment)
VALUES
('Team A' , 'Hàn Quốc' , 'A' , '1999'),
('Team B' , 'Nhật Bản' , 'B' , '1990'),
('Team C' , 'Trung Quốc' , 'C' , '2000'),
('Team D' , 'Việt Nam' , 'D' , '1999'),
('Team E' , 'Thái Lan' , 'E' , '2005'),
('Team F' , 'Ấn Độ' , 'F' , 1997);


INSERT INTO Player(team_id,full_name,nickname,playingPosition,salary)
VALUES
(1, 'Nguyễn Văn A' , 'Anh_A' , 'ADC' , 50000000),
(2, 'Trần Thị B' , 'Chị_B' , 'Support' , 80000000),
(3, 'Lê Văn C' , 'Anh_C' , 'Mid' , 20000000),
(4, 'Nguyễn Kim Thành Đạt' , 'PalZik' , 'Jungle' , 100000000),
(5, 'Phạm Thị D' , 'Chị_D' , 'Baron' , 40000000),
(6, 'Nguyễn Ngọc E' , 'Chị_E' , 'Support' , 60000000);

INSERT INTO `Match`(startTime,result)
VALUES
('18:00:00', '3-0'),
('17:00:00', '1-2'),
('18:00:00', '2-1'),
('19:00:00', '2-1'),
('21:00:00', '3-0');

INSERT INTO Match_Statistic(match_id,player_id,kills,deaths,assists)
VALUES
(1,1,10,2,5),
(1,2,2,7,15),
(2,3,6,2,8),
(2,4,4,1,9),
(3,5,10,2,3),
(3,6,0,3,8);

SET SQL_SAFE_UPDATES = 0;

UPDATE Player
SET salary = salary * 1.2
WHERE playingPosition = 'Jungle';

DELETE FROM Team
WHERE owner IS NULL;

SELECT * FROM Player
WHERE salary BETWEEN 50000000 AND 150000000;

SELECT * FROM Match_Statistic
WHERE match_id = 7;

SELECT full_name, playingPosition FROM Player
WHERE team_id = (SELECT team_id FROM Team
				 WHERE Khu_Vuc = 'Việt Nam');