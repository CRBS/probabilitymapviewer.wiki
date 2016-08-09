[imagemagick]: http://www.imagemagick.org/
[matlabruntime]: http://www.mathworks.com/products/compiler/mcr/
This page provides instructions on running Segmenter in single image analysis mode which just performs segmentation on a single tiled image.

The instructions below utilize an example EM image that can be found [here](images/example.png)

### Step 1) Install [MATLAB compiled runtime][matlabruntime]

Go to [MATLAB compiled runtime page][matlabruntime] and download **R2013a (8.1)** for your operating system. (Circled in red for **Linux**)

![MCR download page](images/mcrdownloadpage.png)

On **Linux**, assuming user has **sudo** rights and matlab does **not** change the download url, this should run the installer:

```Bash
wget http://www.mathworks.com/supportfiles/MCR_Runtime/R2013a/MCR_R2013a_glnxa64_installer.zip
unzip MCR_R2013a_glnxa64_installer.zip -d mcr
cd mcr
sudo ./install
```

### Step 2) Download Segmenter

Visit: https://github.com/CRBS/segmenter/releases and download latest release of segmenter.  Instructions below are for **2.4.0**

```Bash
wget https://github.com/CRBS/segmenter/releases/download/v2.4.0/segmenter-2.4.0-SNAPSHOT-jar-with-dependencies.jar
```

### Step 3) Tile image

This step downloads [example.png](images/example.png) and tiles it using [ImageMagick's convert][imagemagick] command

```Bash
wget https://github.com/CRBS/segmenter/wiki/images/example.png
mkdir tiles
convert example.png -crop 128x128 -set filename:tile "r%[fx:page.y/128]_c%[fx:page.x/128]" +repage +adjoin "tiles/0-%[filename:tile].png"
```

### Step 4) Launch Segmenter

```Bash
java -jar segmenter-2.4.0-SNAPSHOT-jar-with-dependencies.jar --inputimage tiles/ --matlab /usr/local/MATLAB/MATLAB_Compiler_Runtime/v81 --disableanalyzingtile --imageheight 4000 --imagewidth 5500
```

### Step 5) View Segmenter in browser

Launch browser and go to: [http://localhost:8080](http://localhost:8080)