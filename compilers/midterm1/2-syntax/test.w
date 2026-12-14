program trycatch
    integer a;
begin
   try
       a := a div (a - a);
       write(123);
   catch divbyzero ->
       write(234);
   finally ->
       write(345);
   endtry
end