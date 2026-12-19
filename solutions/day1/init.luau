local fs = require("@lune/fs")


local input = fs.readFile("inputs/day1/input.txt")

local occurences = {

}

for _, id in input:split("\n") do
    id = tonumber(id)
    occurences[id] = (occurences[id] or 0) + 1
end

local highest = {} -- [3, 3, 3]

for id, occurence in occurences do
    table.insert(highest, {id, occurence})
end

table.sort(highest, function(a, b) 
    return a[2] < b[2]
end)

local total = 1
for i = 1, 3 do
    total = total * highest[i][1]
end

print(total)