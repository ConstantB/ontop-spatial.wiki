#### This page describes the state of the [W3c R2RML Compliance tests](http://www.w3.org/2001/sw/rdb2rdf/test-cases/) executed with ontop system.

Currently we are able to execute all the tests, _except_ the ones presented below.

* **D009**
[Generation of triples from foreign key relations](http://www.w3.org/2001/sw/rdb2rdf/test-cases/#R2RMLTC0009a)

_Reason._ This test produces joint mapping SQL query and the variables in the ontop mapping axiom need to be renamed. 

* **D009** 
[Generation of triples to multiple graphs](http://www.w3.org/2001/sw/rdb2rdf/test-cases/#R2RMLTC0009b)

_Reason._ Multiple graphs are not supported.

* **D010** 
[Template with table columns with special chars and backslashes](http://www.w3.org/2001/sw/rdb2rdf/test-cases/#R2RMLTC0010c)

_Reason._ Template uses special characters, which are reserved in ontop for placeholders (such as {} ).
