SQL> DROP TABLE students;

Table dropped.

SQL> DROP TABLE sites;

Table dropped.

SQL> DROP TABLE addresses;

Table dropped.

SQL> DROP TYPE address_type;

Type dropped.

 STEP 1: Create object type

SQL> CREATE OR REPLACE TYPE address_type AS OBJECT (
  2      street   VARCHAR2(25),
  3      city     VARCHAR2(25),
  4      country  VARCHAR2(20)
  5  );
  6  /

Type created.

STEP 2: Create composite type (type inside a type)

SQL> CREATE OR REPLACE TYPE company_type AS OBJECT (
  2      company_name     VARCHAR2(25),
  3      training_budget  NUMBER(10,2),
  4      address          address_type
  5  );
  6  /

Type created.

 STEP 3: Create object table

SQL> CREATE TABLE addresses OF address_type;

Table created.

STEP 4: Create relational table with object column

SQL> CREATE TABLE sites (
  2      site_id  NUMBER(6),
  3      address  address_type
  4  );

Table created.

STEP 5: Create relational table with REF column

SQL> CREATE TABLE students (
  2      student_id  NUMBER(6),
  3      surname     VARCHAR2(25),
  4      address     REF address_type SCOPE IS addresses
  5  );

Table created.

STEP 6: Create another relational table with REF column

SQL> CREATE TABLE instructors (
  2      instructor_id  NUMBER(6),
  3      address        REF address_type SCOPE IS addresses
  4  );

Table created.