_G.love = require("love")

function love.load()
	_G.player = {
		x = 0,
		y = 0,
		sprite = love.graphics.newImage("gfx/sprites/chr_plr/plr_sheet.png"),

		animation = {
			direction = "right",
			idle = true,
			frame = 1,
			total_frames = 11,
			speed = 10,
			timer = 0.1,
		}
	}
	-- 2889x72
	SPR_WDT = 352
	SPR_HGT = 44
	QD_WDT = 23
	QD_HGT = SPR_HGT

	spr_quad = {}
	for i = 1, _G.player.animation.total_frames do
		spr_quad[i] = love.graphics.newQuad(QD_WDT * (i - 1), 0, QD_WDT, QD_HGT, SPR_WDT, SPR_HGT)
	end
end
function love.update(dt)
	if love.keyboard.isDown("d") then
		_G.player.animation.idle = false
		_G.player.animation.direction = "right"
	elseif love.keyboard.isDown("a") then
		_G.player.animation.idle = false
		_G.player.animation.direction = "left"
	else
		_G.player.animation.idle = true
		_G.player.animation.frame = 1
	end

	if not _G.player.animation.idle then
		_G.player.animation.timer = _G.player.animation.timer + dt

		if _G.player.animation.timer > 0.2 then
			_G.player.animation.timer = 0.1

			-- Cycle anim frames
			_G.player.animation.frame = _G.player.animation.frame + 1

			-- Move the sprite
			if _G.player.animation.direction == "right" then
				_G.player.x = _G.player.x + _G.player.animation.speed
			elseif _G.player.animation.direction == "left" then
				_G.player.x = _G.player.x - _G.player.animation.speed
			end

			-- Reset to first frame if higher than total
			if _G.player.animation.frame > _G.player.animation.total_frames then
				_G.player.animation.frame = 1
			end
		end
	end
end

function love.draw()
	love.graphics.scale(2)

	if _G.player.animation.direction == "right" then
	love.graphics.draw(_G.player.sprite, spr_quad[_G.player.animation.frame], _G.player.x, _G.player.y)
	elseif _G.player.animation.direction == "left" then
	love.graphics.draw(_G.player.sprite, spr_quad[_G.player.animation.frame], _G.player.x, _G.player.y, 0, -1, 1, QD_WDT, 0)
	end
end
