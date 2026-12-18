#!/bin/bash
make -C latex2
pdfbook2 latex2/refman.pdf;
mv latex2/refman-book.pdf ./KitBooklet.pdf
