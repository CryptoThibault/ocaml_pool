open Molecule

class virtual reaction (start : molecule list) (result : molecule list) = object
	val start = start
	val result = result

	method virtual get_start : (Molecule.molecule * int) list

	method virtual get_result : (Molecule.molecule * int) list

	method virtual balance : reaction

	method virtual is_balanced : bool
end
