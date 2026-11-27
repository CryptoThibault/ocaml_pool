let ft_sum f lower upper =
    let rec helper index sum =
        if index = upper then
            sum +. f index
        else
            helper (index + 1) (sum +. f index)
    in
    if upper < lower then
        nan
    else
        helper lower 0.

let () =
	print_endline (string_of_float (ft_sum (fun i -> float_of_int (i * i)) 1 10));
	print_endline (string_of_float (ft_sum float_of_int 3 3));
	print_endline (string_of_float (ft_sum float_of_int (-2) 2));
	print_endline (string_of_float (ft_sum float_of_int 3 2))
