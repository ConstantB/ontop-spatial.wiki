# Types in Ontop

## OWL2QL Datatypes
* rdfs:Literal
Every literal in RDF is an instance of rdfs:Literal, every XML Schema data is also an instance of rdfs:Literal.

* xsd:decimal
It represents a subset of the real numbers, which can be represented by decimal numerals. Precision is not reflected in this value space.

* **xsd:integer**
It is derived from decimal by fixing the value of fractionDigits to be 0 and disallowing the trailing decimal point.

* **xsd:nonNegativeInteger**
It is derived from integer by setting the value of maxInclusive to be 0.

* **xsd:string**
The string datatype represents character strings in XML.

* **xsd:dateTime**
This datatype describes instances identified by the combination of a date and a time in the format:

      [-]CCYY-MM-DDThh:mm:ss[Z|(+|-)hh:mm]

Not supported yet:

* **xsd:dateTimeStamp** a specific date and time in the format: 

       [-]CCYY-MM-DDThh:mm:ssZ | [-]CCYY-MM-DDThh:mm:ss(+|-)hh:mm 

Its only difference from dateTime is that the time zone expression is required at the end of the value. 

* **rdf:PlainLiteral**
An rdf:PlainLiteral lexical form is a string of the form "abc@langTag" where "abc" is an arbitrary (possibly empty) string, and "langTag" is either the empty string or a (not necessarily lowercase) language tag.
If no information is specified for a string, we refer to rdfs:PlainLiteral

* **rdf:XMLLiteral**
The class rdf:XMLLiteral is a subclass of rdfs:Literal and a class of all XML Schema data, which includes xsd:string and xsd:decimal and so on.

* owl:real
* owl:rational

* **xsd:normalizedString**
It represents white space normalized strings.  It is the set of strings that do not contain the carriage return (#xD), line feed (#xA) nor tab (#x9) characters. The basic type is string.

* **xsd:token**
It represents tokenized strings. It is the set of strings that do not contain the carriage return (#xD), line feed (#xA) nor tab (#x9) characters, that have no leading or trailing spaces (#x20) and that have no internal sequences of two or more spaces. The basic type is normalizedString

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
* XSD_DECIMAL
* XSD_STRING
* XSD_INTEGER
* XSD_NON_NEGATIVE_INTEGER
* XSD_DATE_TIME
* XSD_INT
* XSD_POSITIVE_INTEGER
* XSD_NEGATIVE_INTEGER
* XSD_NON_POSITIVE_INTEGER
* XSD_UNSIGNED_INT
* XSD_DOUBLE
* XSD_FLOAT
* XSD_LONG
* XSD_BOOLEAN
* RDF_PLAIN_LITERAL
* RDFS_LITERAL
* XSD_DATE_TIME_STAMP

## Database related types

See [[ObdalibQuestDataTypes]] for cross compatibility.

## Translations inside Ontop

### From Java JDBC SQL to Ontop types (JDBCTypeMapper)
* VARCHAR --> LITERAL
* CHAR --> LITERAL 
* LONGNVARCHAR --> LITERAL
* LONGVARCHAR --> LITERAL
* NVARCHAR --> LITERAL
* NCHAR --> LITERAL
* INTEGER --> INTEGER (INT?)
* BIGINT --> INTEGER
* SMALLINT -> INTEGER
* TINYINT -> INTEGER
* NUMERIC -> DECIMAL
* DECIMAL -> DECIMAL
* FLOAT -> DOUBLE (FLOAT?)
* DOUBLE -> DOUBLE
* REAL -> DOUBLE
* DATE -> DATE
* TIME -> TIME
* TIMESTAMP -> DATETIME
* BOOLEAN -> BOOLEAN
* BIT -> BOOLEAN
* CLOB -> LITERAL
* OTHER	-> LITERAL

### From XSD to Ontop type (DatatypeFactoryImpl)

### From OWL2 datatype to Ontop type (OWLTypeMapper)

### From Java type to Database SQL (DialectAdapter classes)