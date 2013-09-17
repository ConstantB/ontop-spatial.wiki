package inf.unibz.ontop.sesame.tests.general;

import static org.junit.Assert.*;

import java.io.File;
import java.util.List;
import java.util.Set;

import org.junit.Test;
import org.openrdf.model.Literal;
import org.openrdf.model.Statement;
import org.openrdf.model.Value;
import org.openrdf.query.BindingSet;
import org.openrdf.query.BooleanQuery;
import org.openrdf.query.GraphQuery;
import org.openrdf.query.GraphQueryResult;
import org.openrdf.query.QueryLanguage;
import org.openrdf.query.TupleQuery;
import org.openrdf.query.TupleQueryResult;
import org.openrdf.repository.Repository;
import org.openrdf.repository.RepositoryConnection;
import org.openrdf.rio.RDFFormat;

import sesameWrapper.SesameClassicInMemoryRepo;

public class SesameInMemoryTest {

	@Test
	public void test() {

		try {
			//create repository and its connection
			RepositoryConnection con = null;
			Repository repo = null;
			
			String baseURI = "http://www.semanticweb.org/ontologies/Book.owl#";

			// create a sesame in-memory repository
			String owlfile = "C:/Project/Test Cases/Book.owl";

			//create a Quest Sesame Classic In-memory Repository giving name, owl-file, 
			// existential reasoning [true|false], rewriting technique [TreeWitness|Default]
			repo = new SesameClassicInMemoryRepo("my_name", owlfile, false,	"TreeWitness");
			
			//Repositories always must be initialized first
			repo.initialize();
			
			//Get the repository connection
			con = repo.getConnection();

			
			//Add RDF data to repo
			File file = new File("C:/Project/Test Cases/BookData.owl");
			System.out.println("Add from file.");
			con.add(file, baseURI, RDFFormat.RDFXML);

			
			
			// query the repository using the connection
			String queryString = "PREFIX : <http://www.semanticweb.org/ontologies/Book.owl#>\n "
					+ "SELECT ?x ?y WHERE { ?x a :Book; :title ?y } ";
			
			TupleQuery tupleQuery = (con).prepareTupleQuery(QueryLanguage.SPARQL, queryString);
			TupleQueryResult result = tupleQuery.evaluate();

			//get the binding names and print out
			List<String> bindingNames = result.getBindingNames();
			System.out.println(bindingNames);
			
			while (result.hasNext()) {
				//get next bindingSet from result
				BindingSet bindingSet = result.next();
				
				//for each binding get value and printout
				for (String binding : bindingNames)
				{
					Value value = bindingSet.getValue(binding);
					System.out.println(value.toString());
				}
			}
			//Close result set to release resources
			result.close();

			
			
			
			//Execute CONSTRUCT query
			String graphQueryString = "PREFIX : <http://www.semanticweb.org/ontologies/Book.owl#>\n" +
					"CONSTRUCT {?x a :Novel} WHERE {?x a :Book} ";
			GraphQuery graphQuery = (con).prepareGraphQuery(QueryLanguage.SPARQL, graphQueryString);
			GraphQueryResult graphResult = graphQuery.evaluate();

			while (result.hasNext()) {
				//The result of graph queries are statements
				Statement st = graphResult.next();
				System.out.println(st.toString());
			}
			//Close result set to release resources
			graphResult.close();

			
			
			
			//Execute BOOLEAN query
			String boolQueryString = "PREFIX : <http://www.semanticweb.org/ontologies/Book.owl#>\n "
					+ "ASK {?x :author \"Jules Verne\"} ";
			BooleanQuery boolQuery = (con).prepareBooleanQuery(QueryLanguage.SPARQL, boolQueryString);
			boolean boolResult = boolQuery.evaluate();

			//Print out result - boolean
			System.out.println("Result: "+boolResult);

			
			
			// Finally close connection to release resources
			System.out.println("Closing...");
			con.close();
			System.out.println("Done.");
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

}
