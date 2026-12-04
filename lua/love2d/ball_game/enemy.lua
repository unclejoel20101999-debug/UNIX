local love = require("love")

function _G.enemy()
	local x, y, radius, dice
	radius = 20
	dice = math.random(1 ,4)

	if dice == 1 then
		x = math.random(radius, love.graphics.getWidth())
		y = -radius * 4
	elseif dice == 2 then
		x = -radius * 4
		y = math.random(radius, love.graphics.getHeight())
	elseif dice == 3 then
		x = math.random(radius, love.graphics.getWidth())
		y = love.graphics.getHeight() + (radius * 4)
	else
		x = love.graphics.getWidth() + (radius * 4)
		y = math.random(radius, love.graphics.getHeight())
	end
	return {
		level = 1,
		radius = radius or 20 or 20,
		x = x,
		y = y,

		move = function (self, player_x, player_y)
			if player_x - self.x > 0 then
				self.x = self.x + self.level
			elseif player_x - self.x < 0 then
				self.x = self.x - self.level
			end

			if player_y - self.y > 0 then
				self.y = self.y + self.level
			elseif player_y - self.y < 0 then
				self.y = self.y - self.level
			end
		end,

		draw = function (self)
			love.graphics.setColor(255, 0, 0)
			love.graphics.circle("fill", self.x, self.y, self.radius)
			love.graphics.setColor(255, 255, 255)
		end
	}
end

return _G.enemy()
