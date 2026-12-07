program s
  string a;
  string b;
  integer n;
begin
  a := "hello";
  b := "ab";
  n := length(a);
  write(n);
  write(length(a + b));
  write(length(b * 3));
  write(length(a + b * 2));
end