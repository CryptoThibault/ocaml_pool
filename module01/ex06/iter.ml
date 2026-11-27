let rec iter f x n =
    if n < 0 then
        -1
    else if n = 0 then
        x
    else
        iter f (f x) (n - 1)

let () =
	print_endline (string_of_int (iter (fun x -> x * x) 2 4));
	print_endline (string_of_int (iter (fun x -> x * 2) 2 4));
	print_endline (string_of_int (iter (fun x -> x * 2) 2 0));
	print_endline (string_of_int (iter (fun x -> x * 2) 2 (-1)));
	print_endline (string_of_int (iter (fun x -> x + 1) (-5) 3))
