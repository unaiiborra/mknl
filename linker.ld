ENTRY(_start)

PHDRS
{
	/* Flags bitmask: R=4, W=2, X=1 (RX=5, RW=6) */
	r      PT_LOAD FLAGS(4);
	rx     PT_LOAD FLAGS(5);
	rw     PT_LOAD FLAGS(6);
}

SECTIONS {
	. = L_KERNEL_BASE;

	.text : {
		L_TEXT_START = .;
		KEEP(*(.text.boot))
		L_VECTORS_START = .;
		KEEP(*(.vectors))
		L_VECTORS_END = .;
		*(.text)
		*(.text.*)
		L_TEXT_END = .;
	} :rx

	.rodata : ALIGN(4096) {
		L_RODATA_START = .;
		*(.rodata)
		*(.rodata.*)
		L_RODATA_END = .;
	} :r

	.data : ALIGN(4096) {
		L_DATA_START = .;
		*(.data)
		*(.data.*)
		L_DATA_END = .;
	} :rw

	.bss (NOLOAD) : {
		L_BSS_START = .;
		*(.bss)
		*(.bss.*)
		*(COMMON)
		L_BSS_END = .;
	} :rw

	.stacks (NOLOAD) : ALIGN(16) {
		L_EL2_STACK_START = .;
		. += L_EL2_STACK_SIZE;
		L_EL2_STACK_END = .;

		. = ALIGN(16);

		L_EL1_STACK_START = .;
		. += L_EL1_STACK_SIZE;
		L_EL1_STACK_END = .;
	} :rw

	L_TEXT_SIZE      = L_TEXT_END - L_TEXT_START;
	L_VECTORS_SIZE   = L_VECTORS_END - L_VECTORS_START;
	L_RODATA_SIZE    = L_RODATA_END - L_RODATA_START;
	L_DATA_SIZE      = L_DATA_END - L_DATA_START;
	L_BSS_SIZE       = L_BSS_END - L_BSS_START;
	L_STACKS_SIZE    = L_EL1_STACK_END - L_EL2_STACK_START;
}
