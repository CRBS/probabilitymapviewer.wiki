[s3]: https://aws.amazon.com/s3

**NOTE: THESE INSTRUCTIONS ARE FOR DOING A RELEASE ONLY AND NOT FOR REGULAR COMMITS**

### NOTE: Releases should be done from **master** branch. 

# Testing

Before deploy verify code is working by invoking:

```Bash
mvn clean test install
```
All tests should pass

Also its a good idea to check code coverage of tests by running:

```Bash
make coverage
```

**Update version of Probability Map Viewer**

Before doing a release code must be committed and the version of the software, must be unique cause the release step will create a **git** tag. Development versions can have a suffix such as **rc#** or **dev#** ie rc1 or dev1.

Run **make updateversion** (which runs mvn versions:set) and when prompted set new version (basically what will be the tag name minus the **v** prefix)

```Bash
mvn versions:set
```

**Output:**

```Bash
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

# Create distribution and check

Run this command to make the distribution which creates a modified **README.md** along with the **jar** and CloudFormation json file.

```Bash
make dist
```

Check the **dist/** directory and make sure versions are set properly in **README.md** and in **json** file.

# Upload CloudFormation template and update README.md 

Run this command which commits the changes in **dist/README.md** to the current working branch and uploads via
[S3][s3] the cloudformation template. 

```Bash
make release
```

# Create release on github

* Go to https://github.com/crbs/probabilitymapviewer/releases

* **Draft** a new release setting the **tag** to the version just created off of the master branch. 

* Attach **target/probabilitymapviewer-\<TAG NAME\>-jar-with-dependencies.jar** file to the release and save changes

* Attach **dist/probabiltymapviewer-\<TAG NAME\>_basic_cloudformation.json** file to the release and save changes

* When satisified click **Publish Release**
