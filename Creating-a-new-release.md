**NOTE: THESE INSTRUCTIONS ARE FOR DOING A RELEASE ONLY AND NOT FOR REGULAR COMMITS**

### NOTE: Releases should be done from **master** branch. 

# Testing

Before deploy verify code is working by invoking:

```Bash
mvn clean test install
```
All tests should pass

# Committing code

Before doing a release, the code must be assigned a new version, committed to github, and tagged in the github repo.  

First run **git tag** to find the latest version.  Pick the next highest version number.  The tags in github start with **v** because versions cannot start with numeric value.  

**git tag example:**

```Bash
$ git tag
v2.4.0
v2.3
```


**Update version of Probability Map Viewer**

Run **mvn versions:set** and when prompted set new version (basically what will be the tag name minus the **v** prefix)

```Bash
mvn versions:set
[INFO] Scanning for projects...
[INFO]                                                                         
[INFO] ------------------------------------------------------------------------
[INFO] Building probabilitymapviewer 2.4.1-RC
[INFO] ------------------------------------------------------------------------
[INFO] 
[INFO] --- versions-maven-plugin:2.3:set (default-cli) @ probabilitymapviewer ---
Enter the new version to set 2.4.1-RC: : 2.4.1-alpha
[INFO] Searching for local aggregator root...
[INFO] Local aggregation root: /home/churas/src/probabilitymapviewer
[INFO] Processing change of edu.ucsd.crbs.probabilitymapviewer:probabilitymapviewer:2.4.1-RC -> 2.4.1-alpha
[INFO] Processing edu.ucsd.crbs.probabilitymapviewer:probabilitymapviewer
[INFO]     Updating project edu.ucsd.crbs.probabilitymapviewer:probabilitymapviewer
[INFO]         from version 2.4.1-RC to 2.4.1-alpha
[INFO] 
[INFO] ------------------------------------------------------------------------
[INFO] BUILD SUCCESS
[INFO] ------------------------------------------------------------------------
[INFO] Total time: 28.678s
[INFO] Finished at: Tue Aug 09 16:15:38 PDT 2016
[INFO] Final Memory: 15M/605M
[INFO] ------------------------------------------------------------------------
```

Commit the above changes and push to **master**:

```Bash
git commit -m 'message...' pom.xml
git push origin master
```

# Tagging code

Now tag source with version:

```Bash
git tag -a v2.4.1-alpha -m 'Information describing release'
```

Don't worry if you screw up you can add commit more changes, push those changes and then perform **git tag** adding -f flag for change the tag (Warning: don't do this if you have pushed the tag which is the next step)

Push the tag to github:

```Bash
git push origin v2.4.1-alpha
```

The tag should be visible from github now.  If not something is wrong.

# Create cloudformation template for version

Run **make awsdist** to create cloudformation template for version of software. 

```Bash
make awsdist
```

# Release cloudformation template for version

```Bash
make release


# Create relase on github

* Go to https://github.com/crbs/probabilitymapviewer/releases

* **Draft** a new release setting the **tag** to the version just created off of the master branch. 

* Attach **target/probabilitymapviewer-<TAG NAME>-jar-with-dependencies.jar** file to the release and save changes

* Attach **dist/probabiltymapviewer-<TAG NAME>_basic_cloudformation.json file to the release and save changes

* When satisified click **Publish Release**
