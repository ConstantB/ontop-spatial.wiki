# How to release to a new version

###  Create a git branch for release

```console
$ git checkout develop
$ git branch release/v-number
$ git checkout release/v-number
```
### Update the version numbers

Update `version.properties`, `plugin.xml` and `build-release.sh` as in [How to update Version number](/ontop/ontop/wiki/Developerhowtoupdateversion)

### Build maven packages

```
$ mvn -DperformRelease=true release:clean

# Preparing the release will create the new tag in git, automatically checking in on your behalf. 
$ mvn -DperformRelease=true release:prepare

# stage the release
$ mvn release:perform 
```

### Run Build script from server

```console
$ ./build-release.sh 
```
### Test

### Upload the files

* Upload the files to the webDAV

* Stage the artifacts in sonatype
https://oss.sonatype.org 

 