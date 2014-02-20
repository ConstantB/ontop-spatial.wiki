# Run/Debug Protege Plugin from Eclipse

Create new run configuration in Eclipse, call it "run ontoPro" or similar.
Set the following arguments:

Project: ```obdalib-protege41```

Main Class: ```org.protege.osgi.framework.Launcher```

[[attachments/ObdalibPluginDebug/screen1.png]]

Set the VM args to 

````
-Dosgi.clean=true
-Dlog4j.configuration=file:log4j.xml
-Dorg.protege.allow.directory.bundles=true
-Dorg.protege.plugin.extra="${workspace_loc:obdalib-protege41}\target\classes"
-Xmx3072m
````

[[attachments/ObdalibPluginDebug/screen2.png]]

Attach two jars from Protege

[[attachments/ObdalibPluginDebug/screen3.png]]

From command line do the following:

```
cd /ontop/obdalib-protege41
mkdir plugin-runtime
cd ..
mvn install -DskipTests
cd obdalib-protege41
mvn bundle:bundle -DskipTests
```

Unzip `it.unibz.inf.obda.p4plugin-1.9.jar` in a temporary folder.

Copy all jars and the META-INF folder into plugin-runtime.

From Eclipse, right click on the protege package module, build path -> link source folder plugin-runtime.

Create new link source folder for each project module that is needed as a dependency for the Protege plugin: 

one for `src/main/java` -> call it `<module>-java`, and one for src/main/resources -> call it `<module>-resources`.