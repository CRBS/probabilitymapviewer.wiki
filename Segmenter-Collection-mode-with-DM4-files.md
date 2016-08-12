[dm4]: http://www.er-c.org/cbb/info/dmformat/
[imod]: http://bio3d.colorado.edu/imod/

Segmenter also supports collection mode with [DM4][dm4] files using [IMOD][imod] to do the conversion.

Follow the instructions on [Segmenter in collection mode](Segmenter-in-collection-mode), but make the following changes:

* [IMOD][imod] is needed to convert the [DM4][dm4].  See [Installing IMOD](Installing-IMOD) for instructions.
* Skip the creation of the **slice_###** directory.
* Skip download of **example.png** and **convert** command.
* Replace **--collectionmode** flag with **--dm4collectionmode**
* The **.dm4** files should be put under **collection/** directory

Segmenter will convert the [DM4][dm4] files to tiles and store in them in **slice_###** directories. 

### Other flags specific to [DM4][dm4] collection mode

* **--downsamplefactor** Tells Segmenter how much to downsample the [DM4][dm4] before conversion to tiles. Default is 4.

* **--dm2mrcbinary** Sets path to **dm2mrc** binary.  Default is dm2mrc.

* **--mrc2tifbinary** Sets path to **mrc2tif** binary. Default is mrc2tif.

