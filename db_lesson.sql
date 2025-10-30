 CREATE TABLE departments (
     department_id INT unsigned AUTO_INCREMENT PRIMARY KEY NOT NULL,
     name VARCHAR(20) NOT NULL,
     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NULL,
     updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP NULL
     );

SQLカラム追加 場所指定
ALTER TABLE people ADD department_id INT unsigned NULL AFTER email;

ALTER TABLE テーブル名 ADD 新規カラム名 型情報 AFTER 既存カラム名;
ALTER TABLE テーブル名 ADD 新規カラム名 型情報 FIRST;

SELECT * FROM people;




departments
レコードの追加
INSERT INTO people (name, email, age, gender) VALUES ('鈴木たかし', 'suzuki@gizumo.jp', 20, 1);
一つにまとめると、、、、
 INSERT INTO teachers (id, name, address, age) VALUES
(4, ‘テツヒコ’, ‘東京都’, 30),
(5, ‘ヒロシ’, ‘神奈川県’, 25),
(6, ‘ユウタ’, ‘千葉県’, 27);

INSERT INTO departments (department_id,name) VALUES
(1,‘営業’),
(2,‘開発’),
(3,‘経理’),
(4,‘人事’),
(5,‘情報システム’)；






INSERT INTO people (name, email, age, gender,department_id)
    -> VALUES
       ('齋藤ももか', 'saitou@gizumo.jp', 20, 2,1),
    -> ('粉川しょうこ', 'kokawa@gizumo.jp', 30, 2,1),
    -> ('中川ともか', 'nakagawa@gizumo.jp', 40, 2,1),
    -> ('城谷さや', 'sirotani@gizumo.co.jp', 18, 2,2),
    -> ('平岡みのり', 'hitakawa@gizumo.co.jp', 35, 2,2),
       ('大野りお', 'oono@gizumo.jp', 22, 2,2),
    -> ('川口まゆ', 'kawaguti@gizumo.jp', 57, 2,2),
       ('竹内りつき', 'takeuti@gizumo.jp', 20, 1,3),
    - >('名村かすみ', 'namura@gizumo.jp', 20, 2,4),
    -> ('渕辺さやか', 'futibe@gizumo.co.jp', 47, 2,5);


結合条件
SELECT カラム名 FROM テーブルA INNER JOIN テーブルB ON 結合条件
SELECT student.name,sport_club.sport FROM student INNER JOIN sport_club ON student.club_id = sport_club.id;

SELECT person_id FROM people INNER JOIN reports ON people.person_id = reports.person_id; 
    日報
    7,今日の天気は晴れのち曇り
    8,今日の天気は曇りのち晴れ
    9,今日の天気は雪が降り続けた
    10,今日の天気は雨が降り続けた
    11,今日の天気はヒョウが降り続けた
    12,今日の天気は風が強く吹いていた
    13,今日の天気は雨のち曇り
    14,今日に天気は晴れのち雨
    15,今日の天気は晴れのち雪
    16,今日に天気は曇りのち雪

  内部結合のコード
    SELECT people.person_id, reports.person_id
FROM people
INNER JOIN reports
ON people.person_id = reports.person_id;
日報はどのように紐づけるか,,,,,,,これか？？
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

peopleのdepartmeny_idの振り分け
UPDATE people SET email = 'hayasaka@gizumo.jp' WHERE person_id = 5;
UPDATE people SET department_id = 1 WHERE person_id = 1;
UPDATE people SET department_id = 2 WHERE person_id = 2;
UPDATE people SET department_id = 3 WHERE person_id = 3;
UPDATE people SET department_id = 4 WHERE person_id = 4;
UPDATE people SET department_id = 1 WHERE person_id = 5;
UPDATE people SET department_id = 3 WHERE person_id = 6;

年齢の降順で男性の名前と年齢を取得
降順に並び替えのコード
SELECT * FROM people ORDER BY age DESC;

複数条件に一致するレコードの取得
SELECT name , age FROM people WHERE gender = 1 ORDER BY age DESC;
→WHERE gender = 1　条件（条件が複数だった場合で加える際はANDを使用する）
→ORDER BY age DESC; 条件ではなく並べ方の方法



SELECT
  `name`, `email`, `age`
FROM
  `people`
WHERE
  `department_id` = 1
ORDER BY
  `created_at`;
  →テーブル`people`のカラム`name`, `email`, `age`の中から レコード`department_id` = 1が日報を作成した順番で表示する（ `created_at`）

  営業部に所属する人だけを年齢の昇順で取得
  SELECT * FROM people WHERE department_id = 1 ORDER BY age ASC;

  開発部に所属している女性の平均年齢を取得
  SELECT AVG(age) AS average_age FROM people GROUP BY gender;
   SELECT AVG(age) AS average_age FROM people WHERE department_id = 2 ;
→SELECT AVG(age) FROM　AVGは平均値を取得するもの（）は必須
→SELECT AVG(age) AS average_age FROM～　は AS average_ageと入力することで average_ageと表示される


名前と部署名とその人が提出した日報の内容を同時に取得
日報を提出していない人は含めない
SELECT name ,  department_id , created_at FROM people WHERE name IS NOT NULL AND department_id IS NOT NULL AND created_at IS NOT NULL;
→ カラム名　IS NOT NULL　必ず主語（カラム名）＋述語（例：IS NOT NULL）で記載する
☆日報を提出していない人は含めない　だけ主語＋述語にするとエラーが出る
☆SELECT * FROM people   ＊にしていると表示したいカラムだけを表示できないので必ず指定する


日報を一つも提出していない人の名前一覧を取得
SELECT name FROM people LEFT OUTER JOIN reports USING (person_id) WHERE report_id IS NULL;

SELECT * FROM people INNER JOIN reports ON people.person_id = reports.person_id;
SELECT * FROM people LEFT OUTER JOIN reports USING (person_id);

→USING　紐づけという意味合い
☆テーブルを結合してから
→WHERE　条件


表示したい場合は、構文
設定したい場合は、データ型

SELECT
UPDATE
DESC

追加
表示
削除
更新
の基本覚える