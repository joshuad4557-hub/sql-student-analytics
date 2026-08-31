# SQL Student Analytics

A small SQLite database project for analyzing student enrollment and assessment results.

## What it demonstrates
- Relational database design
- Primary and foreign keys
- SQL joins
- Aggregations and grouping
- Filtering and ordering
- Analytical queries

## Schema

- `students` — student information
- `courses` — course information
- `enrollments` — many-to-many relationship between students and courses
- `assessments` — assessment scores for enrollments

## Run

Requires SQLite 3.

```bash
sqlite3 school.db < schema.sql
sqlite3 school.db < queries.sql
```

The sample queries calculate:
- Average score by course
- Students with scores above a threshold
- Enrollment counts
- Students' average performance

## Why this project matters

The project models a common data workflow: designing a normalized schema and writing reliable queries that turn relational records into useful summaries.
