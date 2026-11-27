let rec converges f x n =
    n >= 0 && (
        let next = f x in
        next = x || converges f next (n - 1)
    )

let () =
	print_endline (string_of_bool (converges (( * ) 2) 2 5));
	print_endline (string_of_bool (converges (fun x -> x / 2) 2 3));
	print_endline (string_of_bool (converges (fun x -> x / 2) 2 2));
	print_endline (string_of_bool (converges (fun x -> x) 42 0));
	print_endline (string_of_bool (converges (fun x -> x + 1) 42 0));
	print_endline (string_of_bool (converges (fun x -> x) 42 (-1)))
