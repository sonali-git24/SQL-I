-- File: hacker_news_analysis.sql

-- 1. Create a table to store Hacker News articles
CREATE TABLE hacker_news (
    news_id INT PRIMARY KEY,
    title VARCHAR(100),
    author VARCHAR(50),
    upvotes INT,
    comments INT,
    category VARCHAR(50)
);

-- 2. Insert sample data
INSERT INTO hacker_news (news_id, title, author, upvotes, comments, category) VALUES
(1, 'New AI Tool Released', 'Alice', 120, 15, 'Technology'),
(2, 'Top Programming Languages in 2025', 'Bob', 95, 10, 'Technology'),
(3, 'How to Secure Your Data', 'Charlie', 150, 20, 'Security'),
(4, 'Startup Success Stories', 'David', 80, 8, 'Business'),
(5, 'Cybersecurity Trends', 'Eve', 200, 25, 'Security'),
(6, 'Tech Conferences This Year', 'Frank', 70, 5, 'Technology');

-- 3. Fetch aggregate information to help Karan choose the best news
SELECT
    MAX(upvotes) AS highest_upvotes,
    MIN(upvotes) AS lowest_upvotes,
    AVG(upvotes) AS average_upvotes,
    SUM(comments) AS total_comments,
    COUNT(*) AS total_news_articles
FROM
    hacker_news;

-- 4. Filter top news: news with upvotes greater than 100
SELECT *
FROM hacker_news
WHERE upvotes > 100
ORDER BY upvotes DESC;

-- 5. Aggregate data per category
SELECT
    category,
    COUNT(news_id) AS num_articles,
    AVG(upvotes) AS avg_upvotes,
    SUM(comments) AS total_comments,
    MAX(upvotes) AS top_upvote
FROM
    hacker_news
GROUP BY
    category
ORDER BY
    top_upvote DESC;
