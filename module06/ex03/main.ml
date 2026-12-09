let () =
	let rose = new People.people "Rose" in
	let rory = new People.people "Rory" in
	let people = new Army.army in
	let people_full = (people#add rose)#add rory in
	let people_less = people_full#delete in
	let people_empty = people_less#delete in
	Printf.printf "People -> %d -> %d -> %d -> %d\n"
		(List.length people#get_members) (List.length people_full#get_members)
		(List.length people_less#get_members) (List.length people_empty#get_members);
	let ninth = new Doctor.doctor "Ninth Doctor" 900 rose in
	let tenth = new Doctor.doctor "Tenth Doctor" 903 rory in
	let doctors = new Army.army in
	let doctors_full = (doctors#add ninth)#add tenth in
	let doctors_less = doctors_full#delete in
	let doctors_empty = doctors_less#delete in
	Printf.printf "Doctors -> %d -> %d -> %d -> %d\n"
		(List.length doctors#get_members) (List.length doctors_full#get_members)
		(List.length doctors_less#get_members) (List.length doctors_empty#get_members);
	let daleks = new Army.army in
	let daleks_full = (daleks#add (new Dalek.dalek))#add (new Dalek.dalek) in
	let daleks_less = daleks_full#delete in
	let daleks_empty = daleks_less#delete in
	Printf.printf "Daleks -> %d -> %d -> %d -> %d\n"
		(List.length daleks#get_members) (List.length daleks_full#get_members)
		(List.length daleks_less#get_members) (List.length daleks_empty#get_members)
