void
emit(int opcode, int count)
{
	emit_byte(opcode);

	if (count > 1)
		emit_byte(value);

	if (count > 2)
		emit_byte(value >> 8);
}

void
emit_byte(int byte)
{
	int index;

	if (lstloc < 0)
		lstloc = curloc;

	if (pass == 1) {
		curloc++;
		return;
	}

	byte &= 0xff;

	if (disk) {
		if (curloc >= 0x2000 && curloc <= 0x2aff)
			index = curloc - 0x2000;
		else if (curloc >= 0xbf00 && curloc <= 0xbfff)
			index = curloc - 0xbf00 + 48 * 256;
		else if (curloc >= 0xde00 && curloc <= 0xfeff)
			index = curloc - 0xde00 + 15 * 256;
		else if (curloc >= 0xff00 && curloc <= 0xffff)
			index = curloc - 0xff00 + 49 * 256;
		else {
			printf("address %04x is out of range\n", curloc);
			exit(1);
		}
		if (disk[index] != byte) {
			if (err_count < 10)
				printf("compare error at %04x expected %02x have %02x\n", curloc, disk[index], byte);
			err_count++;
		}
		cmp_count++;
	}

	mem[curloc++] = byte;
}
