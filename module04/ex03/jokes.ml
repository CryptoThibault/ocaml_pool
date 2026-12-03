let load_jokes filename =
	let channel = open_in filename in
	let lines = ref [] in
	let running = ref true in
	while !running do
		try
			lines := input_line channel :: !lines
		with
		| End_of_file -> running := false
	done;
	close_in channel;
	Array.of_list !lines

let () =
	if (Array.length Sys.argv) > 1 then begin
		Random.self_init ();
		try
			let jokes = load_jokes Sys.argv.(1) in
			print_endline jokes.(Random.int (Array.length jokes))
		with
		| Sys_error _ -> print_endline "Error: cannot open file"
	end
	else
		print_endline ("Usage: " ^ Sys.argv.(0) ^ " <filename>")
