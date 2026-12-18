#!/bin/bash
rm -rf latex2
doxygen Doxyfile.kit >doxygen.kit.log
cp `dirname $0`/Images/*.png latex2/
