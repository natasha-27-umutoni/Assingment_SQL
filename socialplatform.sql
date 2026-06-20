-- ========================================
-- Social Platform Database
-- ========================================

-- 1. USERACCOUNTS TABLE
CREATE TABLE useraccounts(
                             user_id INT PRIMARY KEY,
                             name_s VARCHAR(50),
                             user_name VARCHAR(15) UNIQUE NOT NULL,
                             email VARCHAR(50) UNIQUE NOT NULL
);

-- 2. POST TABLE
CREATE TABLE post(
                     post_id INT PRIMARY KEY,
                     user_id INT NOT NULL,
                     content_user VARCHAR(200),
                     FOREIGN KEY (user_id) REFERENCES useraccounts(user_id)
);

-- 3. LIKES TABLE
CREATE TABLE likes(
                      like_id INT PRIMARY KEY,
                      user_id INT NOT NULL,
                      post_id INT NOT NULL,
                      FOREIGN KEY (user_id) REFERENCES useraccounts(user_id),
                      FOREIGN KEY (post_id) REFERENCES post(post_id)
);

-- ========================================
-- DATA INSERTS
-- ========================================

INSERT INTO useraccounts VALUES
                             (1001, 'natasha', 'natasha@', 'uwase@.com'),
                             (1002, 'divine', 'divine@', 'shiki@.com'),
                             (1003, 'diane', 'diane@', 'sugi@.com');

INSERT INTO post VALUES
                     (2001, 1001, 'food'),
                     (2002, 1003, 'sports'),
                     (2003, 1002, 'dance');

INSERT INTO likes VALUES
                      (1, 1001, 2003),
                      (2, 1002, 2003),
                      (3, 1003, 2003),
                      (4, 1001, 2002),
                      (5, 1002, 2002),
                      (6, 1003, 2002);

-- ========================================
-- QUERY: Count likes per post
-- ========================================

-- Simple version (only shows posts that have at least 1 like)
SELECT post_id, COUNT(*) AS total_likes
FROM likes
GROUP BY post_id;

-- Full version (shows ALL posts, including ones with 0 likes)
SELECT p.post_id, p.content_user, COUNT(l.like_id) AS total_likes
FROM post p
         LEFT JOIN likes l ON p.post_id = l.post_id
GROUP BY p.post_id, p.content_user;