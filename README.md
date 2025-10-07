# 🧩 PL/SQL Complete

A curated collection of PL/SQL exercises and projects developed during the **Databases II** course as part of the **Programming Analyst AEC Program** at *LaSalle College, Montreal*.

This repository documents hands-on practice across core PL/SQL topics and includes the database build scripts required to run the exercises and the final project.

---

## 🎯 Purpose

This repository serves as both a **learning reference** and a **portfolio** of applied PL/SQL work.  
It demonstrates how to use PL/SQL constructs, write modular code with packages, process data with cursors, and develop a complete project integrating multiple database features.

---

## 📘 Topics Covered

- **Introduction** — PL/SQL block structure, anonymous blocks, and basic syntax.  
- **Data Types** — scalar, composite, conversions, and variable declarations.  
- **Control Structures** — IF, CASE, LOOP, WHILE, and FOR.  
- **Cursors** — implicit and explicit cursors, cursor attributes, and cursor-for loops.  
- **Packages** — package specification and body, encapsulation, and reuse.  
- **Stored Procedures & Functions** — procedures, functions, and parameter modes.  
- **DatabasesII_Project** — final project (uses `flight2025.sql`).  
- **Database Scripts** — schema/build scripts (includes `bdemobld.sql`).

---

## 🗄️ Database Scripts Mapping

### `Database Scripts/bdemobld.sql`
Core database build script used by all exercises from *Introduction* through *Stored Procedures & Functions*.

### `DatabasesII_Project/flight2025.sql`
Database schema and data for the **final project** (independent from `bdemobld.sql`).

#### Execution Order
1️⃣ Run **`Database Scripts/bdemobld.sql`** before any exercises.  
2️⃣ Run **`DatabasesII_Project/flight2025.sql`** only for the final project.

---

## 🧰 Tools & Environment

- **Editor:** Visual Studio Code  
- **Extension:** Oracle SQL Developer Extension for VS Code (v25.3.0)  
- **Database:** Oracle Database  

💡 *Tip:* Enable server output when testing blocks using:
```sql
SET SERVEROUTPUT ON;
```

---

## 🚀 How to Run the Scripts

### Using SQL*Plus or SQLcl
```sql
-- Connect to your Oracle instance:
sqlplus username/password@connect_identifier

-- Enable DBMS_OUTPUT:
SET SERVEROUTPUT ON SIZE 1000000

-- Run the core database script:
@/path/to/Database Database_Scripts/bdemobld.sql

-- Run the project script (only for the project):
@/path/to/DatabasesII_Project/flight2025.sql
```

### Using Visual Studio Code (Oracle Extension)
1. Open VS Code and connect to your Oracle database.  
2. Open a `.sql` file (e.g. `bdemobld.sql`).  
3. Use **Run Script** from the Oracle SQL Developer extension.

---

## 🗂️ Repository Structure

```
PLSQL Complete/
│
├── 01_Introduction/
├── 02_DataTypes/
├── 03_Control_Structures/
├── 04_Cursors/
├── 05_Packages/
├── 06_Stored_Procedures_and_Functions/
├── 07_DatabasesII_Project/
│   └── flight2025.sql
│
├── 08_Database_Scripts/
│   └── bdemobld.sql
│
└── README.md
```

---

## ⚡ Quick Reference: Anonymous Blocks

Anonymous blocks are **unnamed PL/SQL blocks** used for testing, debugging, or one-time execution.  
They are **not stored** in the database.

```sql
BEGIN
  DBMS_OUTPUT.PUT_LINE('Hello from PL/SQL!');
END;
/
```

---

## 🤝 Contributing & Issues

If you find a bug or want to suggest improvements:
1. Open an **Issue** describing the problem.  
2. Submit a **Pull Request** with your proposed fix or enhancement.

---


## 👨‍💻 Author

**José Cabrera**  
Programming Analyst student at **LaSalle College, Montreal** 🇨🇦  

