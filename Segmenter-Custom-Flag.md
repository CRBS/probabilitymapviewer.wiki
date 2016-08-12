[chm]: http://www.sci.utah.edu/software/chm.html
[imagemagick]: http://www.imagemagick.org/


## --custom \<trained model,name,color,binary\>

This flag sets a custom CHM trained model to use for segmentation or lets caller set an external command to perform segmentation. This page is broken into two parts.  One part describes how to use this flag to set a custom [CHM][chm] trained model and the other part goes into setting an external command that performs segmentation.

**NOTE:** Segmenter supports up to 10 segmentation algorithms.

The **--custom** flag expects **4** values that are comma delimited:

#### \<trained model, name, color,binary\>

Breakdown of each of these fields:

* **trained model** Full path to [CHM][chm] trained model for [CHM][chm] segmentation or full path to command line script in case of external segmentation. See [Adding CHM trained model](Segmenter-Custom-Flag#adding-chm-trained-model) or [Adding external segmentation](Segmenter-Custom-Flag#adding-external-segmentation) sections below.

* **name** Name that will show up in the Segmenter browser.  Spaces, funny characters other then **-** and **_** are not supported.

* **color** Sets the color of the overlay in Segmenter.  Can be one of the following: red,green,blue,yellow,magenta,cyan

* **binary** In case of [CHM][chm] segmentation this should be set to **chm** or **external** for external segmentation.

## Adding [CHM][chm] trained model

A [CHM][chm] trained model is simply the output of running **CHM_train.sh** on training data to train the [CHM][chm] classifier and consists of a set of matlab files in a directory.  

**Example:**

```Bash
# assuming trained model is located in /tmp/mito
--custom /tmp/mito,Mitochondria,blue,chm
```

## Adding external segmentation

Adding an external segmentation is easy.  Simply create a script that takes two arguments. The first argument will be the input **png** file corresponding to the tile to segment and the 2nd argument is the full path where the script should output a grayscale 8-bit png image of the same size as the input **png** file.  This output file should set pixel values to 0 for areas of no segmentation and 255 for areas to have displayed in the color overlay in the Segmenter browser.

**Expected script argument format:**

```Bash
mysegmenter.sh <input png tile file> <output segmentation png file>
```

**Example Script**
This example script uses [ImageMagick][imagemagick] to invert (dark areas become light) and then threshold the image. Segmenting the brightest areas of the image.

**Example mysegmenter.sh script:**

```Bash
#!/bin/bash"

declare input=$1
declare output=$2
convert "$input" -negate -threshold 52% "$output" 
```

Script can be downloaded to **/tmp/** on Linux via these commands:

```Bash
pushd /tmp
wget wget https://github.com/CRBS/segmenter/wiki/data/mysegmenter.sh
chmod a+x mysegmenter.sh
popd
```

**Example:**

```Bash
# assuming script is located at /tmp/mysegmenter.sh
--custom /tmp/mysegmenter.sh,MyExternalSegmenter,blue,external
```

Below is a screenshot of the above line if added to command line for Segmenter in the [Segmenter in single image analysis mode](Segmenter-in-single-image-analysis-mode)

![example external segmenter](images/exampleexternalseg.png)
