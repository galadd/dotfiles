#!/usr/bin/env lua

local ROOT = os.getenv("HOME")

local pipe = io.popen('find "' .. ROOT .. '" -type d -name ".*" -prune -o -name Cargo.toml -print')

for file in pipe:lines() do
	local dir = file:match("^(.*)/Cargo.toml$")
	if dir then
		local ok = os.execute('cargo clean --manifest-path "' .. dir .. '/Cargo.toml" > /dev/null 2>&1')
		if ok then
			print(dir)
		end
	end
end

pipe:close()
