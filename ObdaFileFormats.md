An important aspect of creating an [OBDA model](https://github.com/ontop/ontop/wiki/ontopOBDAModel) is being able to document, version and persist it. To do this, [-ontopPro-](https://github.com/ontop/ontop/wiki/ontopProUserManual) and -ontopCore- allow you to serialize your OBDA model into '''.obda''' files, that you can later reuse with -ontopPro- or directly with Quest. 

## OBDA and Q File Formats. 

-ontop- version 1.7 (build 1599) introduces a new OBDA and a new query file formats. Before this version, the OBDA file contained both _mapping declarations_ and _saved queries_. However, it has been decided to have the two things separate in the new -ontop- version.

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
* [OBDA File Structure](https://github.com/ontop/ontop/wiki/ObdaFileFormat)
* [OBDA Query File Structure](https://github.com/ontop/ontop/wiki/ObdaQueryFileFormat)