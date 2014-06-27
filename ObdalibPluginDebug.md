# Run/Debug Protege Plugin from Eclipse

This page describe how to debug Protege Plugin of Ontop from Eclipse.

The version of Eclipse used in this document is Kepler.

**If you just want to test the plugin (without debugging), you only need to follow the first two steps and run protege as usual.**

## Download the protege bundle 

Download Protege bundle from the ontop website (http://ontop.inf.unibz.it/?page_id=11) and unzip it to e.g. `~/Downloads/Protege_4.3`

## Build the protege plugin

* cd to the directory of ontop and compile the ontop project
```console
$ cd ontop
$ mvn install -DskipTests
```

Be sure to set the JAVA_HOME environment variable. For Mac:
```console
$ vim .bash_profile 
Add this line:  export JAVA_HOME=$(/usr/libexec/java_home)
$ source .bash_profile
```

* create the protege plugin
```console
$ cd obdalib-protege41
$ mvn bundle:bundle -DskipTests
```

* copy the generated plugin into the Protege 
```console
$ cp target/it.unibz.inf.obda.p4plugin-1.11.0.jar ~/Downloads/Protege_4.3/plugins/
```

**Be sure that there is only one Protege plugin in the `plugins` directory of Protege**

**Note that every time you modify the code, you need to recompile the ontop project and re-generate the plugin**

## Config Eclipse 

Create new run configuration in Eclipse, call it "run protege" or similar.

Set the following arguments:

Project: ```ontop-protege4```

Main Class: ```org.protege.osgi.framework.Launcher```

[[attachments/ObdalibPluginDebug/screen1.png]]

Set the VM args to 

```
-Dosgi.clean=true
-Dlog4j.configuration=file:log4j.xml
-Dorg.protege.allow.directory.bundles=true
-Dorg.protege.plugin.extra="${workspace_loc:ontop-protege4}\target\classes"
-Xmx3072m
```

[[attachments/ObdalibPluginDebug/screen2.png]]

Add two jars from Protege to the classpath

[[attachments/ObdalibPluginDebug/screen3.png]]

## Debug / Run

Now you can debug/run the protege plugin. If you see the following warning, simply ignore it.

[[attachments/ObdalibPluginDebug/screen4.png]]

You can set the breakpoint in Eclipse like in the following screen shot.

[[attachments/ObdalibPluginDebug/screen5.png]]

