let my_sleep () = Unix.sleep 1

let () =
	if Array.length Sys.argv > 1 then
		try
			let num = int_of_string Sys.argv.(1) in
			for i = 1 to num do
				my_sleep ()
			done
		with
		| Failure _ -> ()
