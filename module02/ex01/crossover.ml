let crossover first second =
	let rec contains target remaining =
		match remaining with
		| [] -> false
		| element :: rest ->
			if target = element then
				true
			else
				contains target rest
	in
	let rec collect remaining =
		match remaining with
		| [] -> []
		| element :: rest ->
			if contains element second then
				element :: collect rest
			else
				collect rest
	in
	collect first

let () =
	print_string "[] / [1; 2] -> ";
	List.iter (fun x -> print_int x; print_char ' ') (crossover [] [1; 2]);
	print_newline ();
	print_string "[1; 2] / [] -> ";
	List.iter (fun x -> print_int x; print_char ' ') (crossover [1; 2] []);
	print_newline ();
	print_string "[1; 2] / [3; 4] -> ";
	List.iter (fun x -> print_int x; print_char ' ') (crossover [1; 2] [3; 4]);
	print_newline ();
	print_string "[1; 2; 3] / [2; 3; 4] -> ";
	List.iter (fun x -> print_int x; print_char ' ') (crossover [1; 2; 3] [2; 3; 4]);
	print_newline ()
