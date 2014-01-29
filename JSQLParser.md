# SQLParser
### SQLParser efficiency
1. Columns and tables should not be nominated with SQL keywords. Here [a list of keywords](https://drupal.org/node/141051).
1. Function and constants are currently not supported by the parser.
1. We do not support subqueries. Except for simple subselect as 
<pre>
select * from (select * from tb_books) as CHILD, (select * from tb_authors) as PARENT WHERE CHILD.bk_code = PARENT.bk_code  
<pre>
These subqueries are necessaries to support R2RML mappings.
They are simple because do not have joins or where conditions.
1. When a query is not supported a view is created.

When a view is created the case of unquoted identifiers is changed based on the database used.
