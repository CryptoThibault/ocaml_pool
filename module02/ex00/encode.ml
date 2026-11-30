let encode list =
	let rec helper remaining current count =
		match remaining with
		| [] -> [(count, current)]
		| element :: rest ->
			if element = current then
				helper rest current (count + 1)
			else
				(count, current) :: helper rest element 1
	in
	match list with
	| [] -> []
	| first :: rest -> helper rest first 1

let () =
	print_string "[] -> ";
	List.iter (fun (n, c) -> print_int n; print_char c) (encode []);
	print_newline ();
	print_string "a -> ";
	List.iter (fun (n, c) -> print_int n; print_char c) (encode ['a']);
	print_newline ();
	print_string "aaabbb -> ";
	List.iter (fun (n, c) -> print_int n; print_char c) (encode ['a'; 'a'; 'a'; 'b'; 'b'; 'b']);
	print_newline ();
	print_string "aba -> ";
	List.iter (fun (n, c) -> print_int n; print_char c) (encode ['a'; 'b'; 'a']);
	print_newline ();
	print_string "11233 -> ";
	List.iter (fun (n, value) -> print_int n; print_int value) (encode [1; 1; 2; 3; 3]);
	print_newline ()
