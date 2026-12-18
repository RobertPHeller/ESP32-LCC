#!/bin/bash
rm -rf latex2
doxygen Doxyfile.kit;
cp `dirname $0`/Images/*.png latex2/
