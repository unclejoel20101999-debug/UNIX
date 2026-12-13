local love = require("love")
local player = require("player")

function love.load()
	love.mouse.setVisible(false)
	_G.mouse_x, _G.mouse_y = 0, 0

	local show_debugging = true

	player = player(show_debugging)
end

function love.keypressed(key)
	if
	key == "w" or
	key == "up" or
	key == "kp8" then
		player.is_thrust = true
	end
end

function love.keyreleased(key)
	if
	key == "w" or
	key == "up" or
	key == "kp8" then
		player.is_thrust = false
	end
end

function love.update(dt)
	_G.mouse_x, _G.mouse_y = love.mouse.getPosition()

	player:move_plr()
end

function love.draw()
	player:draw()

	love.graphics.setColor(1, 1, 1, 1)

	love.graphics.print(love.timer.getFPS(), 10, 10)
end
