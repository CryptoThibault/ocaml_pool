let ft_print_alphabet () =
    let rec ft_print_one c =
        if c <= 'z' then begin
            print_char c;
            ft_print_one (char_of_int (int_of_char c + 1))
        end
    in
    ft_print_one 'a';
    print_char '\n'

let () =
    ft_print_alphabet ()