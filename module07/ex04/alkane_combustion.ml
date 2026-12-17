open Reaction

class alkane_combustion (alkanes : Alkane.alkane list) =
	let alkanes =
		List.sort_uniq (fun first second ->
			String.compare first#formula second#formula
		) alkanes
	in
	let initial_start =
		List.map (fun alkane -> (alkane :> Molecule.molecule)) alkanes
		@ [(new Molecule.dioxygen :> Molecule.molecule)]
	in
	let initial_result = [
		(new Molecule.carbon_dioxide :> Molecule.molecule);
		(new Molecule.water :> Molecule.molecule)
	] in
	object (self)
	inherit Reaction.reaction initial_start initial_result

	val start_coefficients = List.map (fun molecule -> (molecule, 1)) initial_start

	val result_coefficients = List.map (fun molecule -> (molecule, 1)) initial_result

	method get_start =
		if self#is_balanced then start_coefficients
		else failwith "Reaction is not balanced"

	method get_result =
		if self#is_balanced then result_coefficients
		else failwith "Reaction is not balanced"

	method private count_atoms molecules symbol =
		List.fold_left (fun total (molecule, coefficient) ->
			let count =
				List.fold_left (fun count atom ->
					if atom#symbol = symbol then count + 1
					else count
				) 0 molecule#atoms
			in
			total + count * coefficient
		) 0 molecules

	method balance =
		let carbon = self#count_atoms start_coefficients "C" in
		let hydrogen = self#count_atoms start_coefficients "H" in
		let water = hydrogen / 2 in
		let oxygen_atoms = 2 * carbon + water in
		let factor = if oxygen_atoms mod 2 = 0 then 1 else 2 in
		let dioxygen = oxygen_atoms * factor / 2 in
		let balanced_start =
			List.map (fun (molecule, coefficient) ->
				if molecule#formula = "O2" then
					(molecule, dioxygen)
				else
					(molecule, coefficient * factor)
			) start_coefficients
		in
		let balanced_result =
			List.map (fun molecule ->
				if molecule#formula = "CO2" then
					(molecule, carbon * factor)
				else
					(molecule, water * factor)
			) initial_result
		in
		({< start_coefficients = balanced_start;
			result_coefficients = balanced_result >} :> Reaction.reaction)

	method is_balanced =
		self#count_atoms start_coefficients "C" = self#count_atoms result_coefficients "C"
		&& self#count_atoms start_coefficients "H" = self#count_atoms result_coefficients "H"
		&& self#count_atoms start_coefficients "O" = self#count_atoms result_coefficients "O"
end
