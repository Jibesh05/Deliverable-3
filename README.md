
## Team Members & Responsibilities

### 1. Ken – Comments & Whitespace
- Implement single-line comments using `#`.
- Implement multiline comments using triple quotes (`'''...'''`).
- Handle blank lines and whitespace correctly.
- Ensure comments do not interfere with existing grammar rules.

### 2. Gilbran – While Loops
- Implement `while` loop grammar rules.
- Support Boolean conditions using comparison and logical operators.
- Support `while True` and conditions with parentheses.
- Ensure while loops can contain assignments and conditional statements.

### 3. Dalin – For Loops
- Implement `for` loop grammar rules.
- Support iteration over arrays and variables.
- Support syntax such as `for data in array1:`.
- Ensure for loops can contain conditional statements and while loops.

### 4. Danny – Range Functions & Expressions
- Implement the `range()` function used in for loops.
- Support expressions such as `range(0, 5)`.
- Ensure arithmetic operations and variable assignments work correctly inside loops.
- Maintain compatibility with existing expression rules from previous deliverables.

### 5. Jibesh – Nested Blocks & Indentation
- Implement support for multiple levels of indentation.
- Ensure nested `if`, `elif`, `else`, `while`, and `for` statements parse correctly.
- Handle transitions between indentation levels.
- Ensure nested blocks terminate correctly when indentation decreases.

## Development Instructions

1. Each member should work on their assigned section in a separate `.g4` grammar file.
2. Test individual grammar implementations using [ANTLR Lab](https://lab.antlr.org/).
3. Make sure the implementation supports generalized Python syntax rather than only the exact statements in the sample.
4. Upload completed grammar files to this GitHub repository.
5. Combine all five implementations into one final grammar named `finalPython.g4`.
6. Test the combined grammar using the provided `project_deliverable_3.py` file.
7. Verify that the complete sample parses without syntax errors.
