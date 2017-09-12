[chm]: https://www.sci.utah.edu/software/chm.html
[chm_singularity]: https://github.com/crbs/chm_singularity
[singularity]: http://singularity.lbl.gov/

It is possible to use [Cascaded Heirarchical Model (CHM)][chm] for probability map generation. 

This can be done by installing [CHM Singularity found here][chm_singularity].

Once a [Singularity][singularity] image is built the **--custom** flag can be used to run [CHM][chm].

Example:

```Bash
--custom CHMprobgen,red,./chm_s22.img,./trainedmodel
```

