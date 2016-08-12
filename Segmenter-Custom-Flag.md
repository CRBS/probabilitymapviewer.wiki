[chm]: http://www.sci.utah.edu/software/chm.html

## --custom \<trained model,name,color,binary\>

This flag sets a custom CHM trained model to use for segmentation or lets caller set an external command to perform segmentation. This page is broken into two parts.  One part describes how to use this flag to set a custom [CHM][chm] trained model and the other part goes into setting an external command that performs segmentation.

The **--custom** flag expects **4** values that are comma delimited:

### \<trained model, name, color,binary\>

Breakdown of each of these fields:

* **trained model** Full path to [CHM][chm] trained model for [CHM][chm] segmentation or full path to command line script in case of external segmentation. See [Adding CHM trained model](Segmenter-Custom-Flag#adding-chm-trained-model) or [Adding external segmentation](Segmenter-Custom-Flag#adding-external-segmentation) sections below.

* **name** Name that will show up in the Segmenter browser.  Spaces, funny characters other then **-** and **_** are not supported.

* **color** Sets the color of the overlay in Segmenter.  Can be one of the following: red,green,blue,yellow,magenta,cyan

* **binary** In case of [CHM][chm] segmentation this should be set to **chm** or **external** for external segmentation.

### Adding [CHM][chm] trained model

A [CHM][chm] trained model is simply the output of running **CHM_train.sh** on training data to train the [CHM][chm] classifier and consists of a set of matlab files in a directory.  

**Example:**

```Bash
# assuming trained model is located in /tmp/mito
--custom /tmp/mito,Mitochondria,blue,chm
```

### Adding external segmentation

