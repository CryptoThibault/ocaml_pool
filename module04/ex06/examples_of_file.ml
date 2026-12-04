let examples_of_file filename =
	let parse_line line =
		let fields = String.split_on_char ',' line in
		let rec parse_fields remaining coordinates =
			match remaining with
			| [] -> failwith "Missing label"
			| [label] -> (Array.of_list (List.rev coordinates), label)
			| number :: rest -> parse_fields rest (float_of_string number :: coordinates)
		in
		parse_fields fields []
	in

	let channel = open_in filename in
	let lines = ref [] in
	let running = ref true in
	while !running do
		try
			lines := parse_line (input_line channel) :: !lines
		with
		| End_of_file -> running := false
	done;
	close_in channel;
	List.rev !lines

let () =
	if Array.length Sys.argv > 1 then
		try
			let examples = examples_of_file Sys.argv.(1) in
			print_string "Examples: ";
			print_int (List.length examples);
			print_newline ();
			match examples with
			| [] -> ()
			| (coordinates, label) :: _ ->
				print_string "First example: [| ";
				Array.iter (fun value ->
					print_float value;
					print_char ' '
				) coordinates;
				print_endline "|]";
				print_endline ("Class: " ^ label);
				let coordinates, label = List.hd (List.rev examples) in
				print_string "Last example: [| ";
				Array.iter (fun value ->
					print_float value;
					print_char ' '
				) coordinates;
				print_endline "|]";
				print_endline ("Class: " ^ label)
		with
		| Sys_error message -> print_endline message
		| Failure message -> print_endline message
		| Invalid_argument message -> print_endline message
	else
		print_endline ("Usage: " ^ Sys.argv.(0) ^ " <filename.csv>")
