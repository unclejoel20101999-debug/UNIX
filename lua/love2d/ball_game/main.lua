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
	},

	pts = 0,
	lvl = {
		15, 30, 60, 120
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

local function change_state(state)
	game.state["main_menu"] = state == "main_menu"
	game.state["pause_menu"] = state == "pause_menu"
	game.state["running"] = state == "running"
	game.state["end_menu"] = state == "end_menu"
end

local function start_ng()
	change_state("running")

	game.pts = 0

	enemy_t = {
		_G.enemy(1)
	}
end


function love.load()
	love.window.setTitle("Balls deep game")
	love.mouse.setVisible(false)


	btn_t.menu_btn.start_game = button("Start Game", start_ng, nil, 100, 30)
	btn_t.menu_btn.settings_game = button("Settings", nil, nil, 100, 30)
	btn_t.menu_btn.exit_game = button("Exit Game", love.event.quit, nil, 100, 30)

end

function love.update(dt)
	plr.x, plr.y = love.mouse.getPosition()

	if game.state["running"] then
		for i = 1, #enemy_t do
			if not enemy_t[i]:collide(plr.x, plr.y, plr.radius) then
				enemy_t[i]:move(plr.x, plr.y)

				for j = 1, #game.lvl do
					if math.floor(game.pts) == game.lvl[j] then
						table.insert(enemy_t, 1, _G.enemy(game.difficulty * (j + 1)))

						game.pts = game.pts + 1
					end
				end
			else
				change_state("main_menu")
			end

		end
		game.pts = game.pts + dt
	end
end

function love.draw()
	for i = 1, #enemy_t do
		enemy_t[i]:draw()
	end

	love.graphics.printf(math.floor(game.pts), love.graphics.newFont(18), 0, 10, love.graphics.getWidth(), "center")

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
