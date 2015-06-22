
<h1 style="text-align: center;">
  OBS Project Report<br>
  <div style="font-size: 0.6em;">Nika Pona</div>
  <div style="font-size: 0.4em;">23.04.2015</div>

</h1>


###Aim of the project

In Ontop system one queries the data using SPARQL query language. SPARQL queries are then optimized through Datalog rewriting and then translated into simpler SQL queries. Currently many SPARQL functions are not supported. The goal of my project was to implement some missing functions and create tests for them. The implementation involved extending classes for Datalog translation and SQL generation. The latter process is quite complex since functions on strings and hash functions are implemented differently in various SQL dialects. I tested the implemented functions on an H2 and PostgreSQL database with simple Books ontology and corresponding mappings. To see the changes I made click [here](https://github.com/ontop/ontop/compare/master...akinanop:master) ("Files Changed") or go to https://github.com/akinanop/ontop. 

###Contribution

I implemented translation of SPARQL functions to SQL on strings, numerics, date and time and hash functions in [SparqlAlgebraToDatalogTranslator.java](https://github.com/akinanop/ontop/blob/master/reformulation-core/src/main/java/it/unibz/krdb/obda/owlrefplatform/core/translator/SparqlAlgebraToDatalogTranslator.java). To implement the functions I had to make changes in the following classes:

`OBDAVocabulary.java` |
`OBDADataFactory.java`|
`OBDADataFactoryImpl.java`|
`SparqAlgebraToDatalogTranslator.java` |
`SQLGenerator.java`

Since functions are treated differently in some dialects, I had to change the dialect adapters as well:

`SQLDialectAdapter.java` |
`SQL99DialectAdapter.java` |
`H2SQlDialectAdapter.java` |
`PostgreSQLDialectAdapter.java` |
`MySQLDialectAdapter.java` |
`TeiidSQLDialectAdapter.java` |
`DB2SQLDialectAdapter.java` |
`SQLServerDialectAdapter.java` 



One can see the list of avaliable SPARQL functions and their description here: http://www.w3.org/TR/2013/REC-sparql11-query-20130321/#SparqlOps. Below I list the functions I implemented and provide a table summarizing the differences in their implementation within various SQL dialects.

####Functions on strings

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

~~~java
xsd:boolean  STRENDS(string literal arg1, string literal arg2)
xsd:boolean  STRSTARTS(string literal arg1, string literal arg2)
xsd:boolean  CONTAINS(string literal arg1, string literal arg2)
~~~

####Functions on RDF tems

~~~java
simple literal  STRUUID()
~~~

####Dialect Adapters

In the SQL dialect column I list function I used in implementation. To see the actual implementation consult the corresponding SQL Adapter class: https://github.com/akinanop/ontop/tree/ad9ac2386c99e92ab215857574e2b149cc91cfbf/reformulation-core/src/main/java/it/unibz/krdb/obda/owlrefplatform/core/queryevaluation.

SPARQL  | SQL99/SQLServer               | MySQL          |H2           | PostgreSQL
----------------|----------------------|----------------|-------------|------------
STRLEN()        | LENGTH()             | CHAR_LENGTH()  |SQL99        |  CHAR_LENGTH()
SUBSTR()        | SUBSTR()             | SQL99          |SQL99        |  SQL99
UCASE(), LCASE()| UPPER(), LOWER()     | SQL99          |SQL99        | SQL99
STRBEFORE()     | LEFT(),CHARINDEX()   | INSTR() |SQL99        | POSITION()
STRAFTER()      | REGEX_REPLACE()      |   N/A             | SQL99     | SQL99
ENCODE_FOR_URI()| REPLACE()        | SQL99          |SQL99        | SQL99
UUID()          | UUID()               | N/A           |RANDOM_UUID()| SQL99
STRENDS()       | CHARINDEX(),LENGTH() | CHAR_LENGTH(),INSTR() | SQL99| CHAR_LENGTH(), POSITION()
STRSTARTS()     | RIGHT(),LENGTH()     | CHAR_LENGTH(),RIGHT() | SQL99|CHAR_LENGTH()
CONTAINS()      | CHARINDEX()          | INSTR()        | SQL99| POSITION()


Here is an incomplete, but useful table of functions on strings for SQL dialects: http://en.wikibooks.org/wiki/SQL_Dialects_Reference/Functions_and_expressions/String_functions.

####Numeric functions

Numeric functions are uniform across SQL dialects and programming languages, thus their implementation was quite straightforward.

~~~
numeric  ABS (numeric term)
numeric  ROUND (numeric term)
numeric  CEIL (numeric term)
numeric  FLOOR (numeric term)
xsd:double  RAND ( )
~~~

###Hash functions

Most dialects support just one hash algorithm.

~~~java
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

These are also uniform across dialect with the exception for timezone extraction. See this wiki page: http://en.wikibooks.org/wiki/SQL_Dialects_Reference/Functions_and_expressions/Date_and_time_functions.

DB |Built-in functions on date and time:| Syntax
---|------------------------------------|-------
SQL99| all|  EXTRACT(... FROM ... )
H2 | all except Timezone | EXTRACT(... FROM ... )
Postgress | all | EXTRACT(... FROM  ...)
SQL Server| all | DATEPART(..., ...)
Oracle| all |EXTRACT(... FROM  ...)
MySQL| all except timezone | EXTRACT(... FROM ... )
Teiid| all except timezone | EXTRACT(... FROM ... )
HSQLDB| all | EXTRACT(... FROM ... )
DB2| all | EXTRACT(... FROM ... )

##Test cases

I extended Books ontology and mappings to create new test cases
for the implemented functions on H2 database.
See https://github.com/akinanop/ontop/blob/ad9ac2386c99e92ab215857574e2b149cc91cfbf/quest-owlapi3/src/test/java/it/unibz/krdb/obda/reformulation/tests/BindTestWithFunctions.java. Moreover, I made the same tests for PostgreSQL database to see how the dialect adapter works: `BindTestWithFunctionsPostgreSQL.java`. The tests show that the functions work as expected for H2, but there are some problems with PostgreSQL dialect adapter and previous translations.
This is the database I used:

```SQL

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



```

####Summary of the outcome

* Functions on Strings, Numerics, Date and Time, as well as Hash functions [specified](http://www.w3.org/TR/2013/REC-sparql11-query-20130321/#SparqlOps) are implemented and tested for H2 dialect and ready to be used;
* Dialect adapaters for Date/Time and Hash functions are completed and ready to be tested for all dialects;
* Dialect adapters for functions on Strings are ready for SQLServer, MySQL and PostgreSQL dialects;
* A test on PostgreSQL database has shown that there are bugs in Dialect Adapter, which have to be fixed before any further tests can be done. 