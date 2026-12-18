$!/bin/bash
echo '/** @page Revision Build Revisions' > $2
grep '^[[:space:]]*"[^"]*",$$' <$1 |sed 's/^[[:space:]]*"/ * - /g'|sed 's/",$$//g' >> $2
echo '*/' >> $2
