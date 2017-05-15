[gimp]: http://www.gimp.org

The trained models stored in Probability Map Viewer were trained on data that roughly had the following operations performed on them:

* Auto Contrast (Under Auto section in [Gimp][gimp]
* Gaussian blur (Under Filter section in [Gimp][gimp]

**Example convert command that does similar operations:**

```Bash
convert foo.png -set colorspace Gray -separate -average -auto-level -equalize -gaussian-blur 5x2 foo_eqandblur.png
```