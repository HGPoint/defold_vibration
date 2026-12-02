local path = arg[1] or "README.md"
local line_number, checked = 0, 0
local lines, first_line

for line in io.lines(path) do
    line_number = line_number + 1
    if lines then
        if line:match("^%s*```%s*$") then
            local source = table.concat(lines, "\n")
            local name = ("@%s (example at line %d)"):format(path, first_line)
            assert(loadstring(source, name))
            checked = checked + 1
            lines = nil
        else
            lines[#lines + 1] = line
        end
    elseif line:match("^%s*```lua%s*$") then
        lines, first_line = {}, line_number + 1
    end
end

assert(not lines, "Unclosed Lua example in " .. path)
assert(checked > 0, "No Lua examples found in " .. path)
print(("Compiled %d Lua examples in %s"):format(checked, path))
