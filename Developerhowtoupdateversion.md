# How to update Version number 

* Update `pom.xml` files by Maven plugin:

```console
$ mvn versions:set -DnewVersion=2.0.0-SNAPSHOT 
```
* Update `/ontop/obdalib-core/src/main/resources/it/unibz/krdb/obda/utils/version.properties`

```
pluginVersion=2.0.0-SNAPSHOT
```
* Update `/ontop/obdalib-protege4/src/main/resources/plugin.xml`

```xml
<extension id="quest.reasoner.factory"
             point="org.protege.editor.owl.inference_reasonerfactory">
    <name value="Quest 2.0.0-SNAPSHOT (ontop)"/>
    <class value="it.unibz.krdb.obda.protege4.core.ProtegeOBDAOWLReformulationPlatformFactory"/>
</extension>
```

* Update the build script  `/ontop/build-release.sh`

```
export VERSION=2.0
export REVISION=0
```