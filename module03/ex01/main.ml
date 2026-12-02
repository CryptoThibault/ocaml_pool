let () =
	let rec test_values values =
		match values with
		| [] -> ()
		| value :: rest ->
			print_string (Value.toString value);
			print_string " -> ";
			print_string (Value.toStringVerbose value);
			print_string " | int: ";
			print_int (Value.toInt value);
			print_string " | next: ";
			(try
				print_string (Value.toString (Value.next value))
			with Invalid_argument _ ->
				print_string "Invalid_argument");
			print_string " | previous: ";
			(try
				print_string (Value.toString (Value.previous value))
			with Invalid_argument _ ->
				print_string "Invalid_argument");
			print_newline ();
			test_values rest
	in
	test_values Value.all
