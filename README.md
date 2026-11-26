# ocaml_pool

A collection of beginner exercises for learning OCaml. Each exercise lives in its own directory and includes example calls to run the code.

`module00` introduces functions, conditionals, recursion, and console output through three exercises: checking a number's sign, counting down to zero, and computing integer powers.

With `ocamlopt` and `make` installed, build and run an exercise from the repository root:

```sh
make -C module00 ex00
./module00/ex00/out
```

Use `make -C module00` to build all exercises, or `make -C module00 fclean` to remove generated files.
