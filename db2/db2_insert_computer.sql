SET DEFINE OFF
SET SQLBLANKLINES ON
-- Run as a script in Oracle SQL Developer / SQL*Plus. Table S must already exist.
-- Source solutions retained; not independently verified.

INSERT INTO S (field1, field2) VALUES (
q'~Practice 7 | Exercise 4a
Give the sum amount of products where color = 'piros' ('piros' in Hungarian means 'red'). 

Give hints in order to use the following execution plans:
a) no index at all~',
q'~SELECT /*+ full(p) full(s) */ SUM(amount) 
FROM nikovits.product p, nikovits.supply s
WHERE p.prod_id=s.prod_id and color='piros';

SELECT STATEMENT +  + 
  SORT + AGGREGATE + 
    HASH JOIN +  + 
      TABLE ACCESS + FULL + NIKOVITS.PRODUCT
      TABLE ACCESS + FULL + NIKOVITS.SUPPLY~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 7 | Exercise 4b
Give the sum amount of products where color = 'piros' ('piros' in Hungarian means 'red'). 

Give hints in order to use the following execution plans:
b) one index~',
q'~SELECT /*+ index(p) full(s) */ SUM(amount) 
FROM nikovits.product p, nikovits.supply s
WHERE p.prod_id=s.prod_id and color='piros';

SELECT STATEMENT +  + 
  SORT + AGGREGATE + 
    HASH JOIN +  + 
      TABLE ACCESS + BY INDEX ROWID BATCHED + NIKOVITS.PRODUCT
        INDEX + RANGE SCAN + NIKOVITS.PROD_COLOR_IDX
      TABLE ACCESS + FULL + NIKOVITS.SUPPLY~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 7 | Exercise 4c
Give the sum amount of products where color = 'piros' ('piros' in Hungarian means 'red'). 

Give hints in order to use the following execution plans:
c) index for both tables~',
q'~SELECT /*+ index(p) index(s) */ SUM(amount) FROM nikovits.product p, nikovits.supply s
WHERE p.prod_id=s.prod_id and color='piros';

SELECT STATEMENT +  + 
  SORT + AGGREGATE + 
    NESTED LOOPS +  + 
      NESTED LOOPS +  + 
        TABLE ACCESS + BY INDEX ROWID BATCHED + NIKOVITS.PRODUCT
          INDEX + RANGE SCAN + NIKOVITS.PROD_COLOR_IDX
        INDEX + RANGE SCAN + NIKOVITS.SUPPLY_PROD_IDX
      TABLE ACCESS + BY INDEX ROWID + NIKOVITS.SUPPLY~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 7 | Exercise 4d
Give the sum amount of products where color = 'piros' ('piros' in Hungarian means 'red'). 

Give hints in order to use the following execution plans:
d) SORT-MERGE join~',
q'~SELECT /*+ use_merge(p s) */ SUM(amount) FROM nikovits.product p, nikovits.supply s
WHERE p.prod_id=s.prod_id and color='piros';

SELECT STATEMENT +  + 
  SORT + AGGREGATE + 
    MERGE JOIN +  + 
      SORT + JOIN + 
        TABLE ACCESS + FULL + NIKOVITS.PRODUCT
      SORT + JOIN + 
        TABLE ACCESS + FULL + NIKOVITS.SUPPLY~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 7 | Exercise 4e
Give the sum amount of products where color = 'piros' ('piros' in Hungarian means 'red'). 

Give hints in order to use the following execution plans:
e) NESTED-LOOPS join~',
q'~SELECT /*+ use_nl(p s) */ SUM(amount) FROM nikovits.product p, nikovits.supply s
WHERE p.prod_id=s.prod_id and color='piros';

SELECT STATEMENT +  + 
  SORT + AGGREGATE + 
    NESTED LOOPS +  + 
      NESTED LOOPS +  + 
        TABLE ACCESS + FULL + NIKOVITS.PRODUCT
        INDEX + RANGE SCAN + NIKOVITS.SUPPLY_PROD_IDX
      TABLE ACCESS + BY INDEX ROWID + NIKOVITS.SUPPLY~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 7 | Exercise 4f
Give the sum amount of products where color = 'piros' ('piros' in Hungarian means 'red'). 

Give hints in order to use the following execution plans:
f) NESTED-LOOPS join and no index~',
q'~SELECT /*+ use_nl(p s) no_index(s) */ SUM(amount) FROM nikovits.product p, nikovits.supply s
WHERE p.prod_id=s.prod_id and color='piros';

SELECT STATEMENT +  + 
  SORT + AGGREGATE + 
    NESTED LOOPS +  + 
      TABLE ACCESS + FULL + NIKOVITS.PRODUCT
      TABLE ACCESS + FULL + NIKOVITS.SUPPLY~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 7 | Exercise 4g
Give the sum amount of products where color = 'piros' ('piros' in Hungarian means 'red'). 

Give hints in order to use the following execution plans:
g) HASH join~',
q'~SELECT /*+ use_hash(p s)  */ SUM(amount) FROM nikovits.product p, nikovits.supply s
WHERE p.prod_id=s.prod_id and color='piros';

SELECT STATEMENT +  + 
  SORT + AGGREGATE + 
    HASH JOIN +  + 
      TABLE ACCESS + FULL + NIKOVITS.PRODUCT
      TABLE ACCESS + FULL + NIKOVITS.SUPPLY~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 8 | Exercise 1a
Give the sum amount of products where prod_id=2 and supl_id=2.

