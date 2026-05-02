STEP 1: Create the object type

SQL> CREATE TYPE classroom_type AS OBJECT (
  2      room_number  VARCHAR2(10),
  3      capacity     NUMBER(3),
  4      description  VARCHAR2(20)
  5  );
  6  /

Type created.

STEP 2: Create the VARRAY type

SQL> CREATE TYPE classroom_varray_type AS VARRAY(10) OF classroom_type;
  2  /

Type created.

STEP 3: Create relational table using the VARRAY

SQL> CREATE TABLE sites (
  2      site_id    NUMBER(6),
  3      classroom  classroom_varray_type
  4  );

Table created.

STEP 4: Create the object type for nested table

SQL> CREATE TYPE invoice_item_type AS OBJECT (
  2      student_surname  VARCHAR2(20),
  3      course_title     VARCHAR2(20),
  4      start_date       DATE,
  5      end_date         DATE,
  6      amount           NUMBER(8,2)
  7  );
  8  /

Type created.

STEP 5: Create the nested table type

SQL> CREATE TYPE invoice_item_table_type AS TABLE OF invoice_item_type;
  2  /

Type created.

STEP 6: Create relational table using the nested table

SQL> CREATE TABLE invoices (
  2      invoice_number  NUMBER(6),
  3      company_id      NUMBER(6),
  4      billing_date    DATE,
  5      invoice_item    invoice_item_table_type
  6  )
  7  NESTED TABLE invoice_item STORE AS invoice_items_table;

Table created.

STEP 7: Create contact object type (Activity 1)

SQL> CREATE TYPE contact_type AS OBJECT (
  2      location  VARCHAR2(10),
  3      house_no  VARCHAR2(10),
  4      street    VARCHAR2(50),
  5      town      VARCHAR2(30),
  6      postcode  VARCHAR2(10)
  7  );
  8  /

Type created.

STEP 8: Create contact VARRAY type (Activity 1)

SQL> CREATE TYPE contact_varray_type AS VARRAY(3) OF contact_type;
  2  /

Type created.

STEP 9: Create students table with VARRAY column (Activity 1)

SQL> CREATE TABLE students (
  2      student_id  NUMBER(6),
  3      surname     VARCHAR2(40),
  4      contacts    contact_varray_type
  5  );

Table created.