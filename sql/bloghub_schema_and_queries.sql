-- BlogHub Database Assignment
-- Database: MySQL
-- Run this script in MySQL Workbench.

CREATE DATABASE IF NOT EXISTS bloghub_db;
USE bloghub_db;

-- Optional reset (uncomment only if you want to delete existing tables):
-- DROP TABLE IF EXISTS comments;
-- DROP TABLE IF EXISTS posts;
-- DROP TABLE IF EXISTS users;

CREATE TABLE IF NOT EXISTS users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS posts (
    post_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_posts_user
        FOREIGN KEY (user_id) REFERENCES users(user_id)
        ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS comments (
    comment_id INT AUTO_INCREMENT PRIMARY KEY,
    post_id INT NOT NULL,
    user_id INT NOT NULL,
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_comments_post
        FOREIGN KEY (post_id) REFERENCES posts(post_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_comments_user
        FOREIGN KEY (user_id) REFERENCES users(user_id)
        ON DELETE CASCADE
);

-- Sample data
INSERT INTO users (name, email, password_hash) VALUES
('Aarav Sharma', 'aarav@example.com', 'replace_with_secure_hash_1'),
('Priya Singh', 'priya@example.com', 'replace_with_secure_hash_2'),
('Rohan Verma', 'rohan@example.com', 'replace_with_secure_hash_3');

INSERT INTO posts (user_id, title, content) VALUES
(1, 'Getting Started with React', 'React is a JavaScript library for building user interfaces.'),
(1, 'Understanding REST APIs', 'REST APIs allow applications to communicate over HTTP.'),
(2, 'SQL vs MongoDB', 'SQL databases use relational tables; MongoDB uses documents.');

INSERT INTO comments (post_id, user_id, comment_text) VALUES
(1, 2, 'Great introduction to React!'),
(1, 3, 'This helped me understand components.'),
(2, 2, 'Can you share more API examples?'),
(3, 1, 'Useful comparison.');

-- READ: all users
SELECT * FROM users;

-- READ: all posts with their authors
SELECT
    p.post_id,
    p.title,
    p.content,
    u.name AS author,
    p.created_at
FROM posts p
JOIN users u ON p.user_id = u.user_id
ORDER BY p.created_at DESC;

-- READ: comments for one post, including commenter names
SELECT
    c.comment_id,
    c.comment_text,
    u.name AS commenter,
    c.created_at
FROM comments c
JOIN users u ON c.user_id = u.user_id
WHERE c.post_id = 1
ORDER BY c.created_at;

-- CREATE: add a new user
INSERT INTO users (name, email, password_hash)
VALUES ('Neha Gupta', 'neha@example.com', 'replace_with_secure_hash_4');

-- CREATE: add a post for user 1
INSERT INTO posts (user_id, title, content)
VALUES (1, 'CSS Grid Basics', 'CSS Grid helps build two-dimensional layouts.');

-- CREATE: add a comment to post 1 by user 2
INSERT INTO comments (post_id, user_id, comment_text)
VALUES (1, 2, 'Looking forward to the next article.');

-- UPDATE: edit a post title and content
UPDATE posts
SET title = 'React Fundamentals',
    content = 'Learn components, props, state, and hooks.'
WHERE post_id = 1;

-- UPDATE: edit a comment
UPDATE comments
SET comment_text = 'Excellent introduction to React!'
WHERE comment_id = 1;

-- DELETE: delete a comment
DELETE FROM comments
WHERE comment_id = 4;

-- DELETE: delete a post (its comments are removed by ON DELETE CASCADE)
-- DELETE FROM posts WHERE post_id = 3;

-- Aggregate: count posts per user
SELECT
    u.user_id,
    u.name,
    COUNT(p.post_id) AS total_posts
FROM users u
LEFT JOIN posts p ON p.user_id = u.user_id
GROUP BY u.user_id, u.name;

-- Aggregate: count comments per post
SELECT
    p.post_id,
    p.title,
    COUNT(c.comment_id) AS total_comments
FROM posts p
LEFT JOIN comments c ON c.post_id = p.post_id
GROUP BY p.post_id, p.title;
