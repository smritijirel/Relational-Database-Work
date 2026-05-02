CREATE TABLES

SQL> CREATE TABLE addresses OF address_type;

Table created.

SQL> CREATE TABLE students (
  2      student_id  NUMBER(6),
  3      surname     VARCHAR2(40),
  4      address     REF address_type SCOPE IS addresses,
  5      contacts    contact_varray_type
  6  );

Table created.

SQL> CREATE TABLE instructors (
  2      instructor_id  NUMBER(6),
  3      address        REF address_type SCOPE IS addresses
  4  );

Table created.

SQL> CREATE TABLE sites (
  2      site_id    NUMBER(6),
  3      classroom  classroom_varray_type
  4  );

Table created.

SQL> CREATE TABLE invoices (
  2      invoice_number  NUMBER(6),
  3      company_id      NUMBER(6),
  4      billing_date    DATE,
  5      invoice_item    invoice_item_table_type
  6  )
  7  NESTED TABLE invoice_item STORE AS invoice_items_table;

Table created.

INSERT INTO addresses

SQL> INSERT INTO addresses (street, city, country)
  2  VALUES ('1 HIGH STREET', 'LEICESTER', 'UK');

1 row created.

SQL> INSERT INTO addresses (street, city, country)
  2  VALUES ('67 KENSINGTON AVENUE', 'COVENTRY', 'UK');

1 row created.

SQL> INSERT INTO addresses (street, city, country)
  2  VALUES ('177 AIRPORT ROAD', 'BEDFORD', 'UK');

1 row created.

INSERT INTO sites

SQL> INSERT INTO sites (site_id, classroom)
  2  VALUES (1,
  3      classroom_varray_type(
  4          classroom_type('LH401', 50, 'LECTURE ROOM'),
  5          classroom_type('LH402', 24, 'SEMINAR ROOM'),
  6          classroom_type('LH101', 10, 'STAFF OFFICE')
  7      )
  8  );

1 row created.

SQL> INSERT INTO sites (site_id, classroom)
  2  VALUES (2,
  3      classroom_varray_type(
  4          classroom_type('LH201', 35, 'LECTURE ROOM'),
  5          classroom_type('LH202', 20, 'SEMINAR ROOM')
  6      )
  7  );

1 row created.

INSERT INTO students using REF

SQL> INSERT INTO students (student_id, surname, address)
  2  SELECT 1234, 'JOHNSON', REF(a)
  3  FROM   addresses a
  4  WHERE  a.street = '1 HIGH STREET';

1 row created.

SQL> INSERT INTO students (student_id, surname, address)
  2  SELECT 1235, 'WILLIAMS', REF(a)
  3  FROM   addresses a
  4  WHERE  a.street = '67 KENSINGTON AVENUE';

1 row created.

INSERT INTO instructors using UPDATE method

SQL> INSERT INTO instructors (instructor_id) VALUES (795);

1 row created.

SQL> UPDATE instructors
  2  SET address = (
  3      SELECT REF(a)
  4      FROM   addresses a
  5      WHERE  a.street = '177 AIRPORT ROAD'
  6  )
  7  WHERE instructor_id = 795;

1 row updated.

INSERT INTO students with contact VARRAY

SQL> INSERT INTO students (student_id, surname, contacts)
  2  VALUES (10000, 'BROWN',
  3      contact_varray_type(
  4          contact_type('HOME', '22', 'FIR TREE STREET', 'NORTHAMPTON', 'NN1 1NN'),
  5          contact_type('UNI',  '2',  'OAK ROAD',        'BRISTOL',     'BB1 3TR'),
  6          contact_type('WORK', '8',  'APPLE CLOSE',     'NORTHAMPTON', 'NN2 5RF')
  7      )
  8  );

1 row created.

SQL> INSERT INTO students (student_id, surname, contacts)
  2  VALUES (10001, 'SMITH',
  3      contact_varray_type(
  4          contact_type('HOME', '5',  'ELM GROVE',  'KETTERING',   'NN4 8YT'),
  5          contact_type('UNI',  NULL, NULL,          NULL,          NULL),
  6          contact_type('WORK', '3',  'PEAR DRIVE', 'NORTHAMPTON', 'NN3 8UU')
  7      )
  8  );

1 row created.

INSERT INTO invoices

SQL> INSERT INTO invoices (invoice_number, company_id, billing_date, invoice_item)
  2  VALUES (10007, 30, '01-OCT-2021',
  3      invoice_item_table_type(
  4          invoice_item_type('GREEN', 'SQL',  '15-JUL-2022', NULL, 1250),
  5          invoice_item_type('ADAMS', 'PHP',  '08-JUL-2022', NULL, 1250),
  6          invoice_item_type('BROWN', 'JAVA', '10-AUG-2022', NULL, 1600)
  7      )
  8  );

1 row created.

SQL> INSERT INTO invoices (invoice_number, company_id, billing_date, invoice_item)
  2  VALUES (10008, 31, '15-NOV-2021',
  3      invoice_item_table_type(
  4          invoice_item_type('JONES',  'C++',    '01-SEP-2022', NULL, 1800),
  5          invoice_item_type('TAYLOR', 'PYTHON', '05-SEP-2022', NULL, 1400)
  6      )
  7  );

1 row created.

UPDATE sites VARRAY

SQL> INSERT INTO sites (site_id) VALUES (3);

1 row created.

SQL> UPDATE sites
  2  SET classroom = classroom_varray_type(
  3      classroom_type('C101', 30, 'COMPUTER LAB'),
  4      classroom_type('C102', 30, 'COMPUTER LAB')
  5  )
  6  WHERE site_id = 3;

1 row updated.