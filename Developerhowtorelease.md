# How to release to a new version

*  Git branch `release/v-number` from `develop`

* Run Build script from server
```console
 $ ./build-release.sh 
```
* Test

* Git Tag 
Git Tag from `release/v-number`, and merge the tag `release/v-number` to the `develop` and `master`

* Upload the files to the webDAV

* Deploy to the central Maven repo
```
mvn -DperformRelease=true ...
```

 
