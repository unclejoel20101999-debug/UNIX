-- local file = io.open("my_file.txt", "w")
--
-- if file ~= nil then
-- 	file:write("This is a test message.")
-- 	file:close()
-- else
-- 	io.write("File does not exist")
-- end

local function append(path)
	local file, err = io.open(path, "a")
	if file then
		io.write("Enter text to append: ")
		local app_t = io.read()
		file:write(app_t)
		file:close()
	else
		io.write("File does not exist: " .. tostring(err))
	end
end
append("my_file.txt")
