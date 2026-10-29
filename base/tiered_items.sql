-- This SQL file contains queries to find specific items in the database, create new versions of those items with modified column values, and insert them into the items table.
DELETE FROM items WHERE id >= 1000000;

-- Step 1: Create a temporary table to hold the modified items
CREATE TEMPORARY TABLE temp_tier1_items AS
SELECT
	*
FROM
    items
WHERE
    -- All equippable items that are not already tiered (IDs less than 2,000,000)
	id < 1000000 AND
	(slots & (1 | 2 | 4 | 8 | 16 | 32 | 64 | 128 | 256 | 512 | 1024 | 2048 | 4096 | 8192 | 16384 | 32768 | 65536 | 131072 | 262144 | 524288 | 1048576)) > 0;


UPDATE temp_tier1_items
SET
    id = id + 1000000,
	name = CONCAT(name, ' (Enchanted)'),

    damage = damage * 2,
    delay = delay / 2,
	backstabdmg = backstabdmg * 2,

	ac = ac * 2,
	accuracy = accuracy * 2,
	attack = attack * 2,
	avoidance = avoidance * 2,
	clairvoyance = clairvoyance * 2,
	damageshield = damageshield * 2,
	dotshielding = dotshielding * 2,
	dsmitigation = dsmitigation * 2,
	haste = haste * 2,
	healamt = healamt * 2,
	purity = purity * 2,
	shielding = shielding * 2,
	spelldmg = spelldmg * 2,
	spellshield = spellshield * 2,
	strikethrough = strikethrough * 2,
	stunresist = stunresist * 2,

	-- Double resists
	cr = cr * 2,
	dr = dr * 2,
	fr = fr * 2,
	mr = mr * 2,
	pr = pr * 2,
	svcorruption = svcorruption * 2,

	-- Double standard stats
	aagi = aagi * 2,
	acha = acha * 2,
	adex = adex * 2,
	aint = aint * 2,
	asta = asta * 2,
	astr = astr * 2,
	awis = awis * 2,
	hp = hp * 2,
	regen = regen * 2,
	mana = mana * 2,
	manaregen = manaregen * 2,
	endur = endur * 2,
	enduranceregen = enduranceregen * 2,

	-- Remove heroic stats for tier 1
	heroic_cr = 0,
	heroic_dr = 0,
	heroic_fr = 0,
	heroic_mr = 0,
	heroic_pr = 0,
	heroic_svcorrup = 0,
	heroic_agi = 0,
	heroic_cha = 0,
	heroic_dex = 0,
	heroic_int = 0,
	heroic_sta = 0,
	heroic_str = 0,
	heroic_wis = 0;

-- Step 2: Insert the modified items into the original items table
INSERT INTO items
SELECT *
FROM
    temp_tier1_items;

-- Step 3: Clean up the temporary table
DROP TABLE temp_tier1_items;
