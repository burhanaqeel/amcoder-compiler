# AMCoder Compiler

A compiler for AMCoder, a small teaching language, written in plain Python with no dependencies. It runs every classic compiler phase, from lexing to target code generation, and then executes the result on a simulated register machine. Each phase prints its output, so you can follow a program through the whole pipeline.

![Python](https://img.shields.io/badge/Python-3776AB?style=flat&logo=python&logoColor=white) [![License: MIT](https://img.shields.io/badge/license-MIT-blue?style=flat)](LICENSE)

## Quick start

You need Python 3.7 or later.

```sh
git clone https://github.com/burhanaqeel/amcoder-compiler.git
cd amcoder-compiler
python main.py
```

Type a program, then `ENDCODE` on its own line to compile and run it. Type `EXIT` to quit. `run.sh` and `run.bat` create a virtual environment and start the compiler for you. More sample programs, including ones that should fail, are in [`codeexample.txt`](codeexample.txt).

## Example

```text
AMint a;
AMint b;
a = 20;
b = a * 2 + 5;
ENDCODE
```

The optimized three-address code, a few lines of the target code, and the simulated result:

```text
a = 20
t1 = a * 2
t2 = t1 + 5
b = t2

    MOV #2, R1
    MUL R0, R1, R0
    STORE R0, t1

Final variable states:
  a = 20
  b = 45
```

## The AMCoder language

| Category | Syntax |
| --- | --- |
| Types | `AMint`, `AMfloat`, `AMdouble`, `AMchar`, `AMbool`, `AMstring` |
| Control flow | `startIf` / `otherIf` / `otherwise`, `AMwhile`, `AMdo`, `AMfor` |
| Casts | `Static`, `Dynamic`, `Const` |
| Operators | `+ - * / ** %%`, `== != < <= > >=`, `= ++ --`, pointer operators `@ & \|` |

## Pipeline

| Phase | File | Output |
| --- | --- | --- |
| Lexical analysis | `Lexical_Analyzer.py` | Token stream and symbol table |
| Syntax analysis | `syntax_analyzer.py` | Abstract syntax tree from a recursive-descent parser |
| Semantic analysis | `semantic_analyzer.py` | Type and scope checks, such as undeclared or duplicate variables |
| Intermediate code | `intermediate_code_generator.py` | Three-address code |
| Optimization | `code_optimizer.py` | Constant folding and dead-code elimination |
| Code generation | `target_code_generator.py` | Assembly-like code with register allocation |
| Simulation | `main.py` | Runs the generated code and prints the final variable values |

Each phase reports its own errors (unknown symbols, invalid structure, type mismatches) and stops the pipeline at the first failing phase.

## Built with

Python 3, using only the standard library.

## License

MIT. See [LICENSE](LICENSE).
