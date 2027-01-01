%ifndef GEN
%define GEN	

ccolor 	db 0
pal 	times 768 db 0
pal2 	times 768 db 0
sintab 	times 256 dd 0
scale dd 2.0
tab dd 256.0
fixp dd 65536.0
tmpf dd 0.0
f_steps dd 0
bbuf_addr dw 0
x0l 	dd 0
y0l 	dd 0
x1l 	dd 0
y1l 	dd 0				
sx 	dd 0
sy 	dd 0
xp 	dd 0
yp 	dd 0
err 	dd 0
dx1 	dd 0
dy1 	dd 0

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
text_mode:	
	mov ax, 3
	int 0x10
	ret

%endif
