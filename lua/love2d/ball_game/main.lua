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

local btn_t = {
	menu_btn = {

	}
}

local enemy_t = {}

local plr = {
	radius = 24,
	x = 0,
	y = 0
}

function love.mousepressed(x, y, btn, istouch, presses)
	if not game.state["running"] then
		if btn == 1 then
			if game.state["main_menu"] or game.state["pause_menu"] then
				for index in pairs(btn_t.menu_btn) do
					btn_t.menu_btn[index]:isPressed(x, y, plr.radius)
				end
			end
		end
	end
end

local function start_ng()
	game.state["main_menu"] = false
	game.state["running"] = true

	table.insert(enemy_t, 1, _G.enemy())
end

function love.load()
	love.window.setTitle("Balls deep game")
	love.mouse.setVisible(false)


	btn_t.menu_btn.start_game = button("Start Game", start_ng, nil, 100, 30)
	btn_t.menu_btn.settings_game = button("Settings", nil, nil, 100, 30)
	btn_t.menu_btn.exit_game = button("Exit Game", love.event.quit, nil, 100, 30)

end

function love.update()
	plr.x, plr.y = love.mouse.getPosition()

	if game.state["running"] then
		for i = 1, #enemy_t do
			enemy_t[i]:move(plr.x, plr.y)
		end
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
		btn_t.menu_btn.start_game:draw(10, 20, 15, 10)
		btn_t.menu_btn.settings_game:draw(10, 70, 15, 10)
		btn_t.menu_btn.exit_game:draw(10, 120, 15, 10)
	end

	if not game.state["running"] then
		love.graphics.circle("fill", plr.x, plr.y, plr.radius / 2)
	end
end
