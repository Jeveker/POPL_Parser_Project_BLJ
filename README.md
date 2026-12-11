# Python Parser Project
CS4450 – Principles of Programming Languages | Fall 2026
Group Members: Luke Johnson, Jack Eveker, Bhushan Sreekrishnavilas

Project Description: 
  In this project we are implementing a parser for Python language, using Context-free Grammar
with ANTLR. We will also be writing grammar for Python for the parsing operation.

## Requirements
 
| Requirement | Version | Purpose |
|---|---|---|
| Python | 3.10 or newer | runs the parser driver |
| ANTLR | 4.13.2 | generates the parser from the grammar |

## Supported Features

| Deliverable | Features |
| --- | --- |
| Deliverable 1 | Arithmetic operators (`+`, `-`, `*`, `/`, `%`) and assignment operators (`=`, `+=`, `-=`, `*=`, `/=`) |
| Deliverable 2 | `if`, `elif`, and `else` statements; comparison operators (`<`, `<=`, `>`, `>=`, `==`, `!=`); logical operators (`and`, `or`, `not`) |
| Deliverable 3 | `while` and `for` loops, nested structures, and comment support |

The grammar also recognizes integers, floating-point numbers, strings, Boolean values, variable names, list literals, parenthesized expressions, `pass`, and `range()` with one to three arguments. Expression rules account for arithmetic and logical operator precedence.

## Implementation

Python uses indentation to distinguish blocks of code. To account for this, the grammar defines separate newline tokens for each indentation level. Block rules use these tokens to identify which statements belong to a conditional statement or loop. This allows nested structures to be recognized without an external lexer or additional source files.

Single-line and inline comments beginning with `#` are skipped during lexical analysis. Triple-quoted strings, which are commonly used as multiline comments, are recognized as string literals. Blank lines and comment-only lines are also accounted for in the newline rules.

## Project Files

| File | Description |
| --- | --- |
| `Deliverable3.g4` | Final combined ANTLR grammar containing lexer and parser rules for all three deliverables. |
| `project_deliverable_3.py` | Python test input containing examples of the required functionality. |
| `README.md` | Project documentation and instructions for running the parser. |

## Requirements and Setup

- ANTLR 4 (using the hosted ANTLR Lab environment).
- A web browser and an internet connection to access [ANTLR Lab](https://lab.antlr.org/).
- The grammar and Python test input files from this repository.

ANTLR Lab provides the ANTLR 4 environment, so no local Java installation, Python runtime, external lexer, or additional libraries are required for the web-based demonstration. The specific ANTLR 4 release used by the hosted service is managed by ANTLR Lab; this project does not pin a local runtime version.

## How to Run the Parser

1. Open [ANTLR Lab](https://lab.antlr.org/).
2. Open `Deliverable3.g4` from this repository and copy its entire contents into the grammar editor.
3. Open `project_deliverable_3.py` and copy its contents into the input editor.
4. Select `program` as the starting rule.
5. Generate the parse tree using the website's parse controls.
6. Review the parse tree and check the error output for lexical or syntax errors.

The expected output is a parse tree showing how the input is organized according to the grammar rules, including assignments, expressions, conditional statements, loops, and nested blocks.

## Project Demo

The demonstration video explains the grammar and demonstrates the generation of a parse tree in ANTLR Lab using the provided test input.

**Demo video:** [Access Via link]([url](https://drive.google.com/file/d/1jiOjizI-646ToVjb2ut4PtmnNkPazpOR/view?usp=sharing))


