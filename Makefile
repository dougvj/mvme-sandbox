all: a.srec

diss: a.out
	m68k-elf-objdump -D a.out

a.out:
	m68k-elf-as -a test.as

a.srec: a.out
	m68k-elf-objcopy -O srec a.out a.srec

clean:
	-rm *.srec *.out
