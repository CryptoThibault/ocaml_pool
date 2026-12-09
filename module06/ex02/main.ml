let () =
	Random.self_init ();
	let rose = new People.people "Rose" in
	let doctor = new Doctor.doctor "The Doctor" 900 rose in
	let dalek = new Dalek.dalek in
	print_endline doctor#to_string;
	print_endline dalek#to_string;
	doctor#talk;
	dalek#talk;
	doctor#use_sonic_screwdriver;
	dalek#exterminate rose;
	print_endline dalek#to_string;
	let rory = new People.people "Rory" in
	dalek#talk;
	dalek#exterminate rory;
	print_endline dalek#to_string;
	dalek#die
