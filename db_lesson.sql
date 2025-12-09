Q1
CREATE TABLE `departments`(
  department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name varchar(20),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

Q2
ALTER TABLE people
ADD COLUMN department_id INT UNSIGNED;

Q3
テーブルの状態が整ったので、続いてレコードを作成していきましょう。
departments、people、reportsテーブルに以下の条件を満たすようなレコードを挿入してください。
営業、開発、経理、人事、情報システム
10人分のレコードを追加する
人数比率は営業3人、開発4人、経理1人、人事1人、情報システム1人
10件の日報を追加する
日報は誰に紐付けてもいいが、存在しないperson_idとは紐付けない
日報の文字数は最低10文字で、同じ日報を作成しない
INSERT INTO departments (department_id, name)
VALUES
(1, '営業'),
(2, '開発'),
(3, '経理'),
(4, '人事'),
(5, '情報システム');

INSERT INTO people (name, email, age, gender, department_id) VALUES
('佐藤太郎', 'taro.tanaka@example.com', 30, 1, 1),
('鈴木花子', 'hanako.sato@example.com', 28, 2, 1),
('田中健一', 'jiro.suzuki@example.com', 35, 1, 1),

('山本大介', 'tsubasa.takahashi@example.com', 27, 1, 2),
('小林真由', 'misaki.ito@example.com', 32, 2, 2),
('加藤修平', 'ken.watanabe@example.com', 29, 1, 2),
('中村遥',   'mayu.nakamura@example.com', 26, 2, 2),

('渡辺美咲', 'masaki.kobayashi@example.com', 41, 1, 3),

('高橋亮',   'yuki.yamamoto@example.com', 33, 2, 4),

('伊藤智也', 'daichi.kato@example.com', 37, 1, 5);

INSERT INTO reports (person_id, content) VALUES
(1,  '本日は新規顧客への提案資料を作成しました。'),
(2,  '問い合わせ対応と営業進捗の確認を行いました。'),
(3,  '既存顧客へのフォローコールを実施しました。'),

(4,  '開発中機能のコードレビューを担当しました。'),
(5,  'APIの改善案を検討し、チームで議論しました。'),
(6,  'テストケース追加とバグ修正を行いました。'),
(7,  '新規機能の設計ドキュメントを作成しました。'),

(8,  '月次決算に向けて必要データを整理しました。'),
(9,  '採用候補者への面接準備を進めました。'),
(10, '社内ネットワーク設定の見直し作業を実施しました。');

Q4
UPDATE people
SET department_id = 1
WHERE department_id IS NULL;

Q5
SELECT name, age
FROM people
WHERE gender = 1
ORDER BY age DESC;

Q6
このSQL文は、people テーブルの中から
department_id カラムの値が 1 のレコードだけを取り出し、
そのレコードの中にある name カラム・email カラム・age カラムの情報を取得します。
さらに、取り出したレコードを created_at カラムを基準に並び替えて表示します。

Q7
SELECT name
FROM people
WHERE (gender = 2 AND age BETWEEN 20 AND 29)
OR (gender = 1 AND age BETWEEN 40 AND 49);

Q8
SELECT p.name, p.age
FROM people AS p
JOIN departments AS d
ON p.department_id = d.department_id
WHERE d.name = '営業'
ORDER BY p.age ASC;

Q9
SELECT AVG(p.age) AS average_age
FROM people AS p
JOIN departments AS d
  ON p.department_id = d.department_id
WHERE d.name = '開発'
  AND p.gender = 2;

Q10
SELECT 
    p.name,
    d.name AS department_name,
    r.content AS report_content
FROM reports AS r
JOIN people AS p
  ON r.person_id = p.person_id
JOIN departments AS d
  ON p.department_id = d.department_id;

Q11
SELECT p.name
FROM people AS p
LEFT JOIN reports AS r
  ON p.person_id = r.person_id
WHERE r.report_id IS NULL;