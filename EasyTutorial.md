1. Set up a database. You can download a <a href="http://obda.inf.unibz.it/files/h2-ontop-050213.zip">pre-bundled H2 server</a> and run it in your memory. Alternatively, you can install your own database server, create a <code>books</code> database and populate it using the <a href="https://github.com/ontop/ontop/wiki/attachments/InstallingTutorialDatabases/tutorial.sqlfiles.zip">SQL scripts</a> (namely, <code>books.sql</code>) from <a href="https://github.com/ontop/ontop/wiki/InstallingTutorialDatabases">here</a>. 

2. <a href="http://ontop.inf.unibz.it/?page_id=11">Download Protege 4.3 bundled with -ontopPro- </a> (you will need to register).<br/>
	Run Protege 4.3 (<code>run.bat</code> file on Windows, and <code>sh run.sh</code> command from terminal on Linux/Mac). Note that only Java 7 is supported.

3. Create and save an ontology (about books): specify a URI, for instance: <br/>
	 <div class="center"> ![Create a new ontology](http://www.inf.unibz.it/~ebotoeva/teaching/odbs1314/lab-06/img01.png) </div> 
	Create two concepts, e.g., <code>Book</code> and <code>Writer</code>, an object property, e.g., <code>writtenBy</code>, and two data properties, e.g., <code>bookTitle</code> and <code>personName</code>.
	
4. Add tabs <code>ontop Mappings</code> and <code>ontop SPARQL</code> in the menu <code>Window -> Tabs -> ..</code> <br/>
	Go to the <code>ontop Mappings</code> tab and add a new data source by pressing the button <code>Create New ...</code> <br/> 
	<div class="center"> ![Create a datasource](http://www.inf.unibz.it/~ebotoeva/teaching/odbs1314/lab-06/img02.png) </div> 

	Fill the fields as follows if you are running the H2 server: <br/>
	* Connection URL: <code>jdbc:h2:tcp://localhost/~/test</code><br/>
	* Database Username: <code>sa</code><br/>
	* Database Password: <code></code>(note, the password is stored uncrypted in the .obda file)<br/>
	* Driver class: <code>org.h2.Driver</code>

	and add a <a href="https://github.com/ontop/ontop/wiki/ObdalibPluginJDBC">JDBC driver</a> for h2 databases in <code>Preferences -> JDBS Drivers</code>:<br/>
	* Description: <code>h2 jdbc driver</code> (you can give any name)<br/>
	* Class Name: <code>org.h2.Driver</code><br/>
	* Driver File (jar): <code>.../h2folder/bin/h2-1.3.173.jar</code>

	If you are using a different database server, refer to <a href="https://github.com/ontop/ontop/wiki/ObdalibPluginJDBC">this page</a> for more information on how to configure a data source (you will need a different <code>Connection URL</code>, <code>Driver class</code> and a different JDBC driver for database systems different from H2). 

	Now you can test connection.

5. The relational schema of the <code>books</code> database is as follows:
	<div class="center"> ![The books schema](http://www.inf.unibz.it/~ebotoeva/teaching/odbs1314/lab-06/img03.png) </div> 

6. Switch to the <code>Mapping manager</code> tab, select the datasource you added, and create the following  mapping:
	<div class="center"> ![Book collection mapping](http://www.inf.unibz.it/~ebotoeva/teaching/odbs1314/lab-06/img04.png) </div> 
	Note that here, <code>:</code> denotes the default prefix (the URI of your ontology), <code>a</code> is a predefined alias for the predicate <code>rdf:type</code>, <code>Book</code> is a concept name in our ontology (hence <code>:Book</code> is the URI of that concept). The triple <code>:book{bk_code} a :Book</code> asserts that the individuals identified by the string <code>:book{bk_code}</code> are instances of the concept <code>Book</code>. Moreover, <code>:bookTitle</code> is a data property in our ontology. More information about the mapping syntax can be found <a href="https://github.com/ontop/ontop/wiki/ObdalibObdaTurtlesyntax">here</a>.
	 
7. Now you can test your mapping. Switch to the <code>ontop SPARQL</code> tab, create a new query and call it Booktitles. In the <code>Query Editor</code> field write the query: 

	 <div style="margin-left:45px"><code>PREFIX : &lt;http://my.org/books#&gt;<br/>
	 SELECT * WHERE {?book a :Book; :bookTitle ?title}</code></div>

	 Then click on <code>Save Changes</code>, select the Quest reasoner and start it. Finally, execute your query. The result should look as follows: 
	 <div class="center"> ![Executing SPARQL query](http://www.inf.unibz.it/~ebotoeva/teaching/odbs1314/lab-06/img05.png) </div> 
	 Pay attention to your prefix. You can attach your default prefix by clicking on <code>Attach Prefixes</code>.

8. You can now extend your ontology and add other mappings so that you can reason about books, authors, book genres, editors, and ask complex queries, for instance, retrieve all authors and publication date of books with genre Horror.
