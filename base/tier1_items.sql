-- Tier 1 rules:
-- - All stats are doubled except heroic stats which are removed
-- - Damage is doubled
-- - healamt and spelldmg are doubled if they are greater than 0, otherwise they are set to the value of awis or aint before we doule it respectively (if those are greater than 0)
-- - HP and mana appear to be added at this tier and double in next tier IF the item didn't already have them, but what value they get added at is unknown.
-- - hp and mana may not get added to weapons though, but they values double like normal if the weapon already has it
-- - it looks like the standard doubling of stats applies to HP and mana if they already exist on the item, but if they don't, we add 5 in tier 1, and double in tier 2 (so 10)
-- - I THINK attack is added based on the presence of str, dex, and agi, but I don't know for sure. If we choose one of them, it's added to the ceiling of half of the chosen one. It's possible some of these, or a combination do STR and others add Accuracy
-- - any stats added in tier 1 are double in tier 2, such as healamt, spelldmg, and possibly attack/accuracy
-- - HP and mana may not be ADDED to weapons, but are still doubled if they exist
-- - DMG Bonus may get added even on the base item, but doesn't seem to be affected in upgrades
-- - I've also seen an instance where attack is added at tier 1, but accuracy is added at tier 2, so it's possible both are added based on the presence of str/dex/agi
-- - On weapons, attack added at tier 1 may be half of the original base damage, their 2 is half of base damage of tier 2
--   - and I just saw an example that counters this thought, where original base damage was 13 and tier 1 attack and accuracy were added at 2. Now they COULD be calculated on a combination of str,dex,agi,sta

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
    delay = delay,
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
		WHEN awis > 0 THEN awis
		ELSE 0
	END,
	purity = purity * 2,
	shielding = shielding * 2,
	spelldmg = CASE
		WHEN spelldmg > 0 THEN spelldmg * 2
		WHEN aint > 0 THEN aint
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
		ELSE 5
	END,
	regen = regen * 2,
	mana = CASE
		WHEN mana > 0 THEN mana * 2
		ELSE 5
	END,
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
