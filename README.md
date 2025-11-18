# 📸 Instagram Clone Database

A comprehensive MySQL database schema and sample data for learning SQL queries on an Instagram-like social media platform.

## 🗂️ Database Structure

This project contains a complete social media database with the following tables:

### 👥 Users

- **`users`** - User profiles with usernames and creation timestamps

### 📷 Content

- **`photos`** - Photo uploads with URLs and ownership tracking
- **`comments`** - User comments on photos
- **`likes`** - Photo likes with user tracking
- **`tags`** - Hashtags for photo categorization
- **`photo_tags`** - Many-to-many relationship between photos and tags

### 🔗 Social Features

- **`follows`** - User following relationships with self-follow prevention

## 🚀 Getting Started

### Prerequisites

- MySQL 8.0 or higher
- MySQL client or workbench

### Setup Instructions

1. **Create and populate the database:**

   ```sql
   source db-setup.sql;
   source load-data.sql;
   ```

2. **Verify the setup:**
   ```sql
   USE ig_clone;
   SHOW TABLES;
   ```

## 📊 Sample Data

The database includes:

- **100 users** with realistic usernames and timestamps
- **257 photos** distributed across users
- **Thousands of likes** and **follows** relationships
- **Comments** and **tags** for comprehensive social interactions

## 🔍 Example Queries

The `queries.sql` file contains real-world SQL queries that solve common business questions:

### 🏆 Top Users & Analytics

```sql
-- Find the 5 oldest users (loyalty program)
SELECT * FROM users ORDER BY created_at LIMIT 5;
```

### 📈 Growth Analysis

```sql
-- Most popular signup day
SELECT DAYNAME(created_at) AS day_of_week,
       COUNT(*) AS num_of_registers
FROM users
GROUP BY day_of_week
ORDER BY num_of_registers DESC;
```

### 🎯 User Engagement

```sql
-- Find inactive users (never posted)
SELECT username AS inactive_users
FROM users
LEFT JOIN photos ON photos.user_id = users.id
WHERE photos.id IS NULL;
```

### 🏅 Contest Winners

```sql
-- Most liked photo for contests
SELECT username, photo_id, photos.image_url, COUNT(*) AS total_likes
FROM likes
JOIN photos ON photos.id = likes.photo_id
JOIN users ON users.id = photos.user_id
GROUP BY photo_id
ORDER BY total_likes DESC
LIMIT 1;
```

### 🤖 Bot Detection

```sql
-- Find potential bots (users who liked every photo)
SELECT user_id, COUNT(*) AS user_likes
FROM likes
GROUP BY user_id
HAVING user_likes = (SELECT COUNT(*) FROM photos);
```

## 📚 Learning Objectives

This project helps you practice:

- **SQL Fundamentals:** SELECT, JOIN, GROUP BY, ORDER BY
- **Aggregation Functions:** COUNT, AVG, SUM
- **Subqueries:** Nested queries and correlated subqueries
- **Data Analysis:** Business intelligence and user behavior analysis
- **Database Design:** Foreign keys, constraints, and relationships

## 🛠️ Files Overview

| File            | Description                                            |
| --------------- | ------------------------------------------------------ |
| `db-setup.sql`  | 🏗️ Database schema and table creation                  |
| `load-data.sql` | 📊 Sample data insertion (100 users, 257 photos, etc.) |
| `queries.sql`   | 🔍 Real-world SQL queries with business use cases      |
| `README.md`     | 📖 This documentation file                             |

## 💡 Query Categories

The included queries cover:

- **👑 User Rewards:** Finding top users for loyalty programs
- **📊 Analytics:** Sign-up patterns and user behavior
- **🎯 Marketing:** Identifying inactive users for re-engagement
- **🏆 Contests:** Finding popular content and winners
- **📈 Metrics:** Average posting frequency and engagement rates
- **🏷️ Content:** Most popular hashtags and trends
- **🚨 Security:** Bot detection and spam prevention

## 🎯 Practice Suggestions

Try creating your own queries for:

- Finding users with the most followers
- Identifying the most active commenters
- Calculating engagement rates per user
- Finding photos with no likes or comments
- Analyzing hashtag usage patterns

## 📝 Notes

- All timestamps use MySQL's `TIMESTAMP` type with `NOW()` defaults
- Foreign key constraints ensure data integrity
- The schema includes self-referential constraints (no self-following)
- Sample data spans from 2016-2017 for realistic historical analysis

---

_Happy querying! 🚀_
