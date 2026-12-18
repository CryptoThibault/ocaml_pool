let print_proj (project : App.project) =
	let name, status, grade = project in
	Printf.printf "%s | %s | %d\n" name status grade

let () =
	print_string "zero -> ";
	print_proj App.zero;
	List.iter (fun (first, second) ->
		print_string "combine -> ";
		print_proj (App.combine first second)
	) [
		(("Alpha", "succeed", 100), ("Beta", "succeed", 80));
		(("Alpha", "failed", 60), ("Beta", "succeed", 80));
		(("Alpha", "succeed", 80), ("Beta", "succeed", 80));
		(("Alpha", "succeed", 81), ("Beta", "succeed", 81));
		(("Alpha", "succeed", 81), ("Beta", "succeed", 80))
	];
	print_string "fail -> ";
	print_proj (App.fail ("Alpha", "succeed", 100));
	print_string "success -> ";
	print_proj (App.success ("Beta", "failed", 0))
