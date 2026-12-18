#!/bin/bash
x=`dirname $0`
sed -e "s/@PROJECTNAME@/$1/g" -e "s/@PROJECTNUMBER@/$2/g" -e "s|@SRCDIR@|$x|g" >$3 <$4

