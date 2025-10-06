proc sql;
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
run;  

