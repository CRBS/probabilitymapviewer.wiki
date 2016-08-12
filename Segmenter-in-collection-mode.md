[imagemagick]: http://www.imagemagick.org/
[matlabruntime]: http://www.mathworks.com/products/compiler/mcr/
[java]: https://www.oracle.com/java/index.html
[imod]: http://bio3d.colorado.edu/imod/download.html
[wget]: https://en.wikipedia.org/wiki/Wget

This page contains instructions on running Segmenter in collection mode.

### Requirements to run this tutorial

* Centos 6+, Ubuntu 12+, and most other linux distributions should work
* [Java][java] 7+ **(jdk to build)**
* [Image Magick][imagemagick] command line programs (namely **convert**)
* Internet connection
* Web browser.  This tutorial was tested on Chrome 52 on linux.
* [Wget][wget]

### Step 1) Install [MATLAB compiled runtime][matlabruntime]

[Instructions can be found here](Installing-Matlab-Compiled-Runtime)

### Step 2) Install [IMOD][imod]

Download imod from: http://bio3d.colorado.edu/imod

or via command line (Works for Linux only) and follow installation instructions:

```Bash
wget http://bio3d.colorado.edu/imod/AMD64-RHEL5/imod_4.7.15_RHEL6-64_CUDA6.0.csh
chmod a+x imod_4.7.15_RHEL6-64_CUDA6.0.csh
sudo ./imod_4.7.15_RHEL6-64_CUDA6.0.csh -yes
```

### Step 3) Download Segmenter

[Instructions can be found here](Download-Segmenter)

### Step 4) Download and create example collection slice

This step does a two things, first it downloads [example.png](images/example.png) and tiles it using [ImageMagick's convert][imagemagick] command. Second a trained CHM model is downloaded and extracted.  This later step is needed cause collection mode does not yet support adding CHM models from the web interface.  

```Bash
wget https://github.com/CRBS/segmenter/wiki/images/example.png
mkdir -p collection/slice_000
echo "name=mycollection" > collection/readme.props
convert example.png -crop 128x128 -set filename:tile "r%[fx:page.y/128]_c%[fx:page.x/128]" +repage +adjoin "collection/slice_000/0-%[filename:tile].png"
wget https://github.com/CRBS/segmenter/wiki/data/mitod8l2s2.tar.gz
tar -zxf mitod8l2s2.tar.gz
```

### Step 5) Launch Segmenter

```Bash
java -jar segmenter-2.4.0-SNAPSHOT-jar-with-dependencies.jar --inputimage collection/ --matlab /usr/local/MATLAB/MATLAB_Compiler_Runtime/v81 --disableanalyzingtile --imageheight 4000 --imagewidth 5500 --cores 1 --expectedslices 1000 --collectiondelay 240 --collectionmode --custom mitod8l2s2/,Mitochondria_D8,red,chm
```

### Step 6) View Segmenter in browser

Launch browser and go to: [http://localhost:8080](http://localhost:8080)
which should bring a page that looks like the following:

# TODO: NEED TO FINISH CAUSE RIGHT NOW SEGMENTER WILL DISPLAY WITH NO TRAINED MODELS