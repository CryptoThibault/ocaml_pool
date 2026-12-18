type project = string * string * int

let zero = ("", "", 0)

let combine first second =
	let name1, _, grade1 = first in
	let name2, _, grade2 = second in
	let new_grade = (grade1 + grade2) / 2 in
	let new_status = if new_grade > 80 then "succeed" else "failed" in
	(name1 ^ name2, new_status, new_grade)

let fail project =
	let name, _, _ = project in
	(name, "failed", 0)

let success project =
	let name, _, _ = project in
	(name, "succeed", 80)
