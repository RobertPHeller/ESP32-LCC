#!/bin/bash
make -C latex2 >kitbooklet.log
pdfbook2 latex2/refman.pdf >pdfbook.log
mv latex2/refman-book.pdf ./KitBooklet.pdf
