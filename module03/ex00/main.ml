let () =
	let rec print_colors colors =
		match colors with
		| [] -> ()
		| color :: rest ->
			print_string (Color.toString color);
			print_string " -> ";
			print_endline (Color.toStringVerbose color);
			print_colors rest
	in
	print_colors Color.all
