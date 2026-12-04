let sum first second = first +. second

let () =
	print_float (sum 1.5 2.5);
	print_newline ();
	print_float (sum (-2.) 0.5);
	print_newline ();
	print_float (sum 0. 0.);
	print_newline ()
