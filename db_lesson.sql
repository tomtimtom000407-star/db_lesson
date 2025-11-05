-- DBlesson
-- Q1
 CREATE TABLE departments (
     department_id INT unsigned AUTO_INCREMENT PRIMARY KEY NOT NULL,
     name VARCHAR(20) NOT NULL,
     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NULL,
     updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP NULL
     );

-- Q2
ALTER TABLE people ADD department_id INT unsigned NULL AFTER email;

-- Q3 
INSERT INTO departments (department_id,name) VALUES
(1,‘営業’),
(2,‘開発’),
(3,‘経理’),
(4,‘人事’),
(5,‘情報システム’)；

-- Q3 
INSERT INTO people (name, email, age, gender,department_id)
    VALUES
    ('齋藤ももか', 'saitou@gizumo.jp', 20, 2,1),
    ('粉川しょうこ', 'kokawa@gizumo.jp', 30, 2,1),
    ('中川ともか', 'nakagawa@gizumo.jp', 40, 2,1),
    ('城谷さや', 'sirotani@gizumo.co.jp', 18, 2,2),
    ('平岡みのり', 'hitakawa@gizumo.co.jp', 35, 2,2),
    ('大野りお', 'oono@gizumo.jp', 22, 2,2),
    ('川口まゆ', 'kawaguti@gizumo.jp', 57, 2,2),
    ('竹内りつき', 'takeuti@gizumo.jp', 20, 1,3),
    ('名村かすみ', 'namura@gizumo.jp', 20, 2,4),
    ('渕辺さやか', 'futibe@gizumo.co.jp', 47, 2,5);

-- Q3 
INSERT INTO reports (person_id,content) 
　　VALUES
    (7,'今日の天気は晴れのち曇り'),
    (8,'今日の天気は曇りのち晴れ'),
    (9,'今日の天気は雪が降り続けた'),
    (10,'今日の天気は雨が降り続けた'),
    (11,'今日の天気はヒョウが降り続けた'),
    (12,'今日の天気は風が強く吹いていた'),
    (13,'今日の天気は雨のち曇り'),
    (14,'今日に天気は晴れのち雨'),
    (15,'今日の天気は晴れのち雪'),
    (16,'今日に天気は曇りのち雪');

-- Q4
UPDATE people SET department_id = 1 WHERE person_id = 1;
UPDATE people SET department_id = 2 WHERE person_id = 2;
UPDATE people SET department_id = 3 WHERE person_id = 3;
UPDATE people SET department_id = 4 WHERE person_id = 4;
UPDATE people SET department_id = 1 WHERE person_id = 5;
UPDATE people SET department_id = 3 WHERE person_id = 6;

-- Q5
SELECT name , age FROM people WHERE gender = 1 ORDER BY age DESC;

-- Q6
   -- テーブルpeople の中から
   -- レコードを作成した日時の順（`created_at`）で
   -- `department_id` = 1の条件を満たしたレコードのカラムname,email,ageを取得する

-- Q7
SELECT name FROM people WHERE (age BETWEEN 20 AND 29 AND gender = 2) OR (age BETWEEN 40 AND 49 AND gender = 1);

-- Q8
SELECT * FROM people WHERE department_id = 1 ORDER BY age ASC;

-- Q9
SELECT AVG(age) AS average_age FROM people WHERE department_id = 2 ;

-- Q10
SELECT departments.name  FROM people INNER JOIN departments ON people.department_id = departments.department_id ; SELECT people.name FROM people INNER JOIN reports ON people.person_id = reports.person_id; SELECT reports.content FROM reports;


-- Q11
SELECT name FROM people LEFT OUTER JOIN reports USING (person_id) WHERE report_id IS NULL;

