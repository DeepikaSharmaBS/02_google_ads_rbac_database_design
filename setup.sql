SHOW TABLES;
SELECT * FROM google_ads;
DESCRIBE google_ads;
SELECT COUNT(*) FROM google_ads;
SELECT * FROM google_ads LIMIT 5;
ALTER TABLE google_ads
MODIFY COLUMN date DATE;
DESCRIBE google_ads;
SET SQL_SAFE_UPDATES = 0;
ALTER TABLE google_ads
ADD COLUMN id INT AUTO_INCREMENT PRIMARY KEY;
CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100) UNIQUE
);

CREATE TABLE roles (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL
);

INSERT INTO roles (name)
VALUES ('admin'), ('moderator'), ('member'), ('organizer');

CREATE TABLE pages (
  id INT AUTO_INCREMENT PRIMARY KEY,
  page_name VARCHAR(255) UNIQUE
);

CREATE TABLE scopes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  type ENUM('platform','group','event','page') NOT NULL,
  reference_id INT,
  UNIQUE(type, reference_id)
);
INSERT INTO pages (page_name)
SELECT DISTINCT campaign_name
FROM google_ads
WHERE campaign_name IS NOT NULL;
INSERT INTO scopes (type, reference_id)
SELECT 'page', id
FROM pages;
SELECT COUNT(*) FROM pages;
INSERT INTO pages (page_name)
SELECT DISTINCT campaign_name
FROM google_ads;
SELECT COUNT(*) FROM pages;
INSERT INTO scopes (type, reference_id)
SELECT 'page', id
FROM pages;
ALTER TABLE google_ads
ADD COLUMN scope_id INT,
ADD FOREIGN KEY (scope_id) REFERENCES scopes(id);
UPDATE google_ads ga
JOIN pages p
  ON ga.campaign_name = p.page_name
JOIN scopes s
  ON s.type = 'page' AND s.reference_id = p.id
SET ga.scope_id = s.id;
CREATE TABLE user_role_assignments (
  user_id INT,
  role_id INT,
  scope_id INT,
  PRIMARY KEY (user_id, role_id, scope_id),
  FOREIGN KEY (user_id) REFERENCES users(id),
  FOREIGN KEY (role_id) REFERENCES roles(id),
  FOREIGN KEY (scope_id) REFERENCES scopes(id)
);
SELECT COUNT(*) AS unmapped_rows
FROM google_ads
WHERE scope_id IS NULL;
SELECT campaign_name, scope_id
FROM google_ads
LIMIT 20;
DESCRIBE ROLES;
SELECT 
  u.username,
  r.name AS role_name,
  p.page_name
FROM user_role_assignments ura
JOIN users u  ON ura.user_id = u.id
JOIN roles r  ON ura.role_id = r.id
JOIN scopes s ON ura.scope_id = s.id
JOIN pages p  ON s.reference_id = p.id
WHERE u.id = 1;












