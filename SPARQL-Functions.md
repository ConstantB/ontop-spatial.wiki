
OBS Project Report
===================


##Backround and goal

####Goal:

The goal of this project was to familiarize with Ontop system and implement some missing features.

##Contribution

I implemented translation of SPARQL functions on strings, numerics, date and time and hash functions in ``SparqAlgebraToDatalogTranslator.java``.

Changes |
--------|
`OBDAVocabulary.java` |
`OBDADataFactory.java`|
`OBDADataFactoryImpl.java`|
`SparqAlgebraToDatalogTranslator.java` |
`SQLGenrator.java`|
`SQLDialectAdapter.java` |


###Functions on strings

~~~java
xsd:integer  STRLEN(string literal str)
string literal  SUBSTR(string literal source, xsd:integer startingLoc)
string literal  SUBSTR(string literal source, xsd:integer startingLoc, xsd:integer length)
string literal  UCASE(string literal str)
string literal  LCASE(string literal str)
literal  STRBEFORE(string literal arg1, string literal arg2)
literal  STRAFTER(string literal arg1, string literal arg2)
simple literal ENCODE_FOR_URI(string literal ltrl)
~~~

####Boolean functions on strings

~~~
xsd:boolean  STRENDS(string literal arg1, string literal arg2)
xsd:boolean  STRSTARTS(string literal arg1, string literal arg2)
xsd:boolean  CONTAINS(string literal arg1, string literal arg2)
~~~

####Functions on RDF tems

~~~
simple literal  STRUUID()
~~~

###Dialect Adapters:

SPARQL function | SQL 99               | MySQL          |H2           |  
----------------|----------------------|----------------|-------------|
STRLEN()        | LENGTH()             | CHAR_LENGTH()  |SQL99        |  
SUBSTR()        | SUBSTR()             | SQL99          |SQL99        |  
UCASE(), LCASE()| UPPER(), LOWER()     | SQL99          |SQL99        |
STRBEFORE()     | LEFT(),CHARINDEX()   | LEFT(),INSTR() |SQL99        |
STRAFTER()      | ???, REGEX_REPLACE() |                |             |
ENCODE_FOR_URI()| use REPLACE()        | SQL99          |SQL99        |
UUID()          | UUID()               | none           |RANDOM_UUID()|
STRENDS()       | CHARINDEX(),LENGTH() | CHAR_LENGTH(),INSTR() | SQL99|
STRSTARTS()     | RIGHT(),LENGTH()     | CHAR_LENGTH(),RIGHT() | SQL99|
CONTAINS()      | CHARINDEX()          | INSTR()        | SQL99|


Dialects comparison table: http://en.wikibooks.org/wiki/SQL_Dialects_Reference/Functions_and_expressions/String_functions.

###Numeric functions

~~~
numeric  ABS (numeric term)
numeric  ROUND (numeric term)
numeric  CEIL (numeric term)
numeric  FLOOR (numeric term)
xsd:double  RAND ( )
~~~

####Dialect Adapters:

Numeric functions are uniform across SQL dialects.

###Hash functions

~~~
simple literal  MD5 (xsd:string arg)
simple literal  SHA1 (xsd:string arg)
simple literal  SHA256 (xsd:string arg)
simple literal  SHA512 (xsd:string arg)
~~~

DB |Built-in hash functions:
---|-------------------------
H2 | SHA256
Postgress | MD5
SQL Server| MD5, SHA1, SHA512, SHA256
Oracle| MD5, SHA1
MySQL| SHA1, MD5
Teiid| None
HSQLDB| None
DB2| None

###Functions on Date and Time

Useful link: http://en.wikibooks.org/wiki/SQL_Dialects_Reference/Functions_and_expressions/Date_and_time_functions.


DB |Built-in functions on date and time:| Syntax (timzone)
---|------------------------------------|-------
H2 | all except Timezone | EXTRACT(... FROM ... )
Postgress | all | EXTRACT(TIMEZONE FROM  ...)
SQL Server| all | DATEPART(TZoffset, ...)
Oracle|  EXTRACT(TIMEZONE_ABBR FROM  ...)
MySQL| all except timezone | EXTRACT(... FROM ... )
Teiid| all except timezone | In Teiid all date values are in the timezone of the server. (NOW())
HSQLDB| all | -//-//-
DB2| all | -//-//-


##SQL Adapters for different dialects

1. MySQL:
2. SQL Server:
3. H2:
4. DB2:
5. Teiid:
6. PostgreSQL:
7. Oracle:

##Test cases

I reused Books ontology to create new test cases
for the implemented functions on H2 database.
See `BindTestWithFunctions.java`.

~~~SQL


CREATE TABLE books (
    id int NOT NULL,
    title character varying(100),
    price int,
    discount decimal,
    description character varying(100),
    lang character varying(100),
    publication_date date
);


INSERT INTO books VALUES (1, 'SPARQL Tutorial', 42.50, 0.2, 'good', 'en', '2014-06-05' );
INSERT INTO books VALUES (2, 'The Semantic Web', 23, 0.25, 'bad', 'en', '2011-12-08' );
INSERT INTO books VALUES (3, 'Crime and Punishment', 33.50, 0.2, 'good', 'en', '1866-07-01' );
INSERT INTO books VALUES (4, 'The Logic Book: Introduction, Second Edition', 10, 0.15, 'good', 'en', '1967-11-05' );

ALTER TABLE books
    ADD CONSTRAINT books_pkey PRIMARY KEY (id);



~~~

(See: `ontop-quest-owlapi3/src/test/resources/test/
  bind/sparqlBindWithFns-create-h2.sql`).
