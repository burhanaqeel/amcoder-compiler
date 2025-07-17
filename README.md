<p align="center">
  <img src="https://img.shields.io/badge/AM%20Coder-Compiler-blue?style=for-the-badge&logo=python" alt="AM Coder Compiler" width="400">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Python-3.7+-blue.svg" alt="Python 3.7+">
  <img src="https://img.shields.io/badge/License-Educational-green.svg" alt="License">
  <img src="https://img.shields.io/badge/Status-Stable-brightgreen.svg" alt="Status">
</p>

<p align="center">
  A modular compiler implementation for the custom AMCoder programming language
</p>

---

## 📖 Overview

**AM Coder Compiler** is an educational compiler project that implements a complete compilation pipeline for the AMCoder language. This compiler demonstrates the fundamental phases of compilation:

<p align="center">
  <img src="https://img.shields.io/badge/Lexical%20Analysis-%E2%9C%93-success" alt="Lexical Analysis">
  →
  <img src="https://img.shields.io/badge/Syntax%20Analysis-%E2%9C%93-success" alt="Syntax Analysis">
  →
  <img src="https://img.shields.io/badge/Semantic%20Analysis-%E2%9C%93-success" alt="Semantic Analysis">
  →
  <img src="https://img.shields.io/badge/Intermediate%20Code-%E2%9C%93-success" alt="Intermediate Code">
  →
  <img src="https://img.shields.io/badge/Optimization-%E2%9C%93-success" alt="Optimization">
  →
  <img src="https://img.shields.io/badge/Target%20Code-%E2%9C%93-success" alt="Target Code">
</p>

## ✨ AMCoder Language Features

AMCoder is a custom programming language with the following features:

| Category | Features |
|----------|----------|
| **Data Types** | `AMint`, `AMchar`, `AMfloat`, `AMbool`, `AMstring`, `AMdouble` |
| **Control Flow** | `startIf`/`otherIf`/`otherwise`, `AMwhile`, `AMdo`, `AMfor` |
| **Type Casting** | `Static`, `Dynamic`, `Const` operators |
| **Operators** | Arithmetic: `+`, `-`, `*`, `/`, `**`, `%%`<br>Comparison: `==`, `!=`, `<=`, `>=`, `<`, `>`<br>Assignment: `=`<br>Increment/Decrement: `++`, `--`<br>Pointer operations: `@`, `&`, `\|` |

## 🏗️ Compiler Architecture

<p align="center">
  <img src="https://img.shields.io/badge/Modular-Design-blue?style=for-the-badge" alt="Modular Design">
</p>

The compiler is structured into several modular components, each handling a specific phase of compilation:

### 1️⃣ Lexical Analyzer (`Lexical_Analyzer.py`)
- 🔍 Tokenizes the source code into a stream of tokens
- 🏷️ Identifies keywords, identifiers, literals, operators, and delimiters
- 📝 Maintains a symbol table for identifiers
- 🧹 Handles comments and whitespace

### 2️⃣ Syntax Analyzer (`syntax_analyzer.py`)
- 🌳 Implements a recursive descent parser
- 🏗️ Builds an Abstract Syntax Tree (AST)
- ✅ Validates the syntactic structure of the program
- 🔄 Provides error recovery mechanisms

### 3️⃣ Semantic Analyzer (`semantic_analyzer.py`)
- 📊 Performs type checking and validation
- 📏 Enforces language rules (e.g., no duplicate declarations, use before declare)
- 🗂️ Manages symbol tables across different scopes
- ⚠️ Reports semantic errors

### 4️⃣ Intermediate Code Generator (`intermediate_code_generator.py`)
- 🔄 Translates the AST into Three-Address Code (TAC)
- 🧮 Handles expressions, assignments, and control flow
- 🏷️ Generates temporary variables and labels

### 5️⃣ Code Optimizer (`code_optimizer.py`)
- ⚡ Performs optimization passes on the intermediate code
- 🔢 Implements constant folding
- ✂️ Eliminates dead code
- 🚀 Improves code efficiency

### 6️⃣ Target Code Generator (`target_code_generator.py`)
- 🎯 Translates the optimized TAC into assembly-like code
- 📊 Manages register allocation
- 💾 Handles memory operations
- 📝 Generates executable instructions

### 7️⃣ Simulator (`main.py`)
- ▶️ Executes the generated assembly code
- 🖥️ Simulates a simple virtual machine with registers and memory
- 📊 Displays the final state of program variables

## 🚀 Usage

### 🔧 Setting Up the Environment

1. **Create a virtual environment** (recommended):
   ```bash
   # Create the virtual environment
   python -m venv venv
   
   # Activate the virtual environment
   # On Windows:
   venv\Scripts\activate
   # On macOS/Linux:
   source venv/bin/activate
   ```

2. **Install development dependencies** (optional):
   ```bash
   pip install -r requirements.txt
   ```

3. **Install the package in development mode** (optional):
   ```bash
   pip install -e .
   ```

### 🖥️ Running the Compiler

```bash
python main.py
```

This will start the interactive compiler. Enter your AMCoder code and type `ENDCODE` on a new line to compile and run. Type `EXIT` to quit the compiler.

### Example Code

```
// Basic example
AMint a;
AMint b;
a = 10;
b = a * 2 + 5;
```

### Compilation Process

<p align="center">
  <img src="https://img.shields.io/badge/Compilation-Process-orange?style=for-the-badge" alt="Compilation Process">
</p>

The compiler will process your code through all phases and display:

1. 📄 The original source code
2. 🔤 Lexical analysis results (token stream)
3. 🌳 The Abstract Syntax Tree
4. ✅ Semantic analysis results
5. 🔄 Intermediate code before optimization
6. ⚡ Optimized intermediate code
7. 🎯 Final target assembly code
8. 📊 Program output (simulated execution results)

## ⚠️ Error Handling

The compiler provides detailed error messages at each phase:

- 🔤 **Lexical errors**: Unrecognized symbols
- 🌳 **Syntax errors**: Invalid program structure
- 📊 **Semantic errors**: Type mismatches, undeclared variables, etc.

## 📁 Project Structure

| File | Description |
|------|-------------|
| `main.py` | Entry point and simulator implementation |
| `Lexical_Analyzer.py` | Tokenization and lexical analysis |
| `syntax_analyzer.py` | Parsing and AST construction |
| `semantic_analyzer.py` | Type checking and semantic validation |
| `intermediate_code_generator.py` | Three-Address Code generation |
| `code_optimizer.py` | Optimization techniques |
| `target_code_generator.py` | Assembly code generation |
| `codeexample.txt` | Example code snippets for testing |
| `input.txt` | Input file for testing |

## 🔮 Future Enhancements

<p align="center">
  <img src="https://img.shields.io/badge/Future-Roadmap-blueviolet?style=for-the-badge" alt="Future Roadmap">
</p>

Potential areas for extending the compiler:
- 🚀 Additional optimization techniques
- 🔄 More comprehensive error recovery
- 📚 Support for functions and procedures
- 📊 Enhanced type system
- 📦 Standard library implementation

## 📝 License

This project is an educational tool designed to demonstrate compiler construction principles.

---

<p align="center">
  <img src="https://img.shields.io/badge/Made%20with-%E2%9D%A4%EF%B8%8F-red.svg" alt="Made with love">
  <br>
  <sub>AM Coder Compiler - A Modular Compiler Implementation</sub>
</p> 