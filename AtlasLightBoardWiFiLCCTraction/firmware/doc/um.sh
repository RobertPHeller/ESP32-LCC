#!/bin/bash
make -C latex >usermanual.log
mv latex/refman.pdf ./UserManual.pdf 
