let () =
	let rose = new People.people "Rose" in
	print_endline rose#to_string;
	rose#talk;
	rose#die;
	let rory = new People.people "Rory" in
	print_endline rory#to_string;
	rory#talk;
	rory#die
