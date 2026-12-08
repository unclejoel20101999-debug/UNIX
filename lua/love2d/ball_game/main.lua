local love = require("love")
local enemy = require("enemy")
local button = require("button")

math.randomseed(os.time())

local game = {
	difficulty = 1,
	state = {
		main_menu = true,
		pause_menu = false,
		running = false,
		end_menu = false,
	}
}

local btn = {
	menu_btn = {

	}
}

local enemy_t = {}

local plr = {
	radius = 24,
	x = 0,
	y = 0
}

function love.load()
	love.window.setTitle("Balls deep game")
	love.mouse.setVisible(false)


	btn.menu_btn.start_game = button("Start Game", nil, nil, 100, 30)
	btn.menu_btn.settings_game = button("Settings", nil, nil, 100, 30)
	btn.menu_btn.exit_game = button("Exit Game", love.event.quit, nil, 100, 30)

	table.insert(enemy_t, 1, _G.enemy())
end

function love.update()
	plr.x, plr.y = love.mouse.getPosition()

	for i = 1, #enemy_t do
		enemy_t[i]:move(plr.x, plr.y)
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
		love.graphics.circle("fill", plr.x, plr.y, plr.radius)
	elseif game.state["main_menu"] then
		btn.menu_btn.start_game:draw(10, 20, 10, 20)
		btn.menu_btn.settings_game:draw(10, 70, 10, 20)
		btn.menu_btn.exit_game:draw(10, 120, 10, 20)
	end

	if not game.state["running"] then
		love.graphics.circle("fill", plr.x, plr.y, plr.radius / 2)
	end
end
