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

let k_nn training k radar =
	let coordinates, _ = radar in
	let distances = List.map (fun (candidate_coordinates, label) ->
		(eu_dist coordinates candidate_coordinates, label)
	) training in
	let sorted = List.sort (fun (distance_a, _) (distance_b, _) ->
		compare distance_a distance_b
	) distances in
	let nearest = List.filteri (fun index _ -> index < k) sorted in
	let votes = ref [] in
	List.iter (fun (_, label) ->
		let count =
			match List.assoc_opt label !votes with
			| None -> 0
			| Some count -> count
		in
		votes := (label, count + 1) :: List.remove_assoc label !votes
	) nearest;
	let _, first_label = List.hd nearest in
	let best_label = ref first_label in
	let best_count = ref 0 in
	List.iter (fun (_, label) ->
		let count = List.assoc label !votes in
		if count > !best_count then begin
			best_count := count;
			best_label := label
		end
	) nearest;
	!best_label

let () =
	let training = [
		([| 0. |], "cat");
		([| 1. |], "dog");
		([| 2. |], "dog")
	] in
	let query = ([| 0.1 |], "?") in
	print_endline ("k=1 -> " ^ k_nn training 1 query);
	print_endline ("k=3 -> " ^ k_nn training 3 query);
	print_endline ("k=2 (tie) -> " ^ k_nn training 2 query);

	if Array.length Sys.argv = 3 then
		try
			let k = int_of_string Sys.argv.(2) in
			let examples = examples_of_file Sys.argv.(1) in
			let count = List.length examples in
			if count < 2 then failwith "At least two radars are needed";
			let split = count * 4 / 5 in
			let training = List.filteri (fun index _ -> index < split) examples in
			let tests = List.filteri (fun index _ -> index >= split) examples in
			if k < 1 || k > List.length training then
				invalid_arg "k must be between 1 and the training size";
			let errors = ref 0 in
			List.iteri (fun index (coordinates, expected) ->
				let predicted = k_nn training k (coordinates, "?") in
				if predicted <> expected then begin
					incr errors;
					Printf.printf "Radar %d: expected %s -> predicted %s\n"
						(index + 1) expected predicted
				end
			) tests;
			let total = List.length tests in
			Printf.printf "k: %d | Training: %d | Tests: %d | Errors: %d\n"
				k (List.length training) total !errors;
			if total > 0 then
				Printf.printf "Accuracy: %.2f%%\n"
					(100. *. float_of_int (total - !errors) /. float_of_int total)
		with
		| Sys_error message -> print_endline message
		| Failure message -> print_endline message
		| Invalid_argument message -> print_endline message
	else
		print_endline ("Usage: " ^ Sys.argv.(0) ^ " <filename.csv> <k>")
