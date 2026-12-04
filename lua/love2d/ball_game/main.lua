local love = require("love")
local enemy = require("enemy")

math.randomseed(os.time())

local game = {
	difficulty = 1,
	state = {
		main_menu = false,
		pause_menu = false,
		running = true,
		end_menu = false,
	}
}

local enemy_t = {}

local player = {
	radius = 24,
	x = 0,
	y = 0
}

function love.load()
	love.window.setTitle("Balls deep game")
	love.mouse.setVisible(false)

	table.insert(enemy_t, 1, _G.enemy())
end

function love.update()
	player.x, player.y = love.mouse.getPosition()

	for i = 1, #enemy_t do
		enemy_t[i]:move(player.x, player.y)
	end
end

function love.draw()
	for i = 1, #enemy_t do
		enemy_t[i]:draw()
	end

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
