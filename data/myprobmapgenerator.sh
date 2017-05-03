#!/bin/bash

declare input=$1
declare output=$2
convert "$input" -negate -threshold 52% "$output" 
