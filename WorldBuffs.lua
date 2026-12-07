TurtleCalendar = TurtleCalendar or {}

---@class TurtleCalendar
local m = TurtleCalendar

if m.WorldBuffs then return end

-- World buff timers, read from the PizzaWorldBuffs addon.
--
-- PizzaWorldBuffs collects the Onyxia and Nefarian head timers (from boss yells and its chat channel), keeps its
-- server clock in sync and shares timers with other players. This module only reads what it has stored, so
-- TurtleCalendar never joins the channel or sends anything itself, and it always matches what PizzaWorldBuffs shows.

---@class WorldBuffs
---@field get_buffs fun( faction: string ): string[]
---@field get_timer fun( faction: string, boss: string ): table|nil
---@field get_timer_color fun( witness: string, receivedFrom: string ): string
---@field get_time_left fun( h: number, min: number ): (number|nil, number|nil)
---@field clear_expired_timers fun()
---@field to_string fun( h: number|nil, min: number|nil ): string

local M = {}

M.bosses = {
	O = "Onyxia",
	N = "Nefarian",
}

---@return boolean true when PizzaWorldBuffs is loaded and has the functions this module reads
function M.available()
	local pwb = PizzaWorldBuffs
	return type( pwb ) == "table" and type( pwb.core ) == "table" and type( pwb.core.getTimeLeft ) == "function"
		and type( pwb.utils ) == "table" and type( pwb.utils.getTimerColor ) == "function" and true or false
end

---@return WorldBuffs|nil
function M.new()
	if not M.available() then return nil end

	local pwb = PizzaWorldBuffs

	-- Convert a time table to string in Hh Mm format, e.g. 1h 52m.
	local function to_string( h, min )
		if not h or not min then return m.T[ "N/A" ] end
		return (h > 0 and h .. "h " or "") .. min .. "m"
	end

	-- PizzaWorldBuffs' stored timer for a faction ("A" or "H") and boss ("O" or "N"), if any.
	local function get_timer( faction, boss )
		local timers = PWB_timers
		return timers and timers[ faction ] and timers[ faction ][ boss ]
	end

	-- Hours and minutes until the timer runs out, by PizzaWorldBuffs' server clock; nil if expired or unknown.
	local function get_time_left( h, min )
		return pwb.core.getTimeLeft( h, min )
	end

	-- Green for timers you saw yourself, orange from a witness, red when passed on second-hand.
	local function get_timer_color( witness, receivedFrom )
		return pwb.utils.getTimerColor( witness, receivedFrom )
	end

	-- PizzaWorldBuffs clears its own expired timers.
	local function clear_expired_timers()
	end

	local function get_buffs( faction )
		local strings = {}
		for _, boss in ipairs( { "O", "N" } ) do
			local timer = get_timer( faction, boss )
			local time_str = m.colors.grey .. m.T[ "N/A" ]
			if timer then
				local h, min = get_time_left( timer.h, timer.m )
				if h then
					time_str = get_timer_color( timer.witness, timer.receivedFrom ) .. to_string( h, min )
				end
			end
			local boss_color = faction == "A" and m.colors.alliance or m.colors.horde
			table.insert( strings, (getn( strings ) == 0 and "" or ", ") .. boss_color .. m.T[ M.bosses[ boss ] ] .. ": |r" .. time_str .. "|r" )
		end

		return strings
	end

	---@type WorldBuffs
	return {
		get_buffs = get_buffs,
		get_timer = get_timer,
		get_timer_color = get_timer_color,
		get_time_left = get_time_left,
		clear_expired_timers = clear_expired_timers,
		to_string = to_string
	}
end

m.WorldBuffs = M
return M
