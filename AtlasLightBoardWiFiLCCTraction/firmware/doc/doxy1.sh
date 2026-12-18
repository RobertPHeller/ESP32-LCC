#!/bin/bash
rm -rf html latex
doxygen Doxyfile >doxygen.log
cp `dirname $0`/Images/*.png latex/
