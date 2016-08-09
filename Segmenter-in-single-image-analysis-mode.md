This page provides instructions on running Segmenter in single image analysis mode which just performs segmentation on a single tiled image.

The instructions below utilize an example EM image that can be found [here](images/example.png)

### Step 1) Tile image

The first step is to first tile the input image.

```Bash
wget https://github.com/CRBS/segmenter/wiki/images/example.png
mkdir tiles
convert example.png -crop 128x128 -set filename:tile "r%[fx:page.y/128]_c%[fx:page.x/128]" +repage +adjoin "tiles/0-%[filename:tile].png"
```

### Step 2) Launch Segmenter

```Bash
java -jar segmenter.jar --inputimage tiles/ --matlab /usr/local/MATLAB/MATLAB_Compiler_Runtime/v81 --disableanalyzingtile --imageheight 4000 --imagewidth 5500
```