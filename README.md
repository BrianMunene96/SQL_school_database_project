# # Nairobi Academy - School Database Project

A PostgreSQL project built as part of an Introduction to SQL assignment. The goal was to design and build a working school database from scratch, populate it with real data, and write queries to answer meaningful business questions.

---

## Project Overview

This project simulates the work of a database administrator setting up a student records system for Nairobi Academy, a secondary school in Nairobi. It covers the full lifecycle of working with a relational database: defining structure, inserting data, correcting records, and querying for insights.

---

## Database Schema

The database uses a single schema called `nairobi_academy` containing three related tables.

```
nairobi_academy
├── students       - Enrolled students and their details
├── subjects       - Subjects offered at the school
└── exam_results   - Each student's result per subject
```

### students

| Column | Type | Constraints |
|--------|------|-------------|
| student_id | INT | PRIMARY KEY |
| first_name | VARCHAR(50) | NOT NULL |
| last_name | VARCHAR(50) | NOT NULL |
| gender | VARCHAR(1) | |
| date_of_birth | DATE | |
| class | VARCHAR(10) | |
| city | VARCHAR(50) | |

### subjects

| Column | Type | Constraints |
|--------|------|-------------|
| subject_id | INT | PRIMARY KEY |
| subject_name | VARCHAR(100) | NOT NULL, UNIQUE |
| department | VARCHAR(50) | |
| teacher_name | VARCHAR(100) | |
| credit_hours | INT | |

### exam_results

| Column | Type | Constraints |
|--------|------|-------------|
| result_id | INT | PRIMARY KEY |
| student_id | INT | NOT NULL |
| subject_id | INT | NOT NULL |
| marks | INT | NOT NULL |
| exam_date | DATE | |
| grade | VARCHAR(2) | |

---

## What the Project Covers

**DDL - Data Definition Language**
- Creating a schema and setting the search path
- Creating tables with appropriate data types and constraints
- Using `ALTER TABLE` to add, rename, and drop columns

**DML - Data Manipulation Language**
- Inserting multiple rows in a single statement
- Updating specific records using `WHERE`
- Deleting records safely

**Querying and Filtering**
- Basic `SELECT` with `WHERE` conditions
- `AND` / `OR` for compound conditions
- `BETWEEN` for range queries on numbers and dates
- `IN` and `NOT IN` for membership checks
- `LIKE` for pattern matching on text
- `COUNT` for aggregating results

**CASE WHEN**
- Labeling exam results with performance categories (Distinction, Merit, Pass, Fail)
- Classifying students as Senior or Junior based on their class

---

## Getting Started

### Requirements

- PostgreSQL 13 or higher
- pgAdmin, DBeaver, or any PostgreSQL client

### Running the Script

1. Clone the repository:

```bash
git clone https://github.com/BrianMunene96/SQL_school_database_project.git
cd SQL_school_database_project
```

2. Open your PostgreSQL client and connect to your database.

3. Run the script:

```bash
psql -U your_username -d your_database -f nairobi_academy.sql
```

Or open `nairobi_academy.sql` in pgAdmin and execute it.

The script will:
- Create the `nairobi_academy` schema
- Create all three tables
- Insert all sample data
- Run a series of queries demonstrating filtering, counting, and CASE WHEN logic

---

## Sample Queries

**Find all Form 4 students:**
```sql
SELECT * FROM students
WHERE class = 'Form 4';
```

**Label exam results by performance:**
```sql
SELECT
    result_id,
    marks,
    CASE
        WHEN marks >= 80 THEN 'Distinction'
        WHEN marks >= 60 THEN 'Merit'
        WHEN marks >= 40 THEN 'Pass'
        ELSE 'Fail'
    END AS performance
FROM exam_results;
```

**Students from Nairobi, Mombasa, or Kisumu:**
```sql
SELECT * FROM students
WHERE city IN ('Nairobi', 'Mombasa', 'Kisumu');
```

---

## Project Files

```
SQL-projects/
└── assignment/
    ├── assignment.sql    - Full SQL script
    ├── article.md        - Written article covering DDL, DML, filtering, and CASE WHEN
    └── README.md         - This file
```

---

## Article

An article covering the concepts used in this project is also published on dev.to and includes code snippets from this project

 [[Introduction to databases with SQL](https://dev.to/brian_muriithi/introduction-to-databases-with-sql-30h7)]

---

## Author

Brian Muriithi

Built as part of the Introduction to SQL curriculum at LuxDev.