Give hints in order to use the following execution plans:
a) No index usage~',
q'~select /*+ no_index(s) */ 
sum(amount) from nikovits.supply s where prod_id = 2 and supl_id = 2;~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 8 | Exercise 1b
Give the sum amount of products where prod_id=2 and supl_id=2.

Give hints in order to use the following execution plans:
b) 1 index usage for the prod_id column~',
q'~select /*+ index(s supply_prod_idx) no_index(s supply_supplier_idx) */ 
sum(amount) from nikovits.supply s where prod_id = 2 and supl_id = 2;~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 8 | Exercise 1c
Give the sum amount of products where prod_id=2 and supl_id=2.

Give hints in order to use the following execution plans:
c) 1 index usage for the supl_id column~',
q'~select /*+ index(s supply_supplier_idx) no_index(s supply_prod_idx) */ 
sum(amount) from nikovits.supply s where prod_id = 2 and supl_id = 2;~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 8 | Exercise 1d
Give the sum amount of products where prod_id=2 and supl_id=2.

Give hints in order to use the following execution plans:
d) Two indexes and the intersection of ROWID-s (AND-EQUAL in plan).~',
q'~select /*+ and_equal(s supply_prod_idx supply_supplier_idx) */ 
sum(amount) from nikovits.supply s where prod_id = 2 and supl_id = 2;~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 8 | Exercise 1e
Give the sum amount of products where prod_id=2 and supl_id=2.

Give hints in order to use the following execution plans:
e) Creating bitvectors and using BITMAP logical operations in the plan.~',
q'~select /*+ index_combine(s  supply_prod_idx supply_supplier_idx) */ 
sum(amount) from nikovits.supply s where prod_id = 2 and supl_id = 2;~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 8 | Exercise 2a
Give the sum amount of products where the color of product is 'piros' and address of supplier is 'Pecs'.

Give hints in order to use the following execution plans:
a) Join order should be: first supply and product tables then supplier table.~',
q'~select /*+ ordered */ sum(amount) 
from nikovits.supply sy, nikovits.product p, nikovits.supplier sr
where sy.supl_id=sr.supl_id and p.prod_id=sy.prod_id
and p.color='piros' and sr.address='Pecs';~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 8 | Exercise 2b
Give the sum amount of products where the color of product is 'piros' and address of supplier is 'Pecs'.

Give hints in order to use the following execution plans:
b) Join order should be: first supply and supplier tables then product table.~',
q'~select /*+ ordered */ sum(amount) 
from nikovits.supply sy, nikovits.supplier sr, nikovits.product p
where sy.supl_id=sr.supl_id and p.prod_id=sy.prod_id
and p.color='piros' and sr.address='Pecs';~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 8 | Exercise 3 (1)
Give a SELECT statement which has the following execution plan.
SELECT STATEMENT +  + 
  SORT + AGGREGATE + 
    TABLE ACCESS + FULL + PRODUCT~',
q'~select /*+ full(p) */ sum(weight)
from nikovits.product p where color='piros';~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 8 | Exercise 3 (2)
Give a SELECT statement which has the following execution plan.
SELECT STATEMENT +  + 
  SORT + AGGREGATE + 
    TABLE ACCESS + BY INDEX ROWID + PRODUCT
      INDEX + UNIQUE SCAN + PROD_ID_IDX~',
q'~select /*+ index(p) */ sum(weight)
from nikovits.product p where prod_id=1;~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 8 | Exercise 3 (3)
Give a SELECT statement which has the following execution plan.
SELECT STATEMENT +  + 
  SORT + AGGREGATE + 
    HASH JOIN +  + 
      TABLE ACCESS + FULL + PROJECT
      TABLE ACCESS + FULL + SUPPLY~',
q'~select /*+ full(p) */ sum(amount)
from nikovits.supply s natural join nikovits.project p 
where address='Szeged';~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 8 | Exercise 3 (4)
Give a SELECT statement which has the following execution plan.
SELECT STATEMENT +  + 
  HASH + GROUP BY + 
    HASH JOIN +  + 
      TABLE ACCESS + FULL + PROJECT
      TABLE ACCESS + FULL + SUPPLY~',
q'~select /*+ full(p) */ sum(amount)
from nikovits.supply s natural join nikovits.project p 
where address='Szeged' group by prod_id;~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 8 | Exercise 3 (5)
Give a SELECT statement which has the following execution plan.
SELECT STATEMENT +  + 
  SORT + AGGREGATE + 
    MERGE JOIN +  + 
      SORT + JOIN + 
        TABLE ACCESS + BY INDEX ROWID BATCHED + PRODUCT
          INDEX + RANGE SCAN + PROD_COLOR_IDX
      SORT + JOIN + 
        TABLE ACCESS + FULL + SUPPLY~',
q'~select /*+ use_merge(s p) index(p) */ sum(amount)
from nikovits.supply s natural join nikovits.product p 
where color='piros';~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 8 | Exercise 3 (6)
Give a SELECT statement which has the following execution plan.
SELECT STATEMENT +  + 
  FILTER +  + 
    HASH + GROUP BY + 
      HASH JOIN +  + 
        TABLE ACCESS + FULL + PROJECT
        HASH JOIN +  + 
          TABLE ACCESS + FULL + SUPPLIER
          TABLE ACCESS + FULL + SUPPLY~',
q'~select /*+ no_index(s) leading(sr) */ sum(amount)
from nikovits.supply s, nikovits.supplier sr, nikovits.project p 
where s.supl_id=sr.supl_id and s.proj_id=p.proj_id 
and sr.address='Pecs' and p.address='Szeged'
group by prod_id having prod_id > 100;~'
);

COMMIT;
SELECT COUNT(*) FROM S;