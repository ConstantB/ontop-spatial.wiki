# Multischema

Some databases have "Schemas" which can be used to separate the database into different namespaces. The schema is used as a prefix to the object name. For example, in postgres, the table "animals" in schema "zoo" can be accessed by the identifier "animals.zoo". The prefix is unnecessary when accessing the current / default schema. For postgres, the default schema is "public", but this can be changed by the SQL command "set search_path to <list of schemas>". In Oracle, the default schema has the same name as the logged in user. 

### Identifiers for Metadata

* Oracle and H2 changes unquoted identifiers to uppercase. We do not support H2 with the setting DATABASE_TO_UPPER=FALSE, if this setting is enabled all queries with names and tables in lowercase must be quoted.

* DB2 Names are not case sensitive. For example, the table names CUSTOMER and Customer are the same, but object names are converted to uppercase when they are entered. If a name is enclosed in quotation marks, the name becomes case sensitive. The schema name is case-sensitive, and must be specified in uppercase characters.

* Postgres changes unquoted identifiers (both columns and alias names) to lowercase.
* Mysql does not change the case of tables and schemas. It changes in lowercase the unquoted columns.
Database and table names are not case sensitive in Windows, and case sensitive in most varieties of Unix or Linux.
The backtick ` is used for enclosing identifiers such as table and column names.

* Mssqlserver 
All connection string property names are case-insensitive. For example, Password is the same as password.
Identifiers of objects in a database, such as tables, views, and column names, are assigned the default collation of the database. For example, two tables with names that differ only in case can be created in a database that has case-sensitive collation, but cannot be created in a database that has case-insensitive collation. Default SQL Server is not case sensitive. SELECT * FROM SomeTable is the same as SeLeCT * frOM soMetaBLe. Delimited identifiers are enclosed in double quotation marks (") or brackets ([ ]). Identifiers that comply with the rules for the format of identifiers may or may not be delimited.

Not supported:
We do not handle the case in which tables and columns have the same name or alias and only different cases. 

**Example** we cannot process queries of the form:

<pre>
SELECT "testColumn", TESTCOLUMN FROM TABLE 

SELECT "id", "val" as id FROM "table1"
</pre>

We do not handle the case in the Lookuptable where we map the same name for two different columns.
The execution is slowed down by parsing the string to recognise quoted and unquoted columns.
Quoted columns are transformed in unquoted columns so that they will correspond with the values present in the lookuptable (where values are retrieved with JDBC connection).