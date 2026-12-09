class doctor initial_name initial_age (initial_sidekick : People.people) = object (self)
	val name : string = initial_name
	val age : int = initial_age
	val sidekick : People.people = initial_sidekick
	val hp : int = 100

	method to_string = name ^ " [age: " ^ string_of_int age ^ "] [sidekick: "
        ^ sidekick#to_string ^ "] [hp:" ^ string_of_int hp ^ "]"

	method talk = print_endline "Hi! I’m the Doctor!"

	method travel_in_time (start : int) (arrival : int) =
		print_endline {|
        ___
       [___]
    ___|___|___
   | POLICE BOX |
   |------------|
   | [] []|[] []|
   | [] []|[] []|
   |------|-----|
   |  __  |  __ |
   | |__| | |__||
   |      |    o|
   |  __  |  __ |
   | |__| | |__||
   |______|_____|
  /______________\|};
        {< age = age + arrival - start >}

	method use_sonic_screwdriver = print_endline
        "Whiiiiwhiiiwhiii Whiiiiwhiiiwhiii Whiiiiwhiiiwhiii"

	method attack_dalek (target : Dalek.dalek) =
		self#use_sonic_screwdriver;
		if target#get_shield then
			Some target#disable_shield
		else begin
			target#die;
			None
		end

    method try_regenerate =
        if Random.bool () then
            Some self#regenerate
        else
            None

	method private regenerate = {< hp = 100 >}
end
