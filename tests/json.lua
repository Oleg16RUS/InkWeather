-- Encode real JSON and retain input tables to simulate the firmware decoder.
local raw={}
local function encode(t)
  if type(t)=='string' then
    return '"'..t:gsub('\\','\\\\'):gsub('"','\\"'):gsub('\n','\\n')..'"'
  end
  if type(t)~='table' then return tostring(t) end
  local a={}
  if t[1]~=nil then
    for i,v in ipairs(t) do a[i]=encode(v) end
    return '['..table.concat(a,',')..']'
  end
  for k,v in pairs(t) do a[#a+1]=encode(k)..':'..encode(v) end
  return '{'..table.concat(a,',')..'}'
end
local function copy(t)
  if t=='__IW_NULL__' then return nil end
  if type(t)~='table' then return t end
  local c={};for k,v in pairs(t) do c[k]=copy(v) end;return c
end
return {
  encode=function(_,t)
    local s=encode(t)
    raw[s:gsub(':"__IW_NULL__"',':null')]=copy(t)
    return s
  end,
  decode=function(_,s) return copy(raw[s]) end
}
