<!-- creating new database inside postgres server-->
<!-- -U- login in as user which is postgres -->
<!-- -d- connect to our database postgres -->
<!-- -f- run sql command from this particular file  -->

psql -U postgres -d postgres -f part1/01_first_database.sql

<!-- run this to enable terminal have the password and stop asking all the time -->

export PGPASSWORD="Stephen5259" bashing(cmd)
<!-- $env:PGPASSWORD = "<your_password>" powershell -->

<!-- connect db  -->
psql -U postgres -d postgresql_part1

<!-- check current db, user, version-->
SELECT current_database();
SELECT current_user;  
SELECT version();

<!-- list all dbs, tables in a db, exit -->
\l
\dt
exit or \q


<!-- create schema inside db -->
psql -U postgres -d postgresql_part1 -f part1/02_first_schema.sql