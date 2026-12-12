local l = io.read("l")

local counts = {}

while l do
    l = io.read("l")
    local number = tonumber(l) or 0
    if number ~= 0 then
        counts[number] = (counts[number] or 0) + 1
    end
end

local f, s, t = 0, 0, 0
local fc, sc, tc = 0, 0, 0

local u, p, a = 0, 0, 0
local uc, pc, ac = 3000, 3000, 3000 -- larger than any possible count

for number, count in pairs(counts) do
    if count >= fc then
        -- shift everything down
        t, tc, s, sc, f, fc = s, sc, f, fc, number, count
    elseif count >= sc then
        t, tc, s, sc = s, sc, number, count
    elseif count >= tc then
        t, tc = number, count
    end

    if count <= uc then
        -- shift anything up
        a, ac, p, pc, u, uc = p, pc, u, uc, number, count
    elseif count <= pc then
        a, ac, p, pc = p, pc, number, count
    elseif count <= ac then
        a, ac = number, count
    end
end

print(f * s * t)
print(u * p * a)
