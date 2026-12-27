#!/bin/bash
mysqldump -u root -<replace-it-with-your-password> sales sales_data > sales_data.sql

#
#chmod a+x datadump.sh
#./datadump.sh
