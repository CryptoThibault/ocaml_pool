let print_set set =
	Printf.printf "[%s]\n"
		(String.concat "; " (List.map string_of_int set))

let () =
	let first = [1; 2; 3] in
	let second = [2; 3; 4] in
	List.iter (fun (name, result) ->
		print_string (name ^ " -> ");
		print_set result
	) [
		"return 42", Set.return 42;
		"bind [1; 2] (x -> [x; x + 1])", Set.bind [1; 2] (fun x -> [x; x + 1]);
		"bind []", Set.bind [] (fun x -> [x; x + 1]);
		"union [1; 2; 3] [2; 3; 4]", Set.union first second;
		"union [1; 2; 3] []", Set.union first [];
		"inter [1; 2; 3] [2; 3; 4]", Set.inter first second;
		"inter [1] [2]", Set.inter [1] [2];
		"diff [1; 2; 3] [2; 3; 4] (expected [1])", Set.diff first second;
		"diff [1; 2; 3] [] (expected [1; 2; 3])", Set.diff first [];
		"diff [1; 2; 3] [1; 2; 3]", Set.diff first first;
		"filter [1; 2; 3] (> 1)", Set.filter first (fun x -> x > 1);
		"filter [1; 2; 3] (> 5)", Set.filter first (fun x -> x > 5)
	];
	print_string "foreach [1; 2; 3] -> ";
	Set.foreach first (fun x -> Printf.printf "%d " x);
	print_newline ();
	List.iter (fun (name, result) ->
		Printf.printf "%s -> %b\n" name result
	) [
		"for_all [1; 2; 3] (> 0)", Set.for_all first (fun x -> x > 0);
		"for_all [1; 2; 3] (> 1)", Set.for_all first (fun x -> x > 1);
		"for_all []", Set.for_all [] (fun _ -> false);
		"exists [1; 2; 3] (= 2)", Set.exists first (fun x -> x = 2);
		"exists [1; 2; 3] (= 5)", Set.exists first (fun x -> x = 5);
		"exists []", Set.exists [] (fun _ -> true)
	]
