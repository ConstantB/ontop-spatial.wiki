

This installation use THIS products. When we tried to use different versions, they did not work together. For instance, Teiid 8.8 with Jboss 6.3 or  Teiid Designer with Eclipse Luna.
 
Java 1.7

teiid-8.8.1
jboss-eap-6.1

teiid-designer-8.5.0
Eclipse Kepler


$ rsync -a  teiid-8.8.1-jboss-dist/* jboss-eap-6.1/


$ ./standalone.sh --server-config=standalone-teiid.xml



http://teiiddesigner.jboss.org/downloads