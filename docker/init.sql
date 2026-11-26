\set ON_ERROR_STOP on

--беру актуальную схему лабы 2, в ней уже есть статус перевода
\ir /labs/lab2/schema.sql

--сначала исходные данные, затем дополнения из следующих лаб
\ir /labs/lab1/data.sql
\ir /labs/lab2/data.sql
\ir /labs/lab3/data.sql
