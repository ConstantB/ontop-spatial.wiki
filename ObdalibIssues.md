= Known Issues =

In the following we present in a categorized manner the remaining open issues the user has to be aware of:

=== RDF ===
*'''Data types:''' at the moment we support only the following data types: integer, decimal, double, boolean, string, literal, dateTime.
*'''GRAPH''' is not supported yet.
*'''DateTime''' with timezone presents a problem.

=== SPARQL ===
*Quest can only process SPARQL queries that are well-designed graph patterns (Perez, Arenas & Gutierrez 2006).
*'''STR''' and '''LANG''' differ from the standard in that they type the returned constant as xsd:string instead of simple literal. This is to compensate for the fact that our equality evaluation doesn't allow for hierarchy of types.
*'''Equality''' has a mislead comparison since it doesn't compare value space. Example:  <code>"1"xsd:double</code> and <code>"1.0e0"xsd:double </code> should be the same using equality, but Quest treats them as two different values.
*'''Custom datatypes''' in Quest are not supported.  Example:
<ol>
<pre>
   SELECT ...
   FILTER (?telp = "123-456-789"^^ex:telephonNumber)
</pre>
</ol>
*'''Equality''' in the FILTER statement. Datatype mismatch error is generated because Quest recognises database column of type VARCHAR as a literal, and the target constant as a string. Example:
<ol>
<pre>
   SELECT ...
   FILTER (?name = "John")
</pre> 
</ol>
The datatype for variable ?name is rdfs:Literal and the value constant "John" is xsd:string. Both are treated as different datatypes. 
Instead, you can use REGEX or the function STR:
<ol>
<pre>
   SELECT ...
   FILTER (str(?name) = "John")
</pre> 
</ol>
*'''ORDER BY''' doesn't support functions as parameters, accepts variables only. Example:
<ol>
<pre>
a. SELECT ...
      ORDER BY str(?o)
   
b. SELECT ...
      ORDER BY xsd:integer(?o)

c. SELECT ...
      ORDER BY (?o1 + ?o2)
</pre>
</ol>
*'''FILTER(!BOUND)''': does not work in some cases, when reasoning is involved and there are multiple mappings for the left side of Left Join table. Example:
<ol>
<pre>
.....
?something a :SomeClass 
	OPTIONAL { ... conditions ....}
FILTER (!BOUND(..variable from conditions..))
.....
</pre>
</ol> 
This will sometimes not work, when SomeClass will have multiple mappings to reason from.
*'''Complex nested FILTER-s''': there are cases in which it doesn't work. Users should note these cases and report it to us.
*'''DISTINCT''': presents issues when selecting multiple datatypes (integer, double, decimal) into the same result. 
*'''Expressions''' inside BOUND, isIRI, isURI, isBLANK, isLITERAL, STR are not supported.
*'''Aggregates''': HAVING condition is not (yet) supported. Using aggregate functions over any data type will return DOUBLE as a result data type. 

=== Mapping ===
*'''BNODES''' are not supported in the mapping language.
*'''Date, time and hexBinary''' are missing from our default mappings from SQL to RDF values.
*Mappings cannot involve '''subClassOf''' (BSBM uses them), that is the database cannot contain the ontology. If it does, `rdf:type` doesn't work appropriately. 
*'''Only one subject''' is allowed in the target of the mapping. For instance, the following mapping is UNSUPPORTED:
```
 {x} rdf:type :{y}; :prop1 {z}. :{z} :prop2 {w} .   <-  SELECT x,y,z,w FROM sometable
```
You have to split it into two mappings, e.g.
```
 {x} rdf:type :{y}; :prop1 {z}.   <-  SELECT x,y,z,w FROM sometable
 :{z} :prop2 {w} .                <-  SELECT x,y,z,w FROM sometable
```

=== Sesame API and Workbench ===
*'''Update''' and '''Delete''' RDF data triples are not supported yet by the system.
*'''Delete Repository''' fails for repositories that cannot be created. The workaround is to delete it from Sesame's console.

=== OWL API ===
*'''Implementation''' of most OWLReasoner methods is missing.

=== Quest ===
*'''Case sensitivity:''' correct SQL queries in mappings may fail because Quest registers the name with a different case.
*'''Mixed template construction:''' mapping a concept or related concepts that will be joined should have the same template pattern. Either the full URI is contained in a database column or it is constructed with the help of templates in the mappings. Mixing the two methods is not supported because upon equality, comparison or join, our unfolder recognizes the template (`<http://example.org/id>`), but not the value of columns (`<base_uri/id>`). 

```
{db_value1_uri} = {db_value2_uri} -> SUPPORTED
http://example.org/{id1} = http://example.org/{id2} -> SUPPORTED
{db_value1} = http://example.org/{id} -> NOT SUPPORTED
```

=== Databases and SQL===

*'''Registered Keywords''' - when you have a column name that is also a registered DBMS keyword, you should enclose that column name in quotes. Supported common keywords are: cast, do, extract, first, following, last, materialized, nulls, partition, range, row, rows, siblings, value, xml. 
*'''CASTING''' is an issue in DB2 and MySQL. Apply normalization when matching column names and table names against JDBC metadata.
*'''Double/Real''' and other precision datatypes behave differently in each database.
*'''ORDER BY''' in SQL Server: It is not possible to use LIMIT or OFFSET without an ORDER BY clause. Exceptions: OBDAException: Error executing SQL query: Incorrect syntax near 'OFFSET'. OBDAException: Error executing SQL query: Invalid usage of the option FIRST in the FETCH statement.
*'''JDBCUtility''' and '''SQLAdapter''' are redundant, the former needs to be removed from the API used by SQLGenerator
*'''UNOPTIMIZED SQL OPERATORS/FUNCTIONS''': MIN/MAX, CASE, WHEN clause, NUMERIC FUNCTIONS, STRING FUNCTIONS, DATE FUNCTIONS, NESTED SELECTS, MATCHES, RIGHT/FULL/SELF/CARTESIAN JOIN, SUBJOIN, ALL, ANY, UNION, INTERSECT, MINUM and EXCEPT 
*:Unoptimized sql operators will be transformed in view and generate a result.
*'''UNSUPPORTED SQL OPERATORS''':  EXISTS, UNIQUE, TOP 
*'''REGEX OPERATOR''' is not supported by MsSQL and DB2, while the other databases handle it differently: see [[Regex SPARQL filter]] 

=== R2RML mappings ===
*no support for '''inverseExpression'''
*predicate cannot be uritemplate (column reference or template declaration)
*object cannot be uritemplate (column reference or template declaration) when predicate is rdf:type
*no support for '''bnode''' in Quest
*no support for '''sqlversion'''
*no support for '''graphMaps''' (hence context graphs)
*duplicate rows from database get processed as '''duplicate statements'''
*bnode naming is arbitrary 

The current state of the W3C R2RML compliance tests could be seen [here](https://github.com/ontop/ontop/wiki/W3C-R2RML-Compliance)

=== Performance ===
*'''Classic RDF mode''' is suboptimal, the schema needs to be optmized. 

=== References ===
(Perez, Arenas & Gutierrez 2006) Semantics and Complexity of SPARQL. The Semantic Web - ISWC 2006, Vol. 4273 (2006), pp. 30-43, by Jorge Pérez, Marcelo Arenas, Claudio Gutierrez edited by Isabel Cruz, Stefan Decker, Dean Allemang, et al.



{{TracNotice|{{PAGENAME}}}}