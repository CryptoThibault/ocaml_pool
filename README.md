# ocaml_pool

A collection of beginner exercises for learning OCaml, with example calls in each exercise.

## Modules

### Basic syntax and semantics

`module00` covers functions, conditionals, recursion, predicates, string transformations, and formatted output.

### Recursion and higher-order functions

`module01` covers optional arguments, mutual and tail recursion, higher-order functions, numerical sequences, summation, and approximation of π.

### Pattern Matching and Data Types

`module02` covers pattern matching, lists, variants, records, and a DNA-to-protein simulation.

### OCaml's modules language

`module03` covers nested modules, interfaces, and abstract types through playing cards and shuffled decks.

### Imperative features

`module04` covers loops, mutable state, arrays, file handling, and nearest-neighbor classification.

### Functors

`module05` covers functors, module signatures, type sharing, and destructive substitution through sets, hash tables, fixed-point numbers, and expression evaluators.

### Object oriented programming - 1

`module06` covers classes, private methods, immutable object updates, and parameterized classes through a Doctor Who battle simulation.

### Object oriented programming - 2

`module07` covers virtual classes, inheritance, and subtyping through molecules and balanced combustion reactions.

### Monoids and Monads

`module08` covers monoids, arithmetic functors, and monads for exception handling and set operations.

## Build and run

With `ocamlopt` and `make` installed, build and run an exercise from the repository root:

```sh
make -C module00 ex00
./module00/ex00/out
```

Use `make -C module00` to build all exercises, or `make -C module00 fclean` to remove generated files.
Replace `module00` with the desired module directory.
From `module06` onward, use the Makefile inside each exercise, for example `make -C module07/ex00`.
