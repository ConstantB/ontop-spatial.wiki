[QueryItem="T1"]
PREFIX : <http://obda.inf.unibz.it/university/enrollment.owl#>
PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
select distinct $name $semester $year $grade where {
   $a :courseName "Semantic Web Technology" .
   $b :hasCourse $a; :score $grade .
   $b :hasSemester $c . $c :semesterYear $year; :semesterCount $semester .
   $d :applies $b; :lastName $name
}

[QueryItem="T2"]
PREFIX : <http://obda.inf.unibz.it/university/enrollment.owl#>
PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
select distinct $name $semester $year $grade where {
   $a :lastName "Smith"; :applies $b .
   $b :hasCourse $c; :hasSemester $d; :score $grade .
   $c :courseName $name .
   $d :semesterCount $semester; :semesterYear $year
}
