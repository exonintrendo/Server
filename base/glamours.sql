-- All Classes = 65535
-- All Races = 65535

-- This SQL file contains queries to find specific items in the database, create new versions of those items with modified column values, and insert them into the items table.
DELETE FROM items WHERE name LIKE 'Glamour - %';

-- Step 1: Create a temporary table to hold the modified items
CREATE TEMPORARY TABLE glamours AS
SELECT
	*
FROM
    items
WHERE
	id < 1000000 AND
	(slots & (4 | 128 | 512 | 1024 | 2048 | 4096 | 8192 | 16384 | 131072 | 262144 | 524288)) > 0;
