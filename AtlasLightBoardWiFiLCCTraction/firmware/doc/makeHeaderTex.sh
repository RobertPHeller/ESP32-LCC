#!/bin/bash
doxygen -w latex new_header.tex /dev/null /dev/null
sed <new_header.tex >header.tex -f `dirname $0`/header.sed
rm new_header.tex
