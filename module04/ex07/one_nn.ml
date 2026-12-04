type radar = float array * string

let eu_dist first second =
	let dist = ref 0. in
	for i = 0 to (Array.length first - 1) do
		let difference = first.(i) -. second.(i) in
		dist := (!dist +. difference ** 2.)
	done;
	sqrt(!dist)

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

let one_nn training radar =
	let coordinates, _ = radar in
	let first_coordinates, first_label = List.hd training in
	let closest_distance = ref (eu_dist coordinates first_coordinates) in
	let closest_label = ref first_label in
	List.iter (fun (candidate_coordinates, candidate_label) ->
		let distance = eu_dist coordinates candidate_coordinates in
		if distance < !closest_distance then begin
			closest_distance := distance;
			closest_label := candidate_label
		end
	) training;
	!closest_label

let () =
	if Array.length Sys.argv = 2 then
		try
			let examples = examples_of_file Sys.argv.(1) in
			let count = List.length examples in
			if count < 2 then failwith "At least two radars are needed";
			let split = count * 4 / 5 in
			let training = List.filteri (fun index _ -> index < split) examples in
			let tests = List.filteri (fun index _ -> index >= split) examples in
			let errors = ref 0 in
			List.iteri (fun index (coordinates, expected) ->
				let predicted = one_nn training (coordinates, "?") in
				if predicted <> expected then begin
					incr errors;
					Printf.printf "Radar %d: expected %s -> predicted %s\n"
						(index + 1) expected predicted
				end
			) tests;
			let total = List.length tests in
			Printf.printf "Training: %d | Tests: %d | Errors: %d\n"
				(List.length training) total !errors;
			if total > 0 then
				Printf.printf "Accuracy: %.2f%%\n"
					(100. *. float_of_int (total - !errors) /. float_of_int total)
		with
		| Sys_error message -> print_endline message
		| Failure message -> print_endline message
		| Invalid_argument message -> print_endline message
	else
		print_endline ("Usage: " ^ Sys.argv.(0) ^ " <filename.csv>")
