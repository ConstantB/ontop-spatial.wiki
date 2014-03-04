#  Using Ontop as Maven dependencies

Since the release of version 1.10, Ontop has been deployed to the central maven repository.

All artifacts have the groupId `it.unibz.inf.ontop`.

The artifactsId's are `ontop`, `ontop-obdalib-core`,  `ontop-obdalib-owlapi3`, `ontop-obdalib-protege4`, `ontop-obdalib-sesame`,  `ontop-quest-db`, `ontop-quest-owlapi3`, `ontop-quest-sesame`,  `ontop-reformulation-core`.

You may want to check the up-to-date info at the following link:

https://oss.sonatype.org/index.html#nexus-search;quick~ontop

For instance, if you want to use the owlapi interface of Ontop, put the following in your pom.xml:

```xml
<dependency>
	<groupId>it.unibz.inf.ontop</groupId>
	<artifactId>ontop-quest-owlapi3</artifactId>
	<version>1.11.0</version>
</dependency>
```

If you want to use the sesame API interface of Ontop, use the following:

```xml
<dependency>
	<groupId>it.unibz.inf.ontop</groupId>
	<artifactId>ontop-quest-sesame</artifactId>
	<version>1.11.0</version>
</dependency>
```

## A complete example

For a complete example, please visit https://github.com/ontop/ontop-examples .


