let ft_print_rev str =
    let rec ft_print_one len =
        if len > 0 then begin
            print_char (String.get str (len - 1));
            ft_print_one (len - 1)
        end
    in
    ft_print_one (String.length str);
    print_char '\n'

let () =
    ft_print_rev "Hello world !";
    ft_print_rev ""