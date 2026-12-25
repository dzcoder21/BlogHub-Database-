# BlogHub Database – SQL & MongoDB Assignment

A database design for a blog platform with three entities: users, posts, and comments.

## Deliverables
- `sql/bloghub_schema_and_queries.sql`: MySQL schema, sample records, and example SQL queries.
- `mongodb/bloghub_queries.js`: MongoDB collection setup, sample documents, and CRUD/lookup examples.
- `schema/bloghub_er_diagram.png`: Entity Relationship (ER) diagram.
- `schema/bloghub_er_diagram.mmd`: Mermaid ER diagram source.

## SQL setup (MySQL)
1. Open MySQL Workbench.
2. Open `sql/bloghub_schema_and_queries.sql`.
3. Run the script. It creates and selects `bloghub_db`, creates tables, inserts sample data, and provides example queries.
4. The script uses `CREATE DATABASE IF NOT EXISTS`. If you rerun the sample inserts, duplicate emails may cause a unique-key error; clear sample data first or skip the INSERT section.

## MongoDB setup
1. Open MongoDB Shell (`mongosh`) or MongoDB Compass.
2. Open `mongodb/bloghub_queries.js`.
3. Run the commands in order. The script uses database `bloghub_db`.
4. MongoDB documents use references (`userId`, `postId`) to model the same relationships as the SQL schema.

## Relationships
- One user can create many posts (users 1-to-many posts).
- One user can write many comments (users 1-to-many comments).
- One post can have many comments (posts 1-to-many comments).

## Important notes
- `password_hash` is a placeholder for a securely generated password hash. Never store plain-text passwords.
- SQL foreign keys enforce referential integrity.
- MongoDB references are application-managed; MongoDB does not automatically enforce foreign-key constraints.
- SQL and MongoDB examples are separate alternatives, not databases that must be connected together.
