org 0x100
	
section .data
%include "CUBEI.inc"
%include "GEN.inc"
section .text
start:
	mov ax, 0x13
	int 0x10
	push ds
	pop es

	call get_pal
	call get_seed
	call get_stars
	call get_tab
	
	mov ax, es
	add ax, 0x1000
	mov [bbuf_addr], ax
	mov es, ax
	
	jmp loop
	
get_seed:
	xor ah, ah 
	int 0x1A
	mov [seed], dx
	ret

xorshift:	
	lea bx, [seed]
	mov ax, [bx]
	shl ax, 7
	xor ax, [bx]
	mov [bx], ax

	mov ax, [bx]
	shr ax, 9
	xor ax, [bx]
	mov [bx], ax

	mov ax, [bx]
	shl ax, 8
	xor ax, [bx]
	mov [bx], ax
	ret
	
get_stars:
	lea si, [stars]
	mov cx, 50
.l:
	push cx

	call xorshift
	xor dx, dx
	mov cx, 320
	div cx
	sub dx, 160
	mov [si], dx

	call xorshift
	xor dx, dx
	mov cx, 200
	div cx
	sub dx, 100
	mov [si+2], dx

	call xorshift
	and ax, 2047
	add ax, 128
	mov [si+4], ax

	pop cx
	add si, 6
	dec cx
	jnz .l
	ret
get_tab:
	finit
	xor edi, edi
	mov cx, 256
.l:
	mov eax, edi
	sar eax, 2
	mov dword [tmpf], eax
	
	fldpi
	fmul 	dword [scale]
	fimul 	dword [tmpf]
	fdiv 	dword [tab]
	fsin
	fmul 	dword [fixp]
	fistp 	dword [sintab+edi]	
	add edi, 4
	dec cx
	jnz .l
	ret

	
fill_triangle:
	mov eax, [y1]
	mov ebx, [y0]	
	cmp eax, ebx
	jl .s1
.r2:
	mov eax, [y2]
	mov ebx, [y0]	
	cmp eax, ebx
	jl .s2
.r3:	
	mov eax, [y2]
	mov ebx, [y1]	
	cmp eax, ebx
	jl .s3
	jmp .l1
.s1:
	mov [y0], eax
	mov [y1], ebx
	
	mov eax, [x1]
	mov ebx, [x0]
	mov [x0], eax
	mov [x1], ebx
	jmp .r2
.s2:
	mov [y0], eax
	mov [y2], ebx

	mov eax, [x2]
	mov ebx, [x0]
	mov [x0], eax
	mov [x2], ebx
	jmp .r3
.s3:
	mov [y1], eax
	mov [y2], ebx

	mov eax, [x2]
	mov ebx, [x1]
	mov [x1], eax
	mov [x2], ebx

.l1:
	mov eax, [y1]
	mov ebx, [y0]
	cmp eax, ebx
	jle .br
	mov eax, [x2]
	mov ebx, [x0]
	sub eax, ebx
	sal eax, 16
	mov ecx, [y2]
	mov edx, [y0]
	sub ecx, edx
	cdq
	idiv ecx
	mov dword [dx_l], eax

	mov eax, [x1]
	mov ebx, [x0]
	sub eax, ebx
	sal eax, 16
	mov ecx, [y1]
	mov edx, [y0]
	sub ecx, edx
	cdq
	idiv ecx
	mov dword [dx_s], eax

	mov eax, [x0]
	sal eax, 16
	mov ebx, [x0]
	sal ebx, 16
	mov edx, [y0]
.yl:
	mov [curx1], eax
	mov [curx2], ebx
	mov [cury], edx
	call scanline
	add eax, [dx_l]
	add ebx, [dx_s]
	inc edx
	cmp edx, [y1]
	jl .yl

.br:
	mov eax, [y2]
	mov ebx, [y1]
	cmp eax, ebx
	jle .e
	mov eax, [x2]
	mov ebx, [x0]
	sub eax, ebx
	sal eax, 16
	mov ecx, [y2]
	mov edx, [y0]
	sub ecx, edx
	cdq
	idiv ecx
	mov dword [dx_l], eax
	mov eax, [x2]
	mov ebx, [x1]
	sub eax, ebx
	sal eax, 16
	mov ecx, [y2]
	mov edx, [y1]
	sub ecx, edx
	cdq
	idiv ecx
	mov dword [dx_s], eax	
	mov eax, [x0]
	sal eax, 16
	mov ebx, [dx_l]
	mov edx, [y1]
	sub edx, [y0]
	imul ebx, edx
	add eax, ebx
	mov ebx, [x1]
	sal ebx, 16
	mov edx, [y1]	
.yl2:
	mov [cury], edx
	mov [curx1], eax
	mov [curx2], ebx
	call scanline
	add eax, [dx_l]
	add ebx, [dx_s]
	
	inc edx
	cmp edx, [y2]
	jle .yl2
.e:
	ret

scanline:
	push edx
	push edi
	push eax
	push ebx
	mov eax, [curx1]
	mov ebx, [curx2]
	sar eax, 16
	sar ebx, 16
	cmp eax, ebx
	jle .l 
	xchg eax, ebx
