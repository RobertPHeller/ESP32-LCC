##-*- makefile -*-############################################################
#
#  System        : 
#  Module        : 
#  Object Name   : $RCSfile$
#  Revision      : $Revision$
#  Date          : $Date$
#  Author        : $Author$
#  Created By    : Robert Heller
#  Created       : Fri Dec 18 11:59:23 2026
#  Last Modified : <261218.2124>
#
#  Description	
#
#  Notes
#
#  History
#	
#  $Log$
#
##############################################################################
#
#    Copyright (C) 2026  Robert Heller D/B/A Deepwoods Software
#			51 Locke Hill Road
#			Wendell, MA 01379-9728
#
#    This program is free software; you can redistribute it and/or modify
#    it under the terms of the GNU General Public License as published by
#    the Free Software Foundation; either version 2 of the License, or
#    (at your option) any later version.
#
#    This program is distributed in the hope that it will be useful,
#    but WITHOUT ANY WARRANTY; without even the implied warranty of
#    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#    GNU General Public License for more details.
#
#    You should have received a copy of the GNU General Public License
#    along with this program; if not, write to the Free Software
#    Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
#
# 
#
##############################################################################


file(GLOB SOURCES "${CMAKE_CURRENT_SOURCE_DIR}/../main/*.hxx"
		  "${CMAKE_CURRENT_SOURCE_DIR}/kitbooklet.h"
		  "${CMAKE_CURRENT_SOURCE_DIR}/../main/*.cpp"
		  "${CMAKE_CURRENT_SOURCE_DIR}/../components/Config/include/*.hxx"
		  "${CMAKE_CURRENT_SOURCE_DIR}/../../../CommonComponents/NVSManager/*.cpp"
		  "${CMAKE_CURRENT_SOURCE_DIR}/../../../CommonComponents/NVSManager/include/*.hxx"
		  "${CMAKE_CURRENT_SOURCE_DIR}/../../../CommonComponents/FS/*.cpp"
		  "${CMAKE_CURRENT_SOURCE_DIR}/../../../CommonComponents/FS/include/*.hxx"
		  "${CMAKE_CURRENT_SOURCE_DIR}/../../../CommonComponents/HealthMonitor/*.cpp"
		  "${CMAKE_CURRENT_SOURCE_DIR}/../../../CommonComponents/HealthMonitor/include/*.hxx"
		  "${CMAKE_CURRENT_SOURCE_DIR}/../../../CommonComponents/RebootHelpers/*.cpp"
		  "${CMAKE_CURRENT_SOURCE_DIR}/../../../CommonComponents/RebootHelpers/include/*.hxx"
		  "${CMAKE_CURRENT_SOURCE_DIR}/Images/*")

idf_build_get_property(PROJECTNAME PROJECT_NAME)
idf_build_get_property(PROJECTNUMBER PROJECT_VER)

add_custom_command(OUTPUT Doxyfile
		   DEPENDS Doxyfile.in 
		   COMMAND sed -e 's/@PROJECTNAME@/${PROJECTNAME}/g' -e 's/@PROJECTNUMBER@/${PROJECTNUMBER}/g' -e 's|@SRCDIR@|${CMAKE_CURRENT_SOURCE_DIR}|g' >Doxyfile <${CMAKE_CURRENT_SOURCE_DIR}/Doxyfile.in)

add_custom_command(OUTPUT Doxyfile.kit
		   DEPENDS Doxyfile.kit.in
		   COMMAND sed -e 's/@PROJECTNAME@/${PROJECTNAME}/g' -e 's/@PROJECTNUMBER@/${PROJECTNUMBER}/g' -e 's|@SRCDIR@|${CMAKE_CURRENT_SOURCE_DIR}|g' >Doxyfile.kit <${CMAKE_CURRENT_SOURCE_DIR}/Doxyfile.kit.in)

add_custom_target(Revision.h 
		   DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/../components/Config/include/Revision.hxxout
	           COMMAND echo '/** @page Revision Build Revisions' > Revision.h
	           COMMAND grep '^[[:space:]]*\"[^\"]*\",$$' ${CMAKE_CURRENT_SOURCE_DIR}/../components/Config/include/Revision.hxxout |sed 's/^[[:space:]]*\"/ * - /g'|sed 's/\",$$//g' >> Revision.h
		   COMMAND echo '*/' >> Revision.h
		   )

add_custom_command(OUTPUT header.tex
		   DEPENDS Doxyfile.kit Doxyfile ${CMAKE_CURRENT_SOURCE_DIR}/header.sed
		   COMMAND doxygen -w latex new_header.tex /dev/null /dev/null
		   COMMAND sed <new_header.tex >header.tex -f ${CMAKE_CURRENT_SOURCE_DIR}/header.sed
		   COMMAND rm new_header.tex
		   )

add_custom_command(OUTPUT html/index.html latex/refman.tex
		   DEPENDS Doxyfile ${SOURCES} Revision.h header.tex
		   COMMAND rm -rf html latex
		   COMMAND doxygen Doxyfile >doxygen.log
		   COMMAND cp ${CMAKE_CURRENT_SOURCE_DIR}/Images/*.png latex/
		  )

add_custom_command(OUTPUT UserManual.pdf
		   DEPENDS latex/refman.tex
		   COMMAND make -C latex >usermanual.log
		   COMMAND mv latex/refman.pdf ./UserManual.pdf
		  )

add_custom_command(OUTPUT latex2/refman.tex
		   DEPENDS Doxyfile.kit ${SOURCES} Revision.h header.tex 
	 	   COMMAND rm -rf latex2
	 	   COMMAND doxygen Doxyfile.kit >doxygen.kit.log
	 	   COMMAND cp ${CMAKE_CURRENT_SOURCE_DIR}/Images/*.png latex2/
		  )

add_custom_command(OUTPUT KitBooklet.pdf
		   DEPENDS latex2/refman.tex
		   COMMAND make -C latex2 >kitbooklet.log
		   COMMAND pdfbook2 latex2/refman.pdf >pdfbook.log
		   COMMAND mv latex2/refman-book.pdf ./KitBooklet.pdf
		  )

add_custom_target(Documentation ALL
		  DEPENDS UserManual.pdf KitBooklet.pdf)
