/*

This query allows you to copy information from a specific breed to add new information.
In this example, the code copies the information from RACE 1 (Human) to add it to race 12 (Fel'Orc).

*/

-- PlayerCreateInfo
REPLACE INTO `playercreateinfo` (`raceMask`, `classMask`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`)
	SELECT raceMask<<11, classMask, map, zone, position_x, position_y, position_z, orientation FROM `playercreateinfo` WHERE raceMask = 1;

-- PlayerLevelStats
REPLACE INTO `player_levelstats`
	SELECT race+11, class, `level`, str, agi, sta, inte, spi FROM `player_levelstats` WHERE race = 1;

-- PlayerCreateInfo_Action
REPLACE INTO `playercreateinfo_action` (`raceMask`, `classMask`, `button`, `action`, `type`)
	SELECT raceMask<<11, classMask, button, `action`, `type` FROM `playercreateinfo_action` WHERE raceMask = 1;

-- PlayerCreateInfo_Item
REPLACE INTO `playercreateinfo_item` (`raceMask`, `classMask`, `itemid`, `amount`)
	SELECT raceMask<<11, classMask, itemid, amount FROM `playercreateinfo_item` WHERE raceMask = 1;

-- PlayerCreateInfo_Spell
REPLACE INTO `playercreateinfo_spell`
	SELECT racemask+2047, classmask, Spell, Note FROM `playercreateinfo_spell` WHERE racemask = 1;

-- PlayerCreateInfo_Spell
REPLACE INTO `playercreateinfo_spell_custom`
	SELECT racemask+2047, classmask, Spell, Note FROM `playercreateinfo_spell_custom` WHERE racemask = 1;
