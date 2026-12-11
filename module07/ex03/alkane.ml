open Molecule

class virtual alkane name (atoms : Atom.atom list) = object
	inherit Molecule.molecule name atoms
end

class methane = object
	inherit alkane "Methane" [carbon; hydrogen; hydrogen; hydrogen; hydrogen]
end

class ethane = object
	inherit alkane "Ethane" [
		carbon; carbon;
		hydrogen; hydrogen; hydrogen; hydrogen; hydrogen; hydrogen
	]
end

class propane = object
	inherit alkane "Propane" [
		carbon; carbon; carbon;
		hydrogen; hydrogen; hydrogen; hydrogen;
		hydrogen; hydrogen; hydrogen; hydrogen
	]
end

class butane = object
	inherit alkane "Butane" [
		carbon; carbon; carbon; carbon;
		hydrogen; hydrogen; hydrogen; hydrogen; hydrogen;
		hydrogen; hydrogen; hydrogen; hydrogen; hydrogen
	]
end

class octane = object
	inherit alkane "Octane" [
		carbon; carbon; carbon; carbon; carbon; carbon; carbon; carbon;
		hydrogen; hydrogen; hydrogen; hydrogen; hydrogen; hydrogen;
		hydrogen; hydrogen; hydrogen; hydrogen; hydrogen; hydrogen;
		hydrogen; hydrogen; hydrogen; hydrogen; hydrogen; hydrogen
	]
end
