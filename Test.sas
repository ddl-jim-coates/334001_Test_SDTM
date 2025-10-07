/*proc sql;
connect to odbc as mycon(datasrc="Databricks-clinops");
* Connecting via ODBC to Databricks;
create table work.quick_inventory as
select * from connection to mycon
(SELECT table_catalog, table_schema, table_name, table_type
 FROM system.information_schema.tables
 WHERE table_schema NOT LIKE 'information_%');
disconnect from mycon;
* Catalog of my catalogs, schemas, and table names within Databricks;
quit;

proc print data=work.quick_inventory;
run;  */

* Show schemas;
proc sql;
    connect to odbc as mycon(datasrc="Databricks-clinops");
    
    create table work.schemas as
    select * from connection to mycon
    (SHOW SCHEMAS IN main);
    
    disconnect from mycon;
quit;

proc print data=work.schemas;
run;

* show catalogs;
proc sql noprint;
    connect to odbc as mycon(datasrc="Databricks-clinops");
    create table work.catalogs as
    select * from connection to mycon (SHOW CATALOGS);
    disconnect from mycon;
quit;

