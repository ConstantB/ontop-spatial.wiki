1. Install <a href="https://www.eclipse.org/downloads/">Eclipse</a>, then on Eclipse Marketplace install plugin Maven Integration for Eclipse (Juno).

2. Create a new Maven Project via <code>File -> New -> Other -> Maven -> Maven Project</code>, for instance
	<div class="center"> [[attachments/EasyTutorialEclipse/img01.png]][[attachments/EasyTutorialEclipse/img02.png]]</div> 
	
3. Download the <a href="attachments/EasyTutorialEclipse/eclipse_files.zip">archive</a>. Replace the created default <code>pom.xml</code> file with the downloaded file. Copy directory <code>example</code> to <code>src/main/resources</code>. Copy <code>QuestOWLExample.java</code> to <code>src/main/java</code>, and fix the compilation error as Eclipse suggests: move <code>QuestOWLExample.java</code> to package <code>org.semanticweb.ontop.examples</code>. The structure of you project should be as follows:
	<div class="center"> [[attachments/EasyTutorialEclipse/img03.png]] </div> 
	
4. You can now run <code>QuestOWLExample.java</code> as a Java application. You will get the answers to <code>sparqlQuery</code> defined in the code. Also, you will get the SQL unfolding of that SPARQL query.

This simple example shows you how to use the ontop API. If you are going to develop a Java application for your project, you should probably start from this example.
	      