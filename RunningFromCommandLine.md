# Ontop Command Line Interface


Ontop ships a shell script (`ontop` for *nix)  and a bat file (`ontop.bat` for Windows) exposing the core functionality and several utilities through the command line interface. It is an easy way to get the system quickly set-up, tested for correct execution, and querying or materializing as needed. 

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

## ontop query

This functionality is designed for users to be able to test their system quickly using the command line utilities. 
You can use them if you already have a scenario test case including:
* the ontology (owl) and the mappings (obda) files,
* a working database to connect to,
* (and a text file containing one SPARL query.) 
The '''querying utility''' helps you to set up the system, run the query from the query string file over it, and get the results either in output file or terminal output. What the script actually does is to set up Quest using the owl and the obda file, parses the query from the file and executes it over the created instance of Quest.


## ontop materialize

The second option is the '''materialization utility''', it does not need any query file, but instead, needs the user to specify a format in which he/she wants the output (either to terminal or output file). Materialization is helpful when you want to generate RDF data out of your database, using the provided mappings. This utility will take all the triples that the mappings can produce from the data source, and write it to file or terminal surface. For large sets of data the result will be large and might take some seconds to produce. The user can choose between three different formats of output: Turtle, N3 or RDF/XML. 


## ontop mapping

## ontop bootstrap


== Running Quest using the command line utilities ==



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