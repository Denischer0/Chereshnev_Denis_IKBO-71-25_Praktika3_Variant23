# UVM, variant 23

Assembler and interpreter for an educational accumulator virtual machine.

## Instruction set

Each instruction is a little-endian integer. Field A (opcode) takes bits
0-4, field B starts at bit 5.

| Mnemonic | A | B bits | Size | Meaning |
|----------|---|--------|------|---------|
| `load c`  | 31 | 8  | 2 bytes | accumulator = c |
| `read o`  | 1  | 12 | 3 bytes | accumulator = mem[accumulator + o] |
| `write a` | 9  | 18 | 3 bytes | mem[a] = accumulator |
| `add a`   | 4  | 18 | 3 bytes | mem[a] = mem[a] + accumulator |

Test vectors from the specification: `load 201` -> `0x3F, 0x19`;
`read 241` -> `0x21, 0x1E, 0x00`; `write 967` -> `0xE9, 0x78, 0x00`;
`add 170` -> `0x44, 0x15, 0x00`.

## Assembly language

One instruction per line: `mnemonic argument`. Numbers are decimal or
`0x` hexadecimal. A semicolon starts an ignored remainder of the line.

```
load 5
write 1000
```

## Usage

Assembler (prints the number of instructions; `--test` prints bytes,
`--show-ir` prints fields and values):

```
PYTHONPATH=src python3 -m uvm.assembler examples/copy.asm out/copy.bin --test
```

Interpreter (CSV dump of addresses FIRST..LAST inclusive):

```
PYTHONPATH=src python3 -m uvm.interpreter out/copy.bin out/dump.csv --range 2000 2003
```

Code and data share one memory: the program is loaded at address 0,
so data addresses must lie beyond the code.

Vector addition generator (result is stored into the first vector):

```
PYTHONPATH=src python3 -m uvm.vector_add --first 1 2 3 4 5 --second 10 20 30 40 50
```

## Build and tests

```
make test
make demo
```

## Examples

- `examples/copy.asm` copies an array from address 1500 to 2000.
- `examples/vector_add_1.asm` ... `vector_add_3.asm` add two vectors of
  length 5; the first vector is at 1000, the second at 1100.
