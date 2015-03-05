## OBDA and Q File Formats. 

-ontop- version 1.7 (build 1599) introduces a new OBDA and a new query file formats. Before this version, the OBDA file contained both //mapping declarations// and //saved queries//. However, it has been decided to have the two things separate in the new -ontop- version.

Saving an OBDA project using Protégé will automatically create an <tt>.obda</tt> file storing the data source and mapping declarations, and a <tt>.q</tt> file storing the SPARQL queries. Both files are saved in the same folder location as the ontology and use the same name as the ontology does. For example, you have an existing OWL ontology file:
<pre>
/documents/ontologies/myontology.owl
</pre>

Then the mapping and query files will be stored and named as follows:

<pre>
/documents/ontologies/myontology.obda
/documents/ontologies/myontology.q
</pre>

When you load an ontology using Protégé, **-ontopPro-** will search any corresponding mapping and query files and will load all OBDA artifacts (i.e., datasource, mappings and queries) automatically.

For more information about the mapping and query file and their syntax, please refer to these pages:
* [[ObdalibObdaFile| OBDA Mapping File Structure]]
* [[ObdalibObdaQueryFile| OBDA Query File Structure]]


## OBDA Mapping File Structure 


## OBDA Query File Structure 

### Query Group 

This section is used to group a set of query items. The header keyword: <tt>[QueryGroup=\<group name\>]</tt>

For example:
<pre>
[QueryGroup="Basic Query"] @collection [[
[QueryItem="Get all books"]
PREFIX : <http://www.example.org/library#>
select distinct ?book ?title
where {?book a :Book; :title ?title }

[QueryItem="Get all authors"]
PREFIX : <http://www.example.org/library#>
select distinct ?author ?fname ?lname
where {?author a :Author; :firstName ?fname; :lastName ?lname . }
]]

[QueryGroup="Another Queries"] @collection [[
[QueryItem="Get all borrowers which are students"]
PREFIX : <http://www.example.org/library#>
select distinct ?borrower ?book
where { 
   ?borrower :hasBorrowed ?book; :type ?type
   filter ( ?type = 'STUD' ) .
}
]]
</pre>

Notice that the <tt>@collection \[\[ ... \]\]</tt> tag is used to indicate the collection of query items. Also it is possible to create multiple query groups in the same file as shown by the example above.

### Query Item 

This section is used to write the SPARQL query. The header keyword: <tt>[QueryItem=\<query name\>]</tt>

For example:
<pre>
[QueryItem="Get all books"]
PREFIX : <http://www.example.org/library#>
select distinct ?book ?title
where {?book a :Book; :title ?title }

[QueryItem="Get all authors"]
PREFIX : <http://www.example.org/library#>

select distinct ?author ?fname ?lname

where {
   ?author a :Author; 
           :firstName ?fname; 
           :lastName ?lname .
}

[QueryGroup="Another Queries"] @collection [[
[QueryItem="Get all borrowers which are students"]
PREFIX : <http://www.example.org/library#>
select distinct ?borrower ?book
where { 
   ?borrower :hasBorrowed ?book; :type ?type
   filter ( ?type = 'STUD' ) .
}
]]
</pre>

Notice that after the <tt>[QueryItem=\<...\>]</tt> header keyword, users are free to write the query and the system will read the input using exactly the same words, including empty spaces and newlines (in verbatim). The example above shows two individual queries and one query group with one member.


