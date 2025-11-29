Q1,
MariaDB [db_lesson]> CREATE TABLE 部署 (
    -> department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    -> name VARCHAR(20) NOT NULL,
    -> created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    -> updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    -> );
MariaDB [db_lesson]> DESCRIBE 部署;

Q2,
MariaDB [db_lesson]> ALTER TABLE people ADD COLUMN departmant_id INT UNSIGNED AFTER email;
MariaDB [db_lesson]> DESCRIBE people;

Q3,
MariaDB [db_lesson]> INSERT INTO 部署(name)
    -> VALUES
    -> ('営業'),
    -> ('開発'),
    -> ('経理'),
    -> ('人事'),
    -> ('情報システム');

MariaDB [db_lesson]> SELECT * FROM 部署;
MariaDB [db_lesson]> ALTER TABLE people CHANGE COLUMN departmant_id department_id INT UNSIGNED ;
MariaDB [db_lesson]> DESCRIBE people;

MariaDB [db_lesson]> INSERT INTO people(name,email,department_id,age,gender)
    -> VALUES
    -> ('田口かなこ','taguchi@beyond-works.co.jp',5,20,2),
    -> ('高橋えり','takahashi@beyond-works.co.jp',4,30,2),
    -> ('山田いちろう','yamada@beyond-works.co.jp',1,40,1),
    -> ('谷口じろう','taniguchi@beyond-works.co.jp',1,45,1),
    -> ('加藤さや','kato@beyond-works.co.jp',3,26,2),
    -> ('柴田ゆう','shibata@beyond-works.co.jp',2,25,1),
    -> ('後藤けい','goto@beyond-works.co.jp',1,31,1),
    -> ('山口なる','yamaguchi@beyond-works.co.jp',2,35,2),
    -> ('月島あや','tukishima@beyond-works.co.jp',2,23,2),
    -> ('田島ごろう','tashima@beyond-works.co.jp',2,40,1);

MariaDB [db_lesson]> SELECT * FROM people;
MariaDB [db_lesson]> INSERT INTO reports(person_id,content)
    -> VALUES
    -> (7,'問い合わせが多数のため引き続き対応していく'),
    -> (16,'仕様変更の影響範囲が広く再確認した'),
    -> (15,'新機能Aの実装を行った'),
    -> (14,'コードレビュー対応に取り組んでいく'),
    -> (12,'既存画面のUI調整を行った'),
    -> (8,'年末調整の確認に取り組む'),
    -> (11,'支払予定一覧の作成を引き続き行う'),
    -> (9,'社内ミーティングにて案件進捗を共有を行う'),
    -> (10,'提案資料の内容を改善していく'),
    -> (13,'エンジニア同行の技術説明商談の予定');

Q4,
MariaDB [db_lesson]> SELECT * FROM people;
MariaDB [db_lesson]> UPDATE people SET department_id=4 WHERE person_id=1;
MariaDB [db_lesson]> UPDATE people SET department_id=5 WHERE person_id=2;
MariaDB [db_lesson]> UPDATE people SET department_id=2 WHERE person_id=3;
MariaDB [db_lesson]> UPDATE people SET department_id=1 WHERE person_id=4;
MariaDB [db_lesson]> UPDATE people SET department_id=3 WHERE person_id=6;

Q5,
MariaDB [db_lesson]> SELECT name,age FROM people WHERE gender=1 ORDER BY age DESC;

Q6,
SELECT
'name','email','age'
FROM
'people'
WHERE
'department_id=1'
ORDER BY
'created_at';
「peopleテーブルの中からdepartment_idカラムの値が「1」であるレコードを選び、
さらにname,email,ageの3つのカラムを取り出し、created_atのカラムを基準に
昇順で表示するようにした。」

Q7,
MariaDB [db_lesson]> SELECT * FROM people WHERE
    -> (age BETWEEN 20 AND 29 AND gender=2)
    -> OR
    -> (age BETWEEN 40 AND 49 AND gender=1);

Q8,
MariaDB [db_lesson]> SELECT age FROM people WHERE department_id=1 ORDER BY age ASC;

Q9,
MariaDB [db_lesson]> SELECT AVG(age) AS average_age FROM people WHERE gender=2 AND department_id=2;

Q10,
MariaDB [db_lesson]> SELECT people.name,reports.content,部署.name
    -> FROM people
    -> INNER JOIN reports ON people.person_id=reports.person_id
    -> INNER JOIN 部署 ON people.department_id=部署.department_id;

Q11,
MariaDB [db_lesson]> SELECT people.name,部署.name
    -> FROM people
    -> JOIN 部署 ON people.department_id=部署.department_id
    -> LEFT JOIN reports ON people.person_id=reports.person_id
    -> WHERE reports.person_id IS NULL;   
