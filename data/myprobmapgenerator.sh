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
convert "$input" -negate -threshold $3 "$output" 
