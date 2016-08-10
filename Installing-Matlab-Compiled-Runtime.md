[matlabruntime]: http://www.mathworks.com/products/compiler/mcr/

This page has instructions for installing the [MATLAB compiled runtime page][matlabruntime]

Go to [MATLAB compiled runtime page][matlabruntime] and download **R2013a (8.1)** for your operating system. (Circled in red for **Linux**)

![MCR download page](images/mcrdownloadpage.png)

On **Linux**, assuming user has **sudo** rights and matlab does **not** change the download url, this should run the installer:

```Bash
wget http://www.mathworks.com/supportfiles/MCR_Runtime/R2013a/MCR_R2013a_glnxa64_installer.zip
unzip MCR_R2013a_glnxa64_installer.zip -d mcr
cd mcr
# NOTE: To install MCR in default location of 
# /usr/local/MATLAB will require root or super user privileges
./install
```

**NOTE:** The installation path of MATLAB needs to be remembered and passed to Segmenter via the **--matlab** flag.
