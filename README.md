# 🎬 MovieFlix: MySQL Database Project

A relational database for a movie streaming platform, covering user accounts, subscription plans, watchlists, reviews, and recommendation logic.

## 🛠 Tools Used
- MySQL 8
- MySQL Workbench

## 🗂 Database Design
The database contains **8 tables**:

| Table | Purpose |
|---|---|
| `users` | User accounts |
| `genre` | Movie genres |
| `movie` | Movie details (rating, language, premium flag) |
| `subscriptionplan` | Available subscription plans and pricing |
| `usersubscription` | Which user has which plan, with status and dates |
| `watchlist` | Movies saved by users |
| `review` | User ratings and comments |
| `movie_reaction` | Like / dislike on movies |

Foreign keys connect the tables (for example, `movie.genre_id` references `genre.id`).

## 🔍 Key Queries

| Feature | SQL Concept Used |
|---|---|
| Filter movies by genre | `JOIN` |
| Search movie by title | `LIKE` |
| Sort movies by rating | `ORDER BY` |
| Premium access check | `EXISTS` + date range with `CURDATE()` |
| Genre-based recommendation | Subquery, `IN`, `NOT IN` |
| Trending movies | Multi-column `ORDER BY` |
| Likes / dislikes count per movie | `LEFT JOIN`, `CASE WHEN`, `GROUP BY` |

## 💡 Problems & Solutions
- **Problem:** Premium movies should be available only to users with an active subscription.
  **Solution:** Used an `EXISTS` subquery that checks the subscription status and the current date.
- **Problem:** Recommendations should not repeat movies the user has already reviewed.
  **Solution:** Used a `NOT IN` subquery on the review table, and picked genres from the user's highly rated movies.
- **Problem:** One user should not react to the same movie twice.
  **Solution:** Added a `UNIQUE(user_id, movie_id)` constraint on the reaction table.

## ▶️ How to Run
1. Open MySQL Workbench.
2. Open `movieflix.sql`.
3. Run the full script (Ctrl + Shift + Enter).
4. The script creates the database, tables, sample data, and runs all queries.

## 👩‍💻 Author
**Simi Dubey**

Aspiring Data Analyst | SQL • Excel • Python • Power BI

📧 apna-asli-email@gmail.com

🔗 [GitHub](https://github.com/Analyst-Simi)
