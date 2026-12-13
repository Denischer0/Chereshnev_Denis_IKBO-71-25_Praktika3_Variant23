PYTHON ?= python3
export PYTHONPATH := src

.PHONY: test demo clean

test:
	$(PYTHON) -m unittest discover -s tests -t .

demo:
	mkdir -p out
	$(PYTHON) -m uvm.assembler examples/vector_add_1.asm out/p.bin --test
	$(PYTHON) -m uvm.interpreter out/p.bin out/dump.csv --range 1000 1004
	cat out/dump.csv

clean:
	rm -rf out
