org 0x100

section .bss
	
stars 	resw 150
	
section .data
sintab 	dd 0, 1608, 3215, 4821, 6423, 8022, 9616, 11204, 12785, 14359, 15923, 17479, 19024, 20557, 22078, 23586, 25079, 26557, 28020, 29465, 30893, 32302, 33692, 35061, 36409, 37736, 39039, 40319, 41575, 42806, 44011, 45189, 46340, 47464, 48558, 49624, 50660, 51665, 52639, 53581, 54491, 55368, 56212, 57022, 57797, 58538, 59243, 59913, 60547, 61144, 61705, 62228, 62714, 63162, 63571, 63943, 64276, 64571, 64826, 65043, 65220, 65358, 65457, 65516, 65536 
	dd 65516, 65457, 65358, 65220, 65043, 64826, 64571, 64276, 63943, 63571, 63162, 62714, 62228, 61705, 61144, 60547, 59913, 59243, 58538, 57797, 57022, 56212, 55368, 54491, 53581, 52639, 51665, 50660, 49624, 48558, 47464, 46340, 45189, 44011, 42806, 41575, 40319, 39039, 37736, 36409, 35061, 33692, 32302, 30893, 29465, 28020, 26557, 25079, 23586, 22078, 20557, 19024, 17479, 15923, 14359, 12785, 11204, 9616, 8022, 6423, 4821, 3215, 1608, 0
	dd -1608, -3215, -4821, -6423, -8022, -9616, -11204, -12785, -14359, -15923, -17479, -19024, -20557, -22078, -23586, -25079, -26557, -28020, -29465, -30893, -32302, -33692, -35061, -36409, -37736, -39039, -40319, -41575, -42806, -44011, -45189, -46340, -47464, -48558, -49624, -50660, -51665, -52639, -53581, -54491, -55368, -56212, -57022, -57797, -58538, -59243, -59913, -60547, -61144, -61705, -62228, -62714, -63162, -63571, -63943, -64276, -64571, -64826, -65043, -65220, -65358, -65457, -65516, -65536 
	dd -65516, -65457, -65358, -65220, -65043, -64826, -64571, -64276, -63943, -63571, -63162, -62714, -62228, -61705, 61144, -60547, -59913, -59243, -58538, -57797, -57022, -56212, -55368, -54491, -53581, -52639, -51665, -50660, -49624, -48558, -47464, -46340, -45189, -44011, -42806, -41575, -40319, -39039, -37736, -36409, -35061, -33692, -32302, -30893, -29465, -28020, -26557, -25079, -23586, -22078, -20557, -19024, -17479, -15923, -14359, -12785, -11204, -9616, -8022, -6423, -4821, -3215, -1608
;; TODO define CON.asm

angle_u dd 1	
angle 	dd 0
ynp 	dd 0
x0l 	dd 0
y0l 	dd 0
x1l 	dd 0
y1l 	dd 0				
x0 	dd 0
y0 	dd 0
x1 	dd 0
y1 	dd 0
x2 	dd 0
y2 	dd 0
dx1 	dd 0
dy1 	dd 0
err 	dd 0
sx 	dd 0
sy 	dd 0
xp 	dd 0
yp 	dd 0
x 	dd 0
y 	dd 0
z 	dd 0
sinv 	dd 0
cosv 	dd 0
ccolor 	db 0
dx_l 	dd 0
dx_s 	dd 0
cury 	dd 0
curx1 	dd 0
curx2 	dd 0
xc 	dd 0
seed 	dw 1
	
vs 	dd  -100,  -100, -100    
        dd 100,  -100, -100
        dd -100, 100, -100
 	dd 100, 100, -100
	
	dd  -100,  -100, 100    
        dd 100,  -100, 100   
        dd -100, 100, 100
 	dd 100, 100, 100

tria:
	dd 0, 2, 3
	dd 0, 3, 1
	dd 4, 5, 7
	dd 4, 7, 6
	dd 0, 4, 6
	dd 0, 6, 2
	dd 1, 3, 7
	dd 1, 7, 5
	dd 0, 1, 5
	dd 0, 5, 4
	dd 2, 6, 7
	dd 2, 7, 3

