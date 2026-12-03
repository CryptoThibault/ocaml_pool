let jokes = [|
	"Why does the little girl fall off the swing? Because she has no arms.";
	"What’s yellow and waiting? Jonathan.";
	"It's the story of a zoophile taking a running start.";
	"What do a priest and a gifted person have in common? They both skipped a grade.";
	"What do you call a dwarf who works at the post office? A dwarf-postman."
|]

let () =
	Random.self_init ();
	print_endline jokes.(Random.int (Array.length jokes))
