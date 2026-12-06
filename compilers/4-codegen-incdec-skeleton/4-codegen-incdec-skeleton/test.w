program t
    integer x;
    integer y;
    integer a;
    integer b;
begin
    x := 5;
    y := x++;
    write(y);
    write(x);

    a := 10;
    b := a--;
    write(a);
    write(b);
end
