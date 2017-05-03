[chm]: http://www.sci.utah.edu/software/chm.html
[imagemagick]: http://www.imagemagick.org/


## --custom \<trained model,name,color,binary\>

This flag lets caller set an external command to perform probability map generation. 

**NOTE:** Probability Map Viewer supports up to 10 probability map generation algorithms.

The **--custom** flag expects **4** values that are comma delimited:

#### \<script, name, color\>

Breakdown of each of these fields:

* **script** Full path to [CHM][chm] trained model for [CHM][chm] segmentation or full path to command line script in case of external segmentation. See [Adding CHM trained model](Segmenter-Custom-Flag#adding-chm-trained-model) or [Adding external segmentation](Segmenter-Custom-Flag#adding-external-segmentation) sections below.

* **name** Name that will show up in the Segmenter browser.  Spaces, funny characters other then **-** and **_** are not supported.

* **color** Sets the color of the overlay in Segmenter.  Can be one of the following: red,green,blue,yellow,magenta,cyan

## External probability map generation script

Adding an external probability map generation is easy.  Simply create a script that takes two arguments. The first argument will be the input **png** file corresponding to the tile to segment and the 2nd argument is the full path where the script should output a grayscale 8-bit png image of the same size as the input **png** file.  This output file should set pixel values to 0 for areas of no segmentation and 255 for areas to have displayed in the color overlay in the Segmenter browser.

**Expected script argument format:**

```Bash
myprobmapgenerator.sh <input png tile file> <output probability map png file>
```

**Example Script**
This example script uses [ImageMagick][imagemagick] to invert (dark areas become light) and then threshold the image. Segmenting the brightest areas of the image.

**Example myprobmapgenerator.sh script:**

```Bash
#!/bin/bash"

declare input=$1
declare output=$2
convert "$input" -negate -threshold 52% "$output" 
```

Script can be downloaded to **/tmp/** on Linux via these commands:

```Bash
pushd /tmp
wget wget https://github.com/CRBS/probabilitymapviewer/wiki/data/myprobmapgenerator.sh
chmod a+x myprobmapgenerator.sh
popd
```

**Example:**

```Bash
# assuming script is located at /tmp/myprobmapgenerator.sh
--custom /tmp/mysegmenter.sh,MyExternalSegmenter,blue
```

Below is a screenshot of the above line if added to command line for Probability Map Viewer in the [Probability Map Viewer in single image analysis mode](Probability-Map-Viewer-in-single-image-analysis-mode)

![example external probability map viewer](images/exampleexternalseg.png)
