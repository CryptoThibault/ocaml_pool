class galifrey = object (self)
	val dalek_members : Dalek.dalek list = []
	val doctor_members : Doctor.doctor list = []
	val people_members : People.people list = []
	val reinforcements : (Doctor.doctor * People.people) list = []

	method add_dalek (member : Dalek.dalek) = {< dalek_members = member :: dalek_members >}

	method add_doctor (member : Doctor.doctor) = {< doctor_members = member :: doctor_members >}

	method add_people (member : People.people) = {< people_members = member :: people_members >}

	method add_reinforcement (doctor : Doctor.doctor) (companion : People.people) =
		{< reinforcements = (doctor, companion) :: reinforcements >}

	method to_string = "===[Galifrey status]==="
		^ "\nDalek members: " ^ string_of_int (List.length dalek_members)
		^ "\nDoctor members: " ^ string_of_int (List.length doctor_members)
		^ "\nPeople members: " ^ string_of_int (List.length people_members)

	method private with_members daleks doctors people reserve =
		{<
			dalek_members = daleks;
			doctor_members = doctors;
			people_members = people;
			reinforcements = reserve
		>}

	method private finish_battle daleks doctors people reserve =
		let result = self#with_members daleks doctors people reserve in
		print_endline result#to_string;
		if daleks = [] then
			print_endline "The Daleks are defeated! The Doctors and humanity prevail!"
		else
			print_endline "The Doctors and humanity have fallen. The Daleks reign supreme!";
		result

	method private call_reinforcements doctors people reserve =
		match reserve with
		| (doctor, companion) :: rest when Random.int 10 = 0 ->
			let arriving_doctor = doctor#travel_in_time 2010 2026 in
			(arriving_doctor :: doctors, companion :: people, rest)
		| _ -> (doctors, people, reserve)

	method private display_status daleks doctors people reserve =
		let current = self#with_members daleks doctors people reserve in
		print_endline current#to_string

	method private doctors_attack daleks doctors people =
		match doctors, daleks with
		| doctor :: other_doctors, dalek :: other_daleks ->
			doctor#talk;
			let remaining_daleks =
				match doctor#attack_dalek dalek with
				| Some survivor -> survivor :: other_daleks
				| None -> other_daleks
			in
			(remaining_daleks, other_doctors @ [doctor], people)
		| _ -> (daleks, doctors, people)

	method private daleks_attack daleks doctors people =
		match daleks, people, doctors with
		| dalek :: other_daleks, person :: other_people, _ ->
			dalek#talk;
			let updated_dalek = dalek#exterminate person in
			(other_daleks @ [updated_dalek], doctors, other_people)
		| dalek :: other_daleks, [], doctor :: other_doctors ->
			dalek#talk;
			let updated_dalek = dalek#fire in
			let remaining_doctors =
				match doctor#try_regenerate with
				| Some regenerated ->
					print_endline "A Doctor regenerates and returns to the fight!";
					other_doctors @ [regenerated]
				| None ->
					print_endline "A Doctor fails to regenerate and falls in battle.";
					other_doctors
			in
			(other_daleks @ [updated_dalek], remaining_doctors, [])
		| _ -> (daleks, doctors, people)

	method do_time_war =
		print_endline self#to_string;
		let rec battle daleks doctors people reserve turn =
			if daleks = [] || (doctors = [] && people = []) then
				self#finish_battle daleks doctors people reserve
			else begin
				if turn > 1 then Unix.sleep 1;
				let doctors, people, reserve = self#call_reinforcements doctors people reserve in
				let doctors_turn = doctors <> [] && Random.bool () in
				if turn mod 10 = 0 then self#display_status daleks doctors people reserve;
				let daleks, doctors, people =
					if doctors_turn then self#doctors_attack daleks doctors people
					else self#daleks_attack daleks doctors people
				in
				battle daleks doctors people reserve (turn + 1)
			end
		in
		battle dalek_members doctor_members people_members reinforcements 1
end