bbuf_addr dw 0
vs2:	times 16 dd 0
pal 	times 768 db 0
pal2 	times 768 db 0
	
f_steps dd 0
	
section .text
start:
	mov ax, 0x13
	int 0x10
	push ds
	pop es

	call get_pal
	call get_seed
	call get_stars

	mov ax, es
	add ax, 0x1000
	mov [bbuf_addr], ax
	mov es, ax
	
	jmp loop
	
plot:
	push eax
	push edi
	push ebx
	mov ebx, eax
	sal eax, 6
	sal ebx, 8
	add eax, ebx
	pop ebx
	add eax, ebx
	mov edi, eax
	mov al, byte [ccolor]
	mov byte [es:edi], al	
	pop edi
	pop eax
	ret

fadein:
	push dx
	push ax
	push cx
	push di
.p:
	call wait_for_retrace
	mov dx, 0x3C8
	xor al, al
	out dx, al
	xor di, di
.p2:
	mov al, [pal2+di]
	cmp al, [pal+di]
	jge .skip
	inc al
	mov [pal2+di], al
.skip:
	mov dx, 0x3C9
	out dx, al
	
	inc di
	cmp di, 768
	jl .p2
	pop di
	pop cx
	pop ax
	pop dx

	ret

get_pal:
	mov dx, 0x3C7           
	xor al, al              
	out dx, al

	mov dx, 0x3C9           
	mov di, pal     
	mov cx, 768            	
	cld                     
	rep insb                
	ret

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

wait_for_retrace:
	mov dx, 0x3DA
.wait_end:
	in al, dx
	test al, 8
	jnz .wait_end
.wait_start:
	in al, dx
	test al, 8
	jz .wait_start
	ret

line:
	push eax
	push ebx
	push ecx
	push edx
	mov dword [x0l], eax
	mov dword [x1l], ebx	
	mov dword [y0l], ecx
	mov dword [y1l], edx
	
	sub ebx, eax
	jl .neg_sx
	mov dword [sx], 1
	jmp .cx
.neg_sx:
	mov dword [sx], -1
.cx:
	mov edx, ebx
	sar edx, 31
	xor ebx, edx
	sub ebx, edx
	mov dword [dx1], ebx
	pop edx
	
	push edx
	sub edx, ecx
	jl .neg_sy
	mov dword [sy], 1
	jmp .cy
.neg_sy:
	mov dword [sy], -1
.cy:
	mov eax, edx
	sar eax, 31
	xor edx, eax
	sub edx, eax
	neg edx
	mov dword [dy1], edx

	add edx, [dx1]
	mov dword [err], edx
	
.loop:
	mov eax, [y0l]
	mov ebx, [x0l]
	call plot
	cmp eax, [y1l]
	jne .s

	cmp ebx, [x1l]
	jz .end
.s:
	mov ecx, [err]
	sal ecx, 1
	cmp ecx, [dy1]
	jge .x
	cmp ecx, [dx1]
	jle .y
	jmp .loop
	
.x:
	mov eax, [err]
	add eax, [dy1]
	mov dword [err], eax
	mov eax, [x0l]
	add eax, [sx]
	mov dword [x0l], eax
	cmp ecx, [dx1]
	jle .y
	jmp .loop
.y:
	mov eax, [err]
	add eax, [dx1]
	mov dword [err], eax
	mov eax, [y0l]
	add eax, [sy]
	mov dword [y0l], eax
	jmp .loop
.end:
	pop edx
	pop ecx
	pop ebx
	pop eax	
	ret

clear_scr:
	push eax
	push di
	push cx
	push dx
	xor di, di
	xor eax, eax
	mov cx, 16000
	rep stosd
	pop dx
	pop cx
	pop di
	pop eax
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
	mov cx, 150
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
text_mode:	
	mov ax, 3
	int 0x10
	ret
