class virtual molecule name (atoms : Atom.atom list) = object (self)
	val formula =
		let compare_atoms first second =
			match first#symbol, second#symbol with
			| "C", "C"
			| "H", "H" -> 0
			| "C", _ -> -1
			| _, "C" -> 1
			| "H", _ -> -1
			| _, "H" -> 1
			| _, _ -> String.compare first#symbol second#symbol
		in
		let rec count remaining atoms_count =
			match remaining with
			| [] -> List.rev atoms_count
			| atom :: rest ->
				match atoms_count with
				| (current, number) :: groups when current#equals atom ->
					count rest ((current, number + 1) :: groups)
				| _ ->
					count rest ((atom, 1) :: atoms_count)
		in
		let rec create remaining =
			match remaining with
			| [] -> ""
			| (atom, number) :: rest ->
				atom#symbol ^ (if number = 1 then "" else string_of_int number) ^ (create rest)
		in
		create (count (List.sort compare_atoms atoms) [])

	method name : string = name

	method formula : string = formula

	method to_string = name ^ " (" ^ formula ^ ")"

	method equals (other : molecule) = self#formula = other#formula

    method atoms : Atom.atom list = atoms
end

let hydrogen = new Atom.hydrogen
let carbon = new Atom.carbon
let oxygen = new Atom.oxygen
let lithium = new Atom.lithium
let nitrogen = new Atom.nitrogen
let sulfur = new Atom.sulfur

class dioxygen = object
	inherit molecule "Dioxygen" [oxygen; oxygen]
end

class water = object
	inherit molecule "Water" [hydrogen; hydrogen; oxygen]
end

class carbon_dioxide = object
	inherit molecule "Carbon Dioxide" [carbon; oxygen; oxygen]
end

class carbon_monoxide = object
	inherit molecule "Carbon Monoxide" [carbon; oxygen]
end

class carbon = object
	inherit molecule "Carbon" [carbon]
end

class sulfuric_acid = object
	inherit molecule "Sulfuric Acid" [
		oxygen; hydrogen; sulfur; oxygen; hydrogen; oxygen; oxygen
	]
end

class caffeine = object
	inherit molecule "Caffeine" [
		oxygen; hydrogen; carbon; nitrogen; hydrogen; carbon;
		hydrogen; nitrogen; carbon; hydrogen; oxygen; carbon;
		hydrogen; carbon; nitrogen; hydrogen; carbon; hydrogen;
		carbon; hydrogen; nitrogen; carbon; hydrogen; hydrogen
	]
end

class lithium_carbonate = object
	inherit molecule "Lithium Carbonate" [
		oxygen; lithium; oxygen; carbon; lithium; oxygen
	]
end
