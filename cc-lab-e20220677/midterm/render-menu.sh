#!/bin/bash
CNF=/etc/canteen/db.cnf
OUT=/var/www/html/menu.html
TABLE=$(mysql --defaults-extra-file=$CNF --html canteen -e "SELECT id, item_name, price_usd, added_by FROM menu_items ORDER BY id")
NOW=$(mysql --defaults-extra-file=$CNF -N canteen -e "SELECT NOW()")
cat > $OUT <<HTML
<html><head><title>Canteen Menu</title></head><body>
<h1>Canteen Menu - SAN Meyhieng - e20220677</h1>
$TABLE
<p>Database time: $NOW</p>
</body></html>
HTML
