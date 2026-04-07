-- dump-rotten: Mark all rotten items for dumping
--
-- Usage:
--   dump-rotten        -- mark all rotten items for dumping
--   dump-rotten --dry  -- show what would be marked without doing it

--@ module = false

local dry = false
for _, arg in ipairs({...}) do
    if arg == '--dry' then dry = true end
end

local marked = 0
for _, item in ipairs(df.global.world.items.all) do
    if item.flags.rotten and not item.flags.dump then
        if not dry then
            item.flags.dump = true
        end
        marked = marked + 1
    end
end

local verb = dry and 'would mark' or 'marked'
print(('dump-rotten: %s %d rotten item(s) for dumping'):format(verb, marked))
