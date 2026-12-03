local love = require("love")

local game = {
	state = {
		main_menu = true,
		pause_menu = false,
		running = false,
		end_menu = false,
	}
}

local player = {
	radius = 24,
	x = 0,
	y = 0
}

function love.load()
	love.window.setTitle("Balls deep game")
	love.mouse.setVisible(false)
end

function love.update()
	player.x, player.y = love.mouse.getPosition()
end

function love.draw()
	love.graphics.printf("FPS: " ..
		love.timer.getFPS(),
		love.graphics.newFont(16), 0, 0,
		love.graphics.getWidth()
	)

	if game.state["running"] then
		love.graphics.circle("fill", player.x, player.y, player.radius)
	end

	if not game.state["running"] then
		love.graphics.circle("fill", player.x, player.y, player.radius / 2)
	end
end
