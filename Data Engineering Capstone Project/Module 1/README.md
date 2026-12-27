# Scenario

## You are a data engineer at an e-commerce company. Your company needs you to design a data platform that uses MySQL as an OLTP database. You will be using MySQL to store the OLTP data.

## Objectives

## In this assignment you will:

    * design the schema for OLTP database.
    * load data into OLTP database.
    * automate admin tasks.

## Tools / Software

    * MySQL 8.0.22
    * phpMyAdmin 5.0.4

    Optional: After completing each task, save both the executed commands and their corresponding outputs in a text document, or take screenshots—depending on the option you have chosen. This information will be required to answer questions during the final project submission.

## Tasks

## Task 1 - Create a database.
Create a database named `sales`.
```shell
  CREATE DATABASE sales;
```
## Task 2 - Design a table named `sales_data`.

## Design a table named sales_data based on the sample data given.

    Note: Ensure that the field names (i.e., column names) in your SQL statement for creating the table exactly match those shown in the screenshot above.


```shell
    USE sales;
    CREATE TABLE IF NOT EXISTS sales_data(
    product_id INT,
    customer_id INT,
    price INT, 
    quantity INT,
    timestamp timestamp
    );
```

## Create the sales_data table in sales database.

## Task 3 - Import oltpdata.csv into the sales_data table and write a SQL query to count the number of records in it.

# In terminal execute the below and take screenshots for the output
```shell
mysql -u root -p
# Enter your password
mysql> use sales;
LOAD DATA LOCAL INFILE 'oltpdata.csv'
INTO TABLE sales_data
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n';
mysql> select count(*) from sales_data;
```
## Task 4 - Create an index
  * Create an index named `ts` on the `timestamp` field.
```shell
# In mysql shell 
mysql> use sales;
mysql> CREATE INDEX ts on sales_data('timestamp');

```

## Task 5 - List indexes
  * List indexes on the table `sales_data`.
```shell
mysql> SHOW INDEX FROM sales_data;
```
## Task 6 - Write a bash script to export data.
  
  * Write a bash script named datadump.sh that exports all the rows in the sales_data table to a file named sales_data.sql
  ```shell 
  touch datadump.sh
  # Copy paste the below code 
  #!/bin/bash
  mysqldump -u root -p<replace-it-with-your-password> sales sales_data > sales_data.sql
  ```
  ## Change the permission of the file to be executable by 
  ```shell
  chmod a+x datadump.sh
  # Run the shell script by 
  ./datadump.sh
  ```
  * Save the contents of the datadump.sh bash file, the command you used, and the resulting output in a text document for future reference.