.l:
	mov edx, eax
	sub ebx, eax
	inc ebx
	mov cx, bx
	mov eax, [cury]
	mov ebx, eax
	sal eax, 6
	sal ebx, 8
	add eax, ebx
	add eax, edx
	mov di, ax
	mov al, [ccolor]
	rep stosb
	pop ebx
	pop eax
	pop edi
	pop edx
	ret

loop:
	mov eax, [f_steps]
	cmp eax, 63
	jg .d
	inc eax
	mov [f_steps], eax
	
	call fadein	
.d:
	call clear_scr
	mov cx, 50
	lea si, [stars]
.stars:
	push cx
	movsx eax, word [si]
	movsx ebx, word [si+2]
	movzx ecx, word [si+4]
	cmp ecx, 20
	jle .res
	shl eax, 8
	cdq
	idiv ecx
	add eax, 160
	test eax, eax
	jl .res
	cmp eax, 320
	jge .res
	mov [xp], eax

	mov eax, ebx
	shl eax, 8
	cdq
	idiv ecx
	add eax, 100
	test eax, eax
	jl .res
	cmp eax, 200
	jge .res           
	mov [yp], eax

	mov edx, ecx
	shr edx, 7          
	mov al, 31
	sub al, dl          
	cmp al, 18
	jae .color_ok
	mov al, 18
.color_ok:
	mov byte [ccolor], al
	mov ebx, [xp]
	mov eax, [yp]
	call plot
	sub cx, 4         
	jmp .n2
.res:
	mov cx, 2048
.n2:
	mov [si+4], cx
	add si, 6
	pop cx
	dec cx
	jnz .stars
	lea esi, [angle]
	mov eax, [angle_u]
	add eax, [esi]
	mov [esi], eax
	mov edi, eax
	and edi, 255
	lea esi, [sintab + edi*4]
	mov ebx, [esi]
	mov [sinv], ebx
	add edi, 64
	and edi, 255
	mov eax, [sintab + edi*4]
	mov [cosv], eax	

	lea esi, [vs]
	lea edi, [vs2]
	mov ecx, 8
.loop:
	push ecx
	mov ecx, [esi+4]
	mov dword [ynp], ecx
	imul ecx, [cosv]
	mov edx, [esi+8]
	imul edx, [sinv]
	sub ecx, edx
	sar ecx, 16
	mov [y], ecx 

	mov ecx, [ynp]
	imul ecx, [sinv]
	mov edx, [esi+8]
	imul edx, [cosv]
	add ecx, edx
	sar ecx, 16
	mov [z], ecx	

	mov ecx, [esi]
	mov dword [ynp], ecx	
	imul ecx, [cosv]
	mov edx, [z]
	imul edx, [sinv]
	add ecx, edx
	sar ecx, 16	
	mov [x], ecx	

	mov ecx, [ynp]
	imul ecx, [sinv]
	neg ecx
	mov edx, [z]
	imul edx, [cosv]
	add ecx, edx
	sar ecx, 16
	mov [z], ecx	

	mov eax, [x]
	mov ebx, [y]
	mov ecx, [z]
	add ecx, 2048
	sal eax, 8
	cdq
	idiv ecx
	add eax, 160
	mov [xp], eax

	mov eax, ebx
	sal eax, 8
	cdq
	idiv ecx
	add eax, 100
	mov [yp], eax	

	mov ebx, [xp]
	mov [edi], ebx
	mov [edi+4], eax 
	add esi, 12
	add edi, 8
	pop ecx
	dec ecx
	jnz .loop

	lea edi, [vs2]
	lea esi, [tria]
	mov ecx, 12
	mov byte [ccolor], 0x09
.tri:
	push ecx
	mov eax, ecx
	and eax, 1
	test al, al
	jnz .t
	mov [ccolor], cl
.t:
	mov ecx, [esi]
	mov edx, [esi+4]	
	mov eax, [edi+ecx*8]
	mov ebx, [edi+edx*8]
	mov ecx, [edi+ecx*8 + 4]
	mov edx, [edi+edx*8 + 4]
	mov dword [x0], eax
	mov dword [x1], ebx
	mov dword [y0], ecx
	mov dword [y1], edx
	mov ecx, [esi+8]
	mov eax, [edi+ecx*8]
	mov edx, [edi+ecx*8 + 4]
	mov dword [x2], eax
	mov dword [y2], edx
	mov eax, [x1]
	mov ebx, [x0]
	sub eax, ebx
	mov ecx, [y2]
	mov edx, [y0]
	sub ecx, edx
	imul eax, ecx
	mov [xc], eax
	mov eax, [x2]
	mov ebx, [x0]
	sub eax, ebx
	mov ecx, [y1]
	mov edx, [y0]
	sub ecx, edx
	imul eax, ecx
	sub eax, [xc]
	test eax, eax
	jle .n
	call fill_triangle	
.n:
	add esi, 12
	pop ecx
	dec ecx
	jnz .tri
	push ds
	push es
	mov ax, [bbuf_addr]
	mov ds, ax	
	mov ax, 0xA000
	mov es, ax
	xor si, si
	xor di, di
	mov cx, 16000
	rep movsd
	pop es
	pop ds
	
	in al, 0x60
	dec al
	jnz loop
call text_mode
