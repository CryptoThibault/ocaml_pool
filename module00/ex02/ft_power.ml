let rec ft_power x n =
    if n > 0 then
        x * ft_power x (n - 1)
    else
        1

let () =
    print_int (ft_power 2 4);
    print_char '\n';
    print_int (ft_power 3 0);
    print_char '\n';
    print_int (ft_power 0 5);
    print_char '\n'
