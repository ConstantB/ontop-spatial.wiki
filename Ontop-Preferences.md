Ontop offers many different preferences for users to configure it considering their needs. Ontop can be configured both from Protege plugin and from source code. 

### Configure Ontop from Protege Plugin 
Go to <code>Launcher -> Preferences -> Quest</code> to configure Ontop preferences.

####First Order Reformulation

**Enable Query Rewriting:** This mode indicates if the query should be rewritten w.r.t. the TBox during query answering. 

####Data Configuration
Ontop presents two kind of data configuration mode: Virtual ABox and Classic ABox. This configuration  defines how data assertions are given to the system.

**Virtual Abox Mode:** In this mode Ontop functions as a mediator, located on-top of the data source linked to the ontology by means of mappings. Ontop gets as input an RDFS/OWL2QL ontology and an <code>.obda</code> file which includes a set of mappings. By using the mappings, Ontop translates SPARQL queries over the ontology into SQL queries over database.

**Classic ABox Mode:** In this mode Ontop gets as input an ontology and data triples/ABox assertions. In this respect, Ontop works similarly to a traditional OWL reasoner or triple store. The interesting aspect of this mode is that Quest uses the same mechanism for query answering as the one used in virtual mode. That is, Quest will also use an OBDA model and a RDBMS during query answering; however, in this case the database (schema and data) and the mappings of the OBDA model are defined and managed by Quest itself.

1. **Schema organization strategy of Classic ABox:** This indicates how to construct the database repository to store the ABox/data of the system. The options for shema organization strategy are Direct and Semantic Index. 

  * **Direct:** In this mode Ontop creates one table per each class/property. 

  * **Semantic Index:** In this mode Ontop uses one table for each type of assertions, i.e., class, object, and data property assertions (in the last case one for each value domain). In these tables, the class or property is determined by a numeric id <code>(idx)</code>. The assignment of ids to classes and properties is done taking into account the TBox. In this way the value of <code>idx</code> encodes the implied hierarchical structure of TBox. 

2. **Database location:** This configuration determines the location of the database that will serve as ABox repository in classic mode.

  * **In-Memory (H2-DB):** By enabling this configuration, user lets Ontop to create an H2 in-memory database to hold the ABox.

3. **Data Source(s):** This mode indicates where the ABox should be read from. The options for this configuration are 'From active ontology's ABox' and 'From the current mappings in the OBDA model'.
  * **From active ontology's ABox:** This option indicates that the ABox data should be read from the loaded ontology.
  * **From the current mappings in the OBDA model:** This option indicates that the ABox data should be read from the OBDA model. Ontop materializes the triples into an in-memory h2 database which are mapped from database to ontology.  