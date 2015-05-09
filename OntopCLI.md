# Ontop Command Line Interface


Ontop ships a shell script (`ontop` for *nix)  and a bat file (`ontop.bat` for Windows) exposing the core functionality and several utilities through the command line interface. It is an easy way to get the system quickly set-up, tested for correct execution, and querying or materializing as needed. 

## Running Ontop CLI

First, you have to download `ontop` zip file from our [download page](http://ontop.inf.unibz.it/?page_id=11).
Unzip it in a folder. Open the command line terminal and cd to that folder.
For Windows use the `ontop.bat` file, for Linux and OS X use the `ontop` file.


```
usage: ontop <command> [ <args> ]

Commands are:
    bootstrap     Bootstrap ontology and mapping from the database
    help          Display help information
    materialize   Materialize the RDF graph exposed by the mapping and the OWL ontology
    query         Query the RDF graph exposed by the mapping and the OWL ontology
    mapping       Manipulate mapping files

See 'ontop help <command>' for more information on a specific command.
```



### jdbc configuratoin

### PATH
## `ontop query`

The `ontop query` command is designed for users to be able to test their system quickly using the command line utilities. 
You can use them if you already have a scenario test case including:
* the ontology (owl) and the mappings (obda or RM2RML) files,
* a working database to connect to,
* a SPARQL query file

The `ontop query` command helps you to set up the system, run the query from the query string file over it, and get the results either in output file or terminal output. What the script actually does is to set up Quest using the owl and the mapping file, parses the query from the file and executes it over the created instance of Quest.

```
$ ./ontop help query
NAME
        ontop query - Query the RDF graph exposed by the mapping and the OWL
        ontology

SYNOPSIS
        ontop query [ {-d | --driver-class} <jdbcUrl> ] [ --disable-reasoning ]
                [ {-l | --url} <jdbcUrl> ] {-m | --mapping} <mappingFile>
                [ {-o | --output} <output> ] [ {-p | --password} <jdbcPassword> ]
                [ {-q | --query} <queryFile> ] [ {-t | --ontology} <ontologyFile> ]
                [ {-u | --username} <jdbcUserName> ]

OPTIONS
        -d <jdbcUrl>, --driver-class <jdbcUrl>
            class name of the jdbc Driver (only for R2RML mapping)

        --disable-reasoning
            disable OWL reasoning. Default: false

        -l <jdbcUrl>, --url <jdbcUrl>
            jdbcUrl for the jdbc connection (only for R2RML mapping)

        -m <mappingFile>, --mapping <mappingFile>
            Mapping file in R2RML (.ttl) or in Ontop native format (.obda)

        -o <output>, --output <output>
            output file (default) or directory (for --separate-files)

        -p <jdbcPassword>, --password <jdbcPassword>
            password for the jdbc connection (only for R2RML mapping)

        -q <queryFile>, --query <queryFile>
            SPARQL query file

        -t <ontologyFile>, --ontology <ontologyFile>
            OWL ontology file

        -u <jdbcUserName>, --username <jdbcUserName>
            user name for the jdbc connection (only for R2RML mapping)
```

### Example 1. 

Execute a SPARQL query using Ontop mapping.

```
$  ./ontop query -m /Users/xiao/Projects/iswc2014-benchmark/LUBM/univ-benchQL.obda \
  -t /Users/xiao/Projects/iswc2014-benchmark/LUBM/univ-benchQL.owl \
  -q /Users/xiao/Projects/iswc2014-benchmark/Ontop/q1.txt

x
<http://www.Department0.University0.edu/GraduateStudent44>
<http://www.Department0.University0.edu/GraduateStudent101>
<http://www.Department0.University0.edu/GraduateStudent124>
<http://www.Department0.University0.edu/GraduateStudent142>
```

### Example 2. 

Execute a SPARQL query using R2RML mapping and output the query result to a file.
```
$ ./ontop query -m /Users/xiao/Projects/iswc2014-benchmark/LUBM/univ-benchQL.ttl \
 -t /Users/xiao/Projects/iswc2014-benchmark/LUBM/univ-benchQL.owl \
 -o /tmp/q1.csv -l jdbc:mysql://10.7.20.39/lubm1 -u fish   -p fish  \
 -d com.mysql.jdbc.Driver -q /Users/xiao/Projects/iswc2014-benchmark/Ontop/q1.txt

$ cat /tmp/q1.csv
x
<http://www.Department0.University0.edu/GraduateStudent44>
<http://www.Department0.University0.edu/GraduateStudent101>
<http://www.Department0.University0.edu/GraduateStudent124>
<http://www.Department0.University0.edu/GraduateStudent142>
```

## ontop materialize

The second option is the '''materialization utility''', it does not need any query file, but instead, needs the user to specify a format in which he/she wants the output (either to terminal or output file). Materialization is helpful when you want to generate RDF data out of your database, using the provided mappings. This utility will take all the triples that the mappings can produce from the data source, and write it to file or terminal surface. For large sets of data the result will be large and might take some seconds to produce. The user can choose between three different formats of output: Turtle, N3 or RDF/XML. 


## ontop mapping

## ontop bootstrap





=== Querying Quest using SPARQL ===

Querying Quest is useful when you want to execute a SPARQL query over the system. It is a quick way to set up and test your scenario. 

==== Run QuestOWL ====
<pre>
queryOWL.[bat/sh] [owlfile] [obdafile] [queryfile] ([outputfile])
</pre>

==== Run QuestSesame ====
<pre>
querySesame.[bat/sh] [owlfile] [obdafile] [queryfile] ([outputfile])
</pre>

The outputfile is optional, if none is given, the result will be written in the command line surface.



=== Materializing with Quest into RDF ===

Materialization is the process of populating your ontology with the values from the database, obtained through the mappings. 
It transforms the data from database together with the mappings into RDF triples. 
You can obtain the result in three different formats: Turtle, N3 or RDFXML. 

==== Run QuestOWLMaterializer ====
<pre>
materializeOWL.[bat/sh] [obdafile] [owlfile]  ([outputfile])
</pre>

==== Run QuestSesameMaterializer ====
<pre>
materializeSesame.[bat/sh] [obdafile] [owlfile] [format] ([outputfile])
</pre>

Format should be one of: '''Turtle''' / '''N3''' / '''RDFXML'''.
The outputfile is optional, if none is given, the result will be written in the command line surface.

=== Examples ===
*Windows, querySesame utility, booktutorial scenario
[[attachments/RunningFromCommandLine/querySesameTerminal.png| 650px)]]

*Windows, materializaOWL utility, booktutorial scenario, N3 output file
[[attachments/RunningFromCommandLine/materializeOWLTerminal.png| 650px)]]

[[attachments/RunningFromCommandLine/materializeResultN3.png| 750px)]]

*Linux, queryOWL utility, booktutorial scenario, output file
In Linux, first you have to make the .sh files executable with the command:
<pre>
chmod +x *.sh 
</pre>
as shown on the following screenshot:

[[attachments/RunningFromCommandLine/queryOWLTerminal.png| 750px)]]

[[attachments/RunningFromCommandLine/queryOWLResults.png| 750px)]]

*Linux, materializeSesame utility, booktutorial scenario, Turtle output
[[attachments/RunningFromCommandLine/materializeSesameTerminal.png| 750px)]]



{{TracNotice|{{PAGENAME}}}}