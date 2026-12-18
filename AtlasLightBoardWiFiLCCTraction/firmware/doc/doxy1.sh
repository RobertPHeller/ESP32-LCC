#!/bin/bash
rm -rf html latex
doxygen Doxyfile
cp `dirname $0`/Images/*.png latex/
