let () =
	List.iter (fun (name, result) ->
		print_string (name ^ " -> ");
		match result with
		| Try.Success value -> Printf.printf "Success %d\n" value
		| Try.Failure error -> Printf.printf "Failure %s\n" (Printexc.to_string error)
	) [
		"return 42", Try.return 42;
		"bind: 41 + 1",
			Try.bind (Try.return 41) (fun value -> Try.return (value + 1));
		"bind: string to int",
			Try.bind (Try.return "42") (fun value -> Try.return (int_of_string value));
		"bind: function returns Failure",
			Try.bind (Try.return 42) (fun _ -> Try.Failure Not_found);
		"bind: function raises an exception",
			Try.bind (Try.return 42) (fun _ -> failwith "boom");
		"bind: existing Failure, function must be skipped",
			Try.bind (Try.Failure Division_by_zero)
				(fun _ -> failwith "Function should not run");
		"recover: Success unchanged, function must be skipped",
			Try.recover (Try.return 42)
				(fun _ -> failwith "Function should not run");
		"recover: Failure becomes Success",
			Try.recover (Try.Failure Division_by_zero) (fun error ->
				match error with
				| Division_by_zero -> Try.return 42
				| _ -> Try.Failure error);
		"recover: function returns another Failure",
			Try.recover (Try.Failure Division_by_zero) (fun _ -> Try.Failure Not_found);
		"filter: 42 > 0, accepted",
			Try.filter (Try.return 42) (fun value -> value > 0);
		"filter: -2 > 0, rejected",
			Try.filter (Try.return (-2)) (fun value -> value > 0);
		"filter: existing Failure, predicate must be skipped",
			Try.filter (Try.Failure Division_by_zero)
				(fun _ -> failwith "Predicate should not run");
		"flatten: Success (Success 42)",
			Try.flatten (Try.Success (Try.Success 42));
		"flatten: Success (Failure Not_found)",
			Try.flatten (Try.Success (Try.Failure Not_found));
		"flatten: outer Failure",
			Try.flatten (Try.Failure Division_by_zero)
	]
