[QueryItem="Q1"]
PREFIX owl: <http://www.w3.org/2002/07/owl#>
PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> 
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#> 
PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
PREFIX : <http://www.semanticweb.org/ontologies/2011/10/iLogOntology.owl#>  

# ordini arrivati a destinazione ma in ritardo (Base Giornaliera Assoluta)
# 

SELECT DISTINCT ?order
WHERE
{
?order :relatesToITU ?itu;
	:satisfies ?req;
	:hasITUArrival ?terminal.
?ituEvent :happensToITU ?itu;
	a :Unloading;
	:takesPlaceAt ?terminal;
	:hasEventTime ?realtime.
?req :hasRequestDate ?date.
FILTER((?realtime) != (?date) &&
(?date)<('2011-11-12T00:00:00.000Z') &&
(?date)>=('2011-11-11T00:00:00.000Z'))
}
ORDER BY ?order

[QueryItem="Q2"]
PREFIX owl: <http://www.w3.org/2002/07/owl#>
PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> 
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#> 
PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
PREFIX : <http://www.semanticweb.org/ontologies/2011/10/iLogOntology.owl#>
PREFIX sparqldl:<http://pellet.owldl.com/ns/sdle#>

# terminal e rispettive movimentazioni
# e' piu' veloce commentando ITU e Terminal (tanto non possono non esserlo)

SELECT DISTINCT ?terminal  ?itu
WHERE {
?event a :ITUEvent;
 :takesPlaceAt ?terminal;
 :happensToITU ?itu;
 :hasEventTime ?time.
FILTER(?time < "2011-11-12T00:00:00.000Z"^^xsd:dateTime)}
ORDER BY ?terminal

[QueryItem="Q4"]
PREFIX owl: <http://www.w3.org/2002/07/owl#>
PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> 
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#> 
PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
PREFIX : <http://www.semanticweb.org/ontologies/2011/10/iLogOntology.owl#>  

# treni arrivati in ritardo

SELECT ?train ?tempo_partenza ?durata_schedulata ?tempo_arrivo
WHERE {
?train :isAssignedToRoute ?route.
?route :hasDestination ?stop.
?stop :hasScheduledStopTerminal ?terminal;
	:hasScheduledTime ?durata_schedulata.
?arrival :takesPlaceAt ?terminal;
	a :TrainArrival;
	:happensToTrain ?train;
	:hasEventTime ?tempo_arrivo.
?partenza a :TrainDeparture;
	:happensToTrain ?train;
	:hasEventTime ?tempo_partenza.
FILTER ((?tempo_arrivo)>=(?tempo_partenza) &&
(?tempo_arrivo)>='2011-11-11T00:00:00.000Z'^^xsd:dateTime).
}
ORDER BY ?train

[QueryItem="Q5"]
PREFIX owl: <http://www.w3.org/2002/07/owl#>
PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> 
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#> 
PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
PREFIX : <http://www.semanticweb.org/ontologies/2011/10/iLogOntology.owl#>  

# terminal senza nessun TrainPassage [ossia, terminal non di transito] (utilizzo del terminal)

SELECT DISTINCT ?terminal
WHERE {
?event :takesPlaceAt ?terminal;
	:hasEventTime ?time.
FILTER( (?time >= '2011-11-11T14:00:00.000Z'^^xsd:dateTime) &&
	 (?time <= '2011-11-11T15:00:00.000Z'^^xsd:dateTime))
OPTIONAL {
?passage :takesPlaceAt ?terminal;
	:hasEventTime ?time2;
	a :TrainPassage.
FILTER( (?time2 >= '2011-11-11T14:00:00.000Z'^^xsd:dateTime) &&
	 (?time2 <= '2011-11-11T15:00:00.000Z'^^xsd:dateTime))
}
FILTER (!bound(?passage))
}
ORDER BY ?terminal

[QueryItem="Q6"]
PREFIX owl: <http://www.w3.org/2002/07/owl#>
PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> 
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#> 
PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
PREFIX : <http://www.semanticweb.org/ontologies/2011/10/iLogOntology.owl#>  


# customer che hanno ordini inevasi (eventualmente contare) (ILOG)
# qui un ordine inevaso e' un ordine il cui ITU non e' stato scaricato dove l'ordine dice che deve andare

SELECT DISTINCT ?customer
WHERE {
?customer :requests ?req.
?req :containsITU ?itu;
	:hasRequestDate ?date1.
?order :relatesToITU ?itu;
	:hasITUArrival ?terminal.
FILTER((?date1) <= '2011-11-11'^^xsd:dateTime).
OPTIONAL {
	?event :happensToITU ?itu;
	a :Unloading;
	:takesPlaceAt ?terminal;
	:hasEventTime ?date2.
FILTER((?date2) < '2011-11-13'^^xsd:dateTime).
}
FILTER (!bound(?event)).
}
ORDER BY ?customer

[QueryItem="Q7"]
PREFIX owl: <http://www.w3.org/2002/07/owl#>
PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> 
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#> 
PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
PREFIX : <http://www.semanticweb.org/ontologies/2011/10/iLogOntology.owl#>  
PREFIX sparqldl:<http://pellet.owldl.com/ns/sdle#>

# itu scaricati e caricati in ogni terminal in un intervallo di tempo (ILOG)

SELECT ?event
WHERE {

	{?event   :happensToITU ?itu;
		 :takesPlaceAt ?terminal;
		 a :Loading;
		 :hasEventTime ?date.
	FILTER (?date > "2011-11-11T12:00:00.000Z"^^xsd:dateTime
		&& ?date < "2011-11-11T13:00:00.000Z"^^xsd:dateTime).
		
	}
UNION
	{?event   :happensToITU ?itu;
		 :takesPlaceAt ?terminal;
		 a :Unloading;
		 :hasEventTime ?date.
	FILTER (?date > "2011-11-11T12:00:00.000Z"^^xsd:dateTime
		&& ?date < "2011-11-11T13:00:00.000Z"^^xsd:dateTime).
	}
}

[QueryItem="Q8"]
PREFIX owl: <http://www.w3.org/2002/07/owl#>
PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> 
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#> 
PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
PREFIX : <http://www.semanticweb.org/ontologies/2011/10/iLogOntology.owl#>  

#  customer che ordinano la spedizione di almeno N itu

SELECT ?customer ?itu
WHERE {
?customer :requests ?req.
?req :containsITU  ?itu;
	:hasRequestDate ?date.
FILTER((?date) >= "2011-11-11"^^xsd:dateTime &&
                    ?date < "2011-11-12"^^xsd:dateTime). 
}
ORDER BY ?customer

[QueryItem="Q10"]
PREFIX owl: <http://www.w3.org/2002/07/owl#>
PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> 
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#> 
PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
PREFIX : <http://www.semanticweb.org/ontologies/2011/10/iLogOntology.owl#>  

# Quanti ITU passano su una particolare route (ILOG)
# 

SELECT DISTINCT ?route ?itu
WHERE {
?ituevent1 :happensToITU ?itu;
	:happensOnTrain ?train;
	:hasEventTime ?time1.
?ituevent2 :happensToITU ?itu;
	:happensOnTrain ?train;
	:hasEventTime ?time2.
?train :isAssignedToRoute ?route.
FILTER(?ituevent1!=?ituevent2 && ?time1 <= "2011-11-11T12:00:00.000Z"^^xsd:dateTime && ?time2 <= "2011-11-11T12:00:00.000Z"^^xsd:dateTime)
}
ORDER BY ?route ?itu
