### SQLParser efficiency
Columns and tables should not be nominated with SQL keywords. Here [a list of keywords](https://drupal.org/node/141051).


### Identifiers and JDBC Connection

* Oracle, DB2 and H2 changes unquoted identifiers to uppercase.

* Postgres changes unquoted identifiers to lowercase.

* Mysql does not change the case of tables and schemas. It changes in lowercase the columns.

* Mssqlserver 
All connection string property names are case-insensitive. For example, Password is the same as password.

**Delimited identifiers** Are enclosed in double quotation marks (") or brackets ([ ]). Identifiers that comply with the rules for the format of identifiers may or may not be delimited.


Not supported:
We do not handle the case in which tables and columns have the same name and only different cases.
Since this is also not supported by different databases (see Microsoft SQL). 

**Example** we cannot process a query of the form:

<pre>
SELECT "testColumn", TESTCOLUMN FROM TABLE 
</pre>