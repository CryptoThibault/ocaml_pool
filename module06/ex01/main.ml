let () =
	let companion = new People.people "Rose" in
	let doctor = new Doctor.doctor "The Doctor" 900 companion in
	print_endline doctor#to_string;
	doctor#talk;
	doctor#use_sonic_screwdriver;
	let future = doctor#travel_in_time 2026 2050 in
	print_endline future#to_string;
	let past = future#travel_in_time 2050 2026 in
	print_endline past#to_string;
	print_endline ("Original -> " ^ doctor#to_string)
