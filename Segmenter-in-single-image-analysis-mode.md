[imagemagick]: http://www.imagemagick.org/
[matlabruntime]: http://www.mathworks.com/products/compiler/mcr/
[java]: https://www.oracle.com/java/index.html

This page provides a tutorial on running Segmenter in single image analysis mode which just performs segmentation on a single tiled image.

### Requirements to run this tutorial

* Centos 6+, Ubuntu 12+, and most other linux distributions should work
* [Java][java] 7+ **(jdk to build)**
* [Image Magick][imagemagick] command line programs (namely **convert**)
* Internet connection
* Web browser.  This tutorial was tested on Chrome 52 on linux.
* sudo to install [MATLAB compiled runtime][matlabruntime], but it can also be installed in a non super user directory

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
which should bring a page that looks like the following:

![initial page](images/initialscreen.png)

Click on the layer icon (3 squares pancaked together in upper left corner) which can be seen in the image above.

Select the **Base image** radio button to display the tiled image as seen below:

![image shown](images/baseimage.png)

Image should now be visible as seen below:

![image shown](images/imageshown.png)


### Step 6) Add CHM segmentation

On left side of display click on **Green** plus sign icon to add a CHM segmentation layer. Doing this will display a menu as seen below. Choose **mitochrondrion_D8_L2_S2** Pick a color and click **Add**

![add model](images/addmodel.png)

### Step 7) Display CHM segmentation

Click on layer icon again and click the checkbox for the newly added layer **mitochrondion_D8_L2_S2** this should add the overlay as seen below:

![overlay added](images/modeladded.png)

The solid colored overlays are those to be analyzed.  After 10-20 seconds the segmentations will replace the solid colored overlays with segmentations as seen below:

![some segmentation](images/somesegmentation.png)

To shutdown Segmenter click the **red** power icon in the browser or in the window the Segmenter jar was invoked hit **Ctrl** **c**