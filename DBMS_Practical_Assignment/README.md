# DBMS Practical Assignment — 3rd Semester

One practical from each unit. Run each SQL file in MySQL, take screenshots of the output, and upload this folder to GitHub.

## Practical 1: College Database (Unit 1)

**Entities:** Department, Faculty, Student, Course, Enrollment

**Relationships and cardinality**
- One Department has many Faculty and many Students: `Department 1:N Faculty`, `Department 1:N Student`
- One Department offers many Courses: `Department 1:N Course`
- Many Students enrol in many Courses, resolved by Enrollment: `Student M:N Course` through `Enrollment`

```mermaid
erDiagram
    DEPARTMENT ||--o{ FACULTY : has
    DEPARTMENT ||--o{ STUDENT : has
    DEPARTMENT ||--o{ COURSE : offers
    STUDENT ||--o{ ENROLLMENT : enrols
    COURSE ||--o{ ENROLLMENT : includes
    DEPARTMENT { int Dept_ID PK; string Dept_Name; string Location }
    FACULTY { int Faculty_ID PK; string Faculty_Name; string Email; int Dept_ID FK }
    STUDENT { int Student_ID PK; string Student_Name; string Email; int Dept_ID FK }
    COURSE { int Course_ID PK; string Course_Name; int Credits; int Dept_ID FK }
    ENROLLMENT { int Enrollment_ID PK; int Student_ID FK; int Course_ID FK; date Enroll_Date }
```

**Relational schema**
- DEPARTMENT(Dept_ID, Dept_Name, Location)
- FACULTY(Faculty_ID, Faculty_Name, Email, Dept_ID)
- STUDENT(Student_ID, Student_Name, Email, Dept_ID)
- COURSE(Course_ID, Course_Name, Credits, Dept_ID)
- ENROLLMENT(Enrollment_ID, Student_ID, Course_ID, Enroll_Date)

**Three-schema architecture**
- **External level:** Different users see different views. A student sees courses and enrolments; faculty sees students in a course.
- **Conceptual level:** The complete logical design: all five tables, keys, relationships and constraints.
- **Internal level:** How MySQL physically stores tables, indexes and files on disk.

SQL file: `practical1_college.sql`

## Practical 2: Library Management System (Unit 2)

**Keys**
- STUDENT: Primary key `Student_ID`; candidate key `Student_ID`
- BOOK: Primary key `Book_ID`; candidate key `Book_ID`
- ISSUE: Primary key `Issue_ID`; foreign keys `Student_ID` and `Book_ID`

```mermaid
erDiagram
    STUDENT ||--o{ ISSUE : issues
    BOOK ||--o{ ISSUE : issued_in
    STUDENT { int Student_ID PK; string Student_Name; string Department }
    BOOK { int Book_ID PK; string Book_Name; string Author; decimal Price }
    ISSUE { int Issue_ID PK; int Student_ID FK; int Book_ID FK; date Issue_Date }
```

**Relational algebra**
- All students: `π Student_ID, Student_Name, Department (STUDENT)`
- Students who issued books: `π Student_ID, Student_Name (STUDENT ⋈ ISSUE)`
- Books costing more than ₹500: `σ Price > 500 (BOOK)`
- Students who issued a particular book, say Book_ID = 101: `π Student_ID, Student_Name (STUDENT ⋈ σ Book_ID=101 (ISSUE))`

**Operations**
- **Selection (σ)** filters rows using a condition.
- **Projection (π)** selects only required columns.
- **Join (⋈)** combines related rows from two tables using a common attribute.

SQL file: `practical2_library.sql`

## Practical 3: Student Result Management System (Unit 3)

SQL file `practical3_student_result.sql` demonstrates DDL, DML, constraints, SELECT, UPDATE, DELETE, aggregate functions, GROUP BY, HAVING, ORDER BY, VIEW, INDEX, JOIN, nested query, DCL and TCL.

## Practical 4: Normalization and Transactions (Unit 4)

Unnormalized relation:
`ORDER_DATA(Order_ID, Customer_ID, Customer_Name, Customer_Address, Product_ID, Product_Name, Quantity, Price)`

**Functional dependencies**
- `Customer_ID → Customer_Name, Customer_Address`
- `Product_ID → Product_Name, Price`
- `Order_ID → Customer_ID`
- `(Order_ID, Product_ID) → Quantity`

**1NF:** Remove repeating groups and make every value atomic. One row per ordered product, with composite key `(Order_ID, Product_ID)`.

**2NF:** Remove partial dependencies. Customer details depend only on Customer_ID and product details only on Product_ID, so they move to separate tables.

**3NF:** Remove transitive dependencies. Customer_Name and Customer_Address depend on Customer_ID, not directly on Order_ID, so they stay only in CUSTOMER.

**Final 3NF schema**
- CUSTOMER(Customer_ID, Customer_Name, Customer_Address)
- PRODUCT(Product_ID, Product_Name, Price, Stock)
- ORDERS(Order_ID, Customer_ID, Order_Date)
- ORDER_ITEM(Order_ID, Product_ID, Quantity)

**BCNF:** In each final table, every determinant is a candidate key, so the schema is also in BCNF. No further decomposition is required.

**ACID properties**
- **Atomicity:** A transaction completes fully or not at all.
- **Consistency:** The database moves from one valid state to another.
- **Isolation:** Concurrent transactions do not interfere incorrectly.
- **Durability:** Committed changes survive a crash.

SQL file: `practical4_normalization_transactions.sql`

## Practical 5: Hospital Management System (Unit 5)

MySQL file `practical5_hospital_mysql.sql` demonstrates stored procedures, a trigger with an audit log, GRANT/REVOKE, and backup/recovery commands.

MongoDB file `practical5_hospital_mongodb.js` creates HospitalDB with patients, doctors and appointments collections, inserts documents, and demonstrates find, update, delete and aggregation.

**Advantages of NoSQL:** flexible schema, easy horizontal scaling, fast handling of large and varied data, and a document model that matches application objects.

## Screenshot checklist

Take screenshots showing:
1. Tables created and sample data inserted
2. SELECT/JOIN/aggregate query outputs
3. VIEW, INDEX, procedure and trigger outputs
4. Transaction COMMIT, ROLLBACK and SAVEPOINT outputs
5. MongoDB collections, find, update, delete and aggregation outputs

## GitHub submission

1. Create a public repository, for example `dbms-practical-assignment`.
2. Upload this README, all SQL/JS files, and a `screenshots` folder.
3. Submit the repository link.
