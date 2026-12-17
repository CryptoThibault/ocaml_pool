class virtual atom name symbol atomic_number = object (self)
	method name : string = name

	method symbol : string = symbol

	method atomic_number : int = atomic_number

	method to_string = self#name ^ " (" ^ self#symbol
		^ "), Z=" ^ string_of_int self#atomic_number

	method equals (other : atom) = other#atomic_number = self#atomic_number
end

class hydrogen = object
	inherit atom "Hydrogen" "H" 1
end

class carbon = object
	inherit atom "Carbon" "C" 6
end

class oxygen = object
	inherit atom "Oxygen" "O" 8
end

class lithium = object
	inherit atom "Lithium" "Li" 3
end

class nitrogen = object
	inherit atom "Nitrogen" "N" 7
end

class sulfur = object
	inherit atom "Sulfur" "S" 16
end
