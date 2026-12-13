local love = require("love")

function button (txt, func, func_param, wdh, hgt)
	return {
		wdh = wdh or 100,
		hgt = hgt or 100,
		func = func or function ()
			print("No func attached")
		end,
		func_param = func_param,
		txt = txt or "default string",
		btn_x = 0,
		btn_y = 0,
		txt_x = 0,
		txt_y = 0,

		isPressed = function (self, ms_x, ms_y, curs_radius)
			if (ms_x + curs_radius >= self.btn_x) and (ms_x - curs_radius <= self.btn_x + self.wdh) then
				if (ms_y + curs_radius >= self.btn_y) and (ms_y - curs_radius <= self.btn_y + self.hgt) then
					if self.func_param then
						self.func(self.func_param)
					else
						self.func()
					end

				end

			end
		end,

		draw = function (self, btn_x, btn_y, txt_x, txt_y)
			self.btn_x = btn_x or self.btn_x
			self.btn_y = btn_y or self.btn_y

			-- if txt_x then
			-- 	self.txt_x = txt_x + self.btn_x
			-- else
			-- 	self.txt_x = self.btn_x
			-- end
			self.txt_x = self.btn_x + (txt_x or 0)
			self.txt_y = self.btn_y + (txt_y or 0)

			love.graphics.setColor(0.0, 1.0, 0.5)
			love.graphics.rectangle("fill", self.btn_x, self.btn_y, self.wdh, self.hgt)

			love.graphics.setColor(0, 0, 0)
			love.graphics.print(self.txt, self.txt_x, self.txt_y)

			love.graphics.setColor(1.0, 1.0, 1.0)
		end
	}
end

return button
