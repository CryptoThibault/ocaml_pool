let ft_string_all pred str =
    let rec check len =
        len = 0 ||
        (pred (String.get str (len - 1)) && check (len - 1))
    in
    check (String.length str)

let is_digit c = c >= '0' && c <= '9'

let () =
    print_endline (string_of_bool (ft_string_all is_digit "0123456789"));
    print_endline (string_of_bool (ft_string_all is_digit "O12EAS67B9"));
    print_endline (string_of_bool (ft_string_all is_digit ""))
