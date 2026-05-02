Object TABLE (stores data, has hidden OID, no /)

SQL> CREATE TYPE address_type AS OBJECT (
  2    street   VARCHAR2(25),
  3    city     VARCHAR2(25),
  4    country  VARCHAR2(20)
  5  );
  6  /

Type created.

Relational TABLE with object COLUMN (no /)

SQL> CREATE TABLE addresses OF address_type;

Table created.

SQL> CREATE TABLE sites (
  2    site_id  NUMBER(6),
  3    address  address_type   -- object column
  4  );

Table created.

Relational TABLE with REF COLUMN (pointer to object table)

SQL> CREATE TABLE students (
  2    student_id  NUMBER(6),
  3    address     REF address_type SCOPE IS addresses
  4  );

Table created.