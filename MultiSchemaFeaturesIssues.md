SQLParser efficiency.
For efficiency, do not nominate columns and tables with SQL keywords.


### Identifiers

Oracle, DB2 and H2 changes unquoted identifiers to uppercase.

Postgres changes unquoted identifiers to lowercase.

Mysql does not change the case of tables and schemas. It changes in lowercase the columns.

We do not handle with tables and columns with the same name and only different cases. 
Example if we cannot process a query of the form:

SELECT "testColumn", TESTCOLUMN FROM TABLE 