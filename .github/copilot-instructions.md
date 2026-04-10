# Project Guidelines

## Code Style
- Use readable SQL formatting with proper indentation
- Include comments in Catalan/Spanish explaining business requirements before each query
- Use meaningful aliases for calculated columns

## Architecture
- Simple SQL query exercises for database fundamentals
- Database: tech_summit (MySQL) with tables like dades_ponent (speakers) and sessio (sessions)
- Focus on string manipulation functions and basic filtering

## Build and Test
- Connect to MySQL database on localhost:3307 using SQLTools extension
- Execute .sql files directly against the database
- No automated tests; verify results manually in VS Code output panel

## Conventions
- Table and column names follow Catalan conventions (e.g., nom, cognom, empresa)
- Exercises numbered with multi-line comments explaining requirements
- Use standard SQL functions: UPPER, LOWER, CONCAT, SUBSTRING, REPLACE, TRIM, LENGTH, RIGHT