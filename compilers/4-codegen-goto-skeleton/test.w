program g
  integer i;
begin
  i := 1;
  top:
  write(i);
  i := i + 1;
  if i < 6 then
    goto top;
  endif
  write(0);
end