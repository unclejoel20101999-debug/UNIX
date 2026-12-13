local love = require("love")

function player(debug)
	local SHIP_SIZE = 32
	local VIEW_ANGLE = math.rad(90)

	debug = debug or false

	return {
		x = love.graphics.getWidth() / 2,
		y = love.graphics.getHeight() / 2,
		rds = SHIP_SIZE / 2,
		ang = VIEW_ANGLE,
		rot = 0,
		is_thrust = false,
		thrust = {
			x = 0,
			y = 0,
			v = 5
		},

		draw = function (self)
			local opacity = 1

			if debug then
				love.graphics.setColor(1, 0, 0)

				love.graphics.rectangle("fill", self.x - 1, self.y - 1, 2, 2)
				love.graphics.circle("line", self.x, self.y, self.rds)
			end

			love.graphics.setColor(1, 1, 1, opacity)

			love.graphics.polygon(
				"line",
				self.x + ((4 / 2) * self.rds) * math.cos(self.ang),
				self.y - ((4 / 2) * self.rds) * math.sin(self.ang),
				self.x - self.rds * (2 / 3 * math.cos(self.ang) + math.sin(self.ang)),
				self.y + self.rds * (2 / 3 * math.sin(self.ang) - math.cos(self.ang)),
				self.x - self.rds * (2 / 3 * math.cos(self.ang) - math.sin(self.ang)),
				self.y + self.rds * (2 / 3 * math.sin(self.ang) + math.cos(self.ang))
			)
		end,

		move_plr = function (self)
			local fps = love.timer.getFPS()
			local friction = 0.8
			
			self.rot = 360 / 180 * math.pi / fps

			if love.keyboard.isDown("a") or
			love.keyboard.isDown("left") or
			love.keyboard.isDown("kp4") then
				self.ang = self.ang + self.rot
			end

			if love.keyboard.isDown("d") or
			love.keyboard.isDown("right") or
			love.keyboard.isDown("kp6") then
				self.ang = self.ang - self.rot
			end

			if self.is_thrust then
				self.thrust.x = self.thrust.x + self.thrust.v * math.cos(self.ang) / fps
				self.thrust.y = self.thrust.y - self.thrust.v * math.sin(self.ang) / fps
			else
				if self.thrust.x ~= 0 or self.thrust.y ~= 0 then
					self.thrust.x = self.thrust.x - friction * self.thrust.x / fps
					self.thrust.y = self.thrust.y - friction * self.thrust.y / fps
				end
			end

			self.x = self.x + self.thrust.x
			self.y = self.y + self.thrust.y
		end
	}
end

return player
