package org.semanticweb.obda;

import it.unibz.krdb.obda.gui.swing.exception.InvalidMappingException;
import it.unibz.krdb.obda.gui.swing.exception.InvalidPredicateDeclarationException;
import it.unibz.krdb.obda.io.ModelIOManager;
import it.unibz.krdb.obda.model.OBDADataFactory;
import it.unibz.krdb.obda.model.OBDAException;
import it.unibz.krdb.obda.model.OBDAModel;
import it.unibz.krdb.obda.model.impl.OBDADataFactoryImpl;
import it.unibz.krdb.obda.owlapi3.OWLConnection;
import it.unibz.krdb.obda.owlapi3.OWLResultSet;
import it.unibz.krdb.obda.owlapi3.OWLStatement;
import it.unibz.krdb.obda.owlrefplatform.core.QuestConstants;
import it.unibz.krdb.obda.owlrefplatform.core.QuestPreferences;
import it.unibz.krdb.obda.owlrefplatform.owlapi3.QuestOWL;
import it.unibz.krdb.obda.owlrefplatform.owlapi3.QuestOWLFactory;
import it.unibz.krdb.obda.owlrefplatform.owlapi3.QuestOWLStatement;

import java.io.File;
import java.io.IOException;

import org.semanticweb.owlapi.apibinding.OWLManager;
import org.semanticweb.owlapi.model.OWLException;
import org.semanticweb.owlapi.model.OWLObject;
import org.semanticweb.owlapi.model.OWLOntology;
import org.semanticweb.owlapi.model.OWLOntologyManager;
import org.semanticweb.owlapi.reasoner.SimpleConfiguration;

/***
 * A very simple example that shows how to load and ontology with mappings into
 * Quest, and to query using SPARQL to then browse the results.
 * 
 * @author mariano
 * 
 */
public class QuestOWLQueryTest {

	final String owlfile = "/Users/mariano/Downloads/tutorials/exampleBooks.owl";
	final String obdafile = "/Users/mariano/Downloads/tutorials/exampleBooks.obda";

	public void executeQueries() throws OWLException, IOException,
			InvalidMappingException, OBDAException,
			InvalidPredicateDeclarationException {

		/*
		 * Loading the OWL ontology from the file as with normal OWLReasoners
		 */
		OWLOntologyManager manager = OWLManager.createOWLOntologyManager();
		OWLOntology ontology = manager
				.loadOntologyFromOntologyDocument((new File(owlfile)));

		/*
		 * Loading the OBDA model (database declaration and mappings) from the
		 * .obda file (this code will change in the future)
		 */
		OBDADataFactory fac = OBDADataFactoryImpl.getInstance();
		OBDAModel obdaModel = fac.getOBDAModel();
		ModelIOManager ioManager = new ModelIOManager(obdaModel);
		ioManager.load(obdafile);

		/*
		 * Preparing the configuration for the new Quest instance, we need to
		 * make sure it will be setup for "virtual ABox mode"
		 */
		QuestPreferences p = new QuestPreferences();
		p.setCurrentValueOf(QuestPreferences.ABOX_MODE, QuestConstants.VIRTUAL);

		/*
		 * Creating the instance of the reasoner using the factory. Remember
		 * that the RDBMS that contains the data must be already running and
		 * accepting connections. The HelloWorld and Books tutorials at our wiki
		 * show you how to do this.
		 */
		QuestOWLFactory factory = new QuestOWLFactory();
		factory.setOBDAController(obdaModel);
		factory.setPreferenceHolder(p);
		QuestOWL reasoner = (QuestOWL) factory.createReasoner(ontology,
				new SimpleConfiguration());

		/*
		 * Now we are ready to query. Querying is done as with JDBC. First we
		 * get a connection, from the connection we get a Statement and using
		 * the statement we query.
		 */
		OWLConnection conn = reasoner.getConnection();
		OWLStatement st = conn.createStatement();

		String query1 = "PREFIX : <http://meraka/moss/exampleBooks.owl#> SELECT DISTINCT ?x ?title ?author ?genre ?edition WHERE {  ?x a :Book; :title ?title; :genre ?genre; :writtenBy ?y; :hasEdition ?z. ?y a :Author; :name ?author. ?z a :Edition; :editionNumber ?edition}";

		try {

			OWLResultSet rs = st.execute(query1);
			int columnCount = rs.getColumCount();
			/*
			 * Scroll through the result until no more results are available.
			 */
			while (rs.nextRow()) {
				for (int column = 1; column <= columnCount; column++) {

					/*
					 * Now we fetch the actual values using getOWLObject(). We
					 * can do it by column number or by column name.
					 * 
					 * The value return by getOWLObject is an OWLObject. In
					 * particular, Quest can return the following specific
					 * types: - OWLIndividual - OWLNamedIndividual -
					 * OWLAnonymousIndividual - OWLLiteral
					 */
					OWLObject binding = rs.getOWLObject(column);
					System.out.print(binding.toString() + ", ");
				}
				System.out.print("\n");
			}
			/*
			 * Closing the result
			 */
			rs.close();

			System.out
					.println("##################################################################");
			System.out
					.println("##################################################################");
			System.out
					.println("##################################################################");

			/*
			 * It is also possible to get the SQL query used by Quest to get the
			 * results. We first need to cast the Statement to get access to the
			 * method.
			 */

			QuestOWLStatement qst = (QuestOWLStatement) st;
			String sqlquery = qst.getUnfolding(query1);

			System.out.println("The SQL query:");
			System.out.println(sqlquery);

		} catch (OWLException e) {
			throw e;
		} finally {

			/*
			 * When we finish we need to make sure to close the statement and
			 * the connections we have used, as well as the Quest instance.
			 * Otherwise JDBC connections will be left open on your server.
			 */

			try {
				st.close();
			} catch (Exception e) {

			}

			try {
				conn.close();
			} catch (Exception e) {

			}

			try {
				reasoner.dispose();
			} catch (Exception e) {

			}

		}
	}

	public static void main(String[] args) {
		try {
			QuestOWLQueryTest test = new QuestOWLQueryTest();
			test.executeQueries();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

}
