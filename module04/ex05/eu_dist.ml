let eu_dist first second =
	let dist = ref 0. in
	for i = 0 to (Array.length first - 1) do
		let difference = first.(i) -. second.(i) in
		dist := (!dist +. difference ** 2.)
	done;
	sqrt(!dist)

let () =
	print_float (eu_dist [| 0.; 0. |] [| 3.; 4. |]);
	print_newline ();
	print_float (eu_dist [| 1.; 2. |] [| 1.; 2. |]);
	print_newline ();
	print_float (eu_dist [| -2. |] [| 3. |]);
	print_newline ();
	print_float (eu_dist [| 0.; 0.; 0. |] [| 1.; 2.; 2. |]);
	print_newline ()
