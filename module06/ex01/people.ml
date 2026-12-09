class people initial_name = object
	val name : string = initial_name
	val hp : int = 100

	method get_name = name

	method to_string = name ^ " [hp:" ^ string_of_int hp ^ "]"

	method talk = print_endline ("I’m " ^ name
        ^ "! Do you know the Doctor?")

	method die = print_endline "Aaaarghh!"

	initializer print_endline (name ^ " appeared with " ^ string_of_int hp ^ " hp!")
end
