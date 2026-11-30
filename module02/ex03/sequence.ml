let sequence n =
	let rec encode remaining current count =
		match remaining with
		| [] -> [count; current]
		| element :: rest ->
			if element = current then
				encode rest current (count + 1)
			else
				count :: current :: encode rest element 1
	in
	let rec compose size result =
		if size < n then
			match result with
			| [] -> []
			| first :: rest ->
				compose (size + 1) (encode rest first 1)
		else
			result
	in
	let rec to_string digits =
		match digits with
		| [] -> ""
		| digit :: rest ->
			let text =
				match digit with
				| 1 -> "1"
				| 2 -> "2"
				| 3 -> "3"
				| _ -> ""
			in
			text ^ to_string rest
	in
	if n <= 0 then
		""
	else
		to_string (compose 1 [1])

let () =
	print_endline (sequence (-1));
	print_endline (sequence 0);
	print_endline (sequence 1);
	print_endline (sequence 2);
	print_endline (sequence 3);
	print_endline (sequence 4);
	print_endline (sequence 5);
	print_endline (sequence 6);
	print_endline (sequence 7)