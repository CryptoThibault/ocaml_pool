class dalek = object
	val name : string =
		let characters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789" in
		"Dalek"
		^ String.make 1 (String.get characters (Random.int (String.length characters)))
		^ String.make 1 (String.get characters (Random.int (String.length characters)))
		^ String.make 1 (String.get characters (Random.int (String.length characters)))
	val hp : int = 100
	val shield : bool = true

	method get_shield = shield

	method disable_shield = {< shield = false >}

	method fire = {< shield = not shield >}

	method to_string = name ^ " [hp:" ^ string_of_int hp ^ "] [shield:" ^ string_of_bool shield ^ "]"

	method talk =
		print_endline (
			match Random.int 4 with
			| 0 -> "Explain! Explain!"
			| 1 -> "Exterminate! Exterminate!"
			| 2 -> "I obey!"
			| 3 -> "You are the Doctor! You are the enemy of the Daleks!"
			| _ -> "error"
		)

	method exterminate (victim : People.people) =
        victim#die;
		{< shield = not shield >}

	method die = print_endline "Emergency Temporal Shift!"
end
