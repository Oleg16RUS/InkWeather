function on_load(ctx)
  init(ctx)
  pcall(refresh,false)
  setWake()
end
function on_draw(ctx,g)
  local ok=pcall(face,g)
  if not ok then
    g:clear(0)
    local n=clock()
    txt(g,240,355,fmt('%02d:%02d',n.hour,n.minute),3,460,true)
    txt(g,240,410,tr('open'),2,460)
  end
end
function on_leave() active=false;busy=nil;release() end
