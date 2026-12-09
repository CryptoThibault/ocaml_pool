let parse_count text =
	match int_of_string_opt text with
	| Some count when count >= 0 -> count
	| _ -> invalid_arg "Army sizes must be non-negative integers."

let create_person number =
	new People.people ("Sidekick" ^ string_of_int number)

let create_doctor number companion =
	new Doctor.doctor ("Doctor" ^ string_of_int number) 900 companion

let create_war dalek_count doctor_count people_count =
	let people = List.init people_count (fun index -> create_person (index + 1)) in
	let doctors = List.init doctor_count (fun index ->
		let companion =
			match people with
			| [] -> create_person (index + 1)
			| _ -> List.nth people (index mod people_count)
		in
		create_doctor (index + 1) companion
	) in
	let daleks = List.init dalek_count (fun _ -> new Dalek.dalek) in
	let war = new Galifrey.galifrey in
	let war = List.fold_left (fun war person -> war#add_people person) war people in
	let war = List.fold_left (fun war doctor -> war#add_doctor doctor) war doctors in
	let war = List.fold_left (fun war dalek -> war#add_dalek dalek) war daleks in
	List.fold_left (fun war index ->
		let companion = create_person (max people_count doctor_count + index + 1) in
		let doctor = create_doctor (doctor_count + index + 1) companion in
		war#add_reinforcement doctor companion
	) war (List.init 10 (fun index -> index))

let () =
	match Sys.argv with
	| [| _; daleks; doctors; people |] ->
		(try
			let dalek_count = parse_count daleks in
			let doctor_count = parse_count doctors in
			let people_count = parse_count people in
			Random.self_init ();
			let war = create_war dalek_count doctor_count people_count in
			ignore (war#do_time_war)
		with
		| Invalid_argument message ->
			prerr_endline message;
			exit 2)
	| _ ->
		prerr_endline "Usage: ./out <daleks> <doctors> <people>";
		exit 2
