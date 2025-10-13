-- Step 1: Create a temporary table to hold the modified items
CREATE TEMPORARY TABLE temp_tier2_items AS
SELECT
	*
FROM
    items
WHERE
    -- All equippable items that are not already tiered (IDs less than 2,000,000)
	id < 1000000 AND
	(slots & (1 | 2 | 4 | 8 | 16 | 32 | 64 | 128 | 256 | 512 | 1024 | 2048 | 4096 | 8192 | 16384 | 32768 | 65536 | 131072 | 262144 | 524288 | 1048576)) > 0;


UPDATE temp_tier2_items
SET
    id = id + 2000000,
	name = CONCAT(name, ' (Legendary)'),

    damage = damage * 2,
    -- delay = delay / 2,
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
	healamt = CASE
		WHEN healamt > 0 THEN healamt * 2
		WHEN awis > 0 THEN awis * 2
		ELSE 0
	END,
	purity = purity * 2,
	shielding = shielding * 2,
	spelldmg = CASE
		WHEN spelldmg > 0 THEN spelldmg * 2
		WHEN aint > 0 THEN aint * 2
		ELSE 0
	END,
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

	hp = CASE
		WHEN hp > 0 THEN hp * 2
		ELSE 10
	END,
	regen = regen * 2,
	mana = CASE
		WHEN mana > 0 THEN mana * 2
		ELSE 10
	END,
	manaregen = manaregen * 2,
	endur = endur * 2,
	enduranceregen = enduranceregen * 2,

	-- Heroic stats are 20% of the tier1 CR value
	heroic_cr = CEILING(cr / 2),
	heroic_dr = CEILING(dr / 2),
	heroic_fr = CEILING(fr / 2),
	heroic_mr = CEILING(mr / 2),
	heroic_pr = CEILING(pr / 2),
	heroic_svcorrup = CEILING(svcorruption / 2),

	heroic_agi = CEILING(aagi / 2),
	heroic_cha = CEILING(acha / 2),
	heroic_dex = CEILING(adex / 2),
	heroic_int = CEILING(aint / 2),
	heroic_sta = CEILING(asta / 2),
	heroic_str = CEILING(astr / 2),
	heroic_wis = CEILING(awis / 2);

-- Step 2: Insert the modified items into the original items table
INSERT INTO items
SELECT *
FROM
    temp_tier2_items;

-- Step 3: Clean up the temporary table
DROP TABLE temp_tier2_items;
