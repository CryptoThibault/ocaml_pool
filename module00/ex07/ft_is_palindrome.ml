let ft_is_palindrome str =
    let rec check s e =
        s > e - 1 
        || (String.get str s) = (String.get str (e - 1))
        && check (s + 1) (e - 1)
    in
    check 0 (String.length str)

let () =
    print_endline (string_of_bool (ft_is_palindrome "radar"));
    print_endline (string_of_bool (ft_is_palindrome "madam"));
    print_endline (string_of_bool (ft_is_palindrome "car"));
    print_endline (string_of_bool (ft_is_palindrome ""))