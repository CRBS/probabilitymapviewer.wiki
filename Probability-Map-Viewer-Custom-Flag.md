[chm]: http://www.sci.utah.edu/software/chm.html
[imagemagick]: http://www.imagemagick.org/

## --custom \<script,name,color,(optional optarg)\>

This flag lets caller set an external command to perform probability map generation. 

**NOTE:** Probability Map Viewer supports up to 10 probability map generation algorithms displayed concurrently.

The **--custom** flag expects **3** values that are comma delimited, but does support **4** values that are comma delimited:

#### \<script, name, color, (optional arg aka optarg)\>

Breakdown of each of these fields:

* **script** Full path to command line script. 

* **name** Name that will show up in the Probability Map Viewer browser.  Spaces, funny characters other then **-** and **_** are not supported.

* **color** Sets the color of the overlay in Probability Map Viewer.  Can be one of the following: red,green,blue,yellow,magenta,cyan

* **(optional optarg)** Lets caller pass **single** additional argument to **script** This argument is argument is passed immediately to the right of the first two arguments described below. There is a ticket (issue #2) to get support for multiple optional arguments.

## External probability map generation script

Adding an external probability map generation is easy.  Simply create a script that takes two arguments. The first argument will be the input **png** file corresponding to the tile to generate probability map for and the 2nd argument is the full path where the script should output a grayscale 8-bit png image of the same size as the input **png** file.  This output file should set pixel values to 0 for areas of no segmentation and 255 for areas to have displayed in the color overlay in the Probability Map Viewer browser.

**Expected script argument format:**

```Bash
myprobmapgenerator.sh <input tile> <output tile> <threshold cut off ie 50%>
```

**Example Script**
This example script uses [ImageMagick][imagemagick] to invert (dark areas become light) and then threshold the image. Segmenting the brightest areas of the image.

**Example myprobmapgenerator.sh script:**

```Bash
#!/bin/bash

if [ $# -ne 3 ] ; then
  echo "$0 <input tile> <output tile> <threshold cut off ie 50%>"
  echo ""
  echo "Uses ImageMagick convert command to threshold image tile passed in"
  echo "value in <threshold cut off> above is passed to -threshold flag"
  echo ""
  exit 1
fi

declare input=$1
declare output=$2
declare thresh=$3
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
--custom /tmp/myprobmapgenerator.sh,MyExternalprobmapgen,blue,25%
```

Below is a screenshot of the above line if added to command line for Probability Map Viewer in the [Probability Map Viewer in single image analysis mode](Probability-Map-Viewer-in-single-image-analysis-mode)

![example external probability map viewer](images/exampleexternalseg.png)
