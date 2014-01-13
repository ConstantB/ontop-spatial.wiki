### SQLParser efficiency.
Columns and tables should not be nominated with SQL keywords. Here [a list of keywords](https://drupal.org/node/141051).


### Identifiers

Oracle, DB2 and H2 changes unquoted identifiers to uppercase.

Postgres changes unquoted identifiers to lowercase.

Mysql does not change the case of tables and schemas. It changes in lowercase the columns.

We do not handle with tables and columns with the same name and only different cases. 

**Example** we cannot process a query of the form:

<pre>
SELECT "testColumn", TESTCOLUMN FROM TABLE 
</pre>