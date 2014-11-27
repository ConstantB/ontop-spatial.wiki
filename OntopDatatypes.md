# Types in Ontop

## OWL2QL Datatypes
* rdfs:Literal
* xsd:decimal
* xsd:integer
* xsd:nonNegativeInteger
* xsd:string
* **xsd:dateTime**
This datatype describes instances identified by the combination of a date and a time in the format:

      [-]CCYY-MM-DDThh:mm:ss[Z|(+|-)hh:mm]

Not supported yet:

* **xsd:dateTimeStamp** a specific date and time in the format: 

       [-]CCYY-MM-DDThh:mm:ssZ | [-]CCYY-MM-DDThh:mm:ss(+|-)hh:mm 

Its only difference from dateTime is that the time zone expression is required at the end of the value. 

* rdf:PlainLiteral
* rdf:XMLLiteral
* owl:real
* owl:rational
* xsd:normalizedString
* xsd:token
* xsd:Name
* xsd:NCName
* xsd:NMTOKEN
* xsd:hexBinary
* xsd:base64Binary
* xsd:anyURI

Other supported datatypes not in OWL2QL Standard:

* xsd:double
* xsd:float 
* xsd:nonPositiveInteger
* xsd:positiveInteger
* xsd:negativeInteger
* xsd:long
* xsd:int
* xsd:unsignedInt
* xsd:boolean

## Ontop datatypes (Predicate COL_TYPE)
* UNSUPPORTED (-1)
* NULL (0)
* OBJECT (1)
* BNODE (2)
* LITERAL (3)
* LITERAL_LANG (-3)
* INTEGER (4)
* DECIMAL (5)
* DOUBLE (6)
* STRING (7)
* DATETIME (8)
* BOOLEAN (9)
* DATE (10)
* TIME (11)
* YEAR (12)
* LONG (13)
* FLOAT (14)
* NEGATIVE_INTEGER (15)
* NON_NEGATIVE_INTEGER (16)
* POSITIVE_INTEGER (17)
* NON_POSITIVE_INTEGER (18)
* INT (19)
* UNSIGNED_INT (20)

## Java SQL types
* VARCHAR
* CHAR
* LONGNVARCHAR
* LONGVARCHAR
* NVARCHAR
* NCHAR
* INTEGER
* BIGINT
* SMALLINT
* TINYINT
* NUMERIC
* DECIMAL
* FLOAT
* DOUBLE
* REAL
* DATE
* TIME
* TIMESTAMP
* BOOLEAN
* BIT
* CLOB
* OTHER	
		
## OWL2 ontology datatypes

## Database related types

## Translations inside Ontop

* From Java SQL to Ontop type (JDBCTypeMapper)
* From XSD to Ontop type (DatatypeFactoryImpl)
* From OWL2 datatype to Ontop type (OWLTypeMapper)
* From Java type to Database SQL (DialectAdapter classes)