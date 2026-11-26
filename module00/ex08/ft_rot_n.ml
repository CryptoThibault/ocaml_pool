let ft_rot_n n str =
    let rotate c =
        let base =
            if c >= 'a' && c <= 'z' then int_of_char 'a'
            else if c >= 'A' && c <= 'Z' then int_of_char 'A'
            else 0
        in
        if base = 0 then
            c
        else
            char_of_int ((((int_of_char c + n mod 26) - base) mod 26) + base)
    in
    String.map rotate str

let () =
    print_endline (ft_rot_n 1 "abcdefghijklmnopqrstuvwxyz");
    print_endline (ft_rot_n 13 "abcdefghijklmnopqrstuvwxyz");
    print_endline (ft_rot_n 42 "0123456789");
    print_endline (ft_rot_n 2 "OI2EAS67B9");
    print_endline (ft_rot_n 0 "Damned !");
    print_endline (ft_rot_n 42 "");
    print_endline (ft_rot_n 1 "NBzlk qnbjr !")
