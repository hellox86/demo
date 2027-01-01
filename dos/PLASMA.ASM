org 0x100
section .data
%include "GEN.inc"
	
section .text
stars:
	mov ax, 0x13
	int 0x10
	mov ax, es
	add ax, 0x1000
	mov [bbuf_addr], ax
	mov es, ax

	jmp loop

loop:
	
	in al, 0x60
	dec al
	jnz loop
call text_mode
