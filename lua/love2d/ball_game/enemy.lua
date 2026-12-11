local love = require("love")

function _G.enemy(lvl)
	local x, y, rad, dice
	rad = 20
	dice = math.random(1 ,4)

	if dice == 1 then
		x = math.random(rad, love.graphics.getWidth())
		y = -rad * 4
	elseif dice == 2 then
		x = -rad * 4
		y = math.random(rad, love.graphics.getHeight())
	elseif dice == 3 then
		x = math.random(rad, love.graphics.getWidth())
		y = love.graphics.getHeight() + (rad * 4)
	else
		x = love.graphics.getWidth() + (rad * 4)
		y = math.random(rad, love.graphics.getHeight())
	end
	return {
		lvl = lvl or 1,
		rad = rad or 20,
		x = x,
		y = y,

		collide = function (self, plr_x, plr_y, curs_rad)
			return math.sqrt((self.x - plr_x) ^ 2 + (self.y - plr_y) ^ 2) <= curs_rad * 2
		end,

		move = function (self, plr_x, plr_y)
			if plr_x - self.x > 0 then
				self.x = self.x + self.lvl
			elseif plr_x - self.x < 0 then
				self.x = self.x - self.lvl
			end

			if plr_y - self.y > 0 then
				self.y = self.y + self.lvl
			elseif plr_y - self.y < 0 then
				self.y = self.y - self.lvl
			end
		end,

		draw = function (self)
			love.graphics.setColor(255, 0, 0)
			love.graphics.circle("fill", self.x, self.y, self.rad)
			love.graphics.setColor(255, 255, 255)
		end
	}
end

return _G.enemy()
