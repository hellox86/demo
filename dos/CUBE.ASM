org 0x100
section .bss
bbuf 	resb 64000
	
section .data
sintab 	dd 0, 1608, 3215, 4821, 6423, 8022, 9616, 11204, 12785, 14359, 15923, 17479, 19024, 20557, 22078, 23586, 25079, 26557, 28020, 29465, 30893, 32302, 33692, 35061, 36409, 37736, 39039, 40319, 41575, 42806, 44011, 45189, 46340, 47464, 48558, 49624, 50660, 51665, 52639, 53581, 54491, 55368, 56212, 57022, 57797, 58538, 59243, 59913, 60547, 61144, 61705, 62228, 62714, 63162, 63571, 63943, 64276, 64571, 64826, 65043, 65220, 65358, 65457, 65516, 65536 
	dd 65516, 65457, 65358, 65220, 65043, 64826, 64571, 64276, 63943, 63571, 63162, 62714, 62228, 61705, 61144, 60547, 59913, 59243, 58538, 57797, 57022, 56212, 55368, 54491, 53581, 52639, 51665, 50660, 49624, 48558, 47464, 46340, 45189, 44011, 42806, 41575, 40319, 39039, 37736, 36409, 35061, 33692, 32302, 30893, 29465, 28020, 26557, 25079, 23586, 22078, 20557, 19024, 17479, 15923, 14359, 12785, 11204, 9616, 8022, 6423, 4821, 3215, 1608, 0
	dd -1608, -3215, -4821, -6423, -8022, -9616, -11204, -12785, -14359, -15923, -17479, -19024, -20557, -22078, -23586, -25079, -26557, -28020, -29465, -30893, -32302, -33692, -35061, -36409, -37736, -39039, -40319, -41575, -42806, -44011, -45189, -46340, -47464, -48558, -49624, -50660, -51665, -52639, -53581, -54491, -55368, -56212, -57022, -57797, -58538, -59243, -59913, -60547, -61144, -61705, -62228, -62714, -63162, -63571, -63943, -64276, -64571, -64826, -65043, -65220, -65358, -65457, -65516, -65536 
	dd -65516, -65457, -65358, -65220, -65043, -64826, -64571, -64276, -63943, -63571, -63162, -62714, -62228, -61705, -61144, -60547, -59913, -59243, -58538, -57797, -57022, -56212, -55368, -54491, -53581, -52639, -51665, -50660, -49624, -48558, -47464, -46340, -45189, -44011, -42806, -41575, -40319, -39039, -37736, -36409, -35061, -33692, -32302, -30893, -29465, -28020, -26557, -25079, -23586, -22078, -20557, -19024, -17479, -15923, -14359, -12785, -11204, -9616, -8022, -6423, -4821, -3215, -1608

stars:
    dd -102, -93, 1648,  -19, -37,  587,  -88,  89,  339,  120, -77, 1339,   57, -91,  191, -112, -44,  606
    dd   99,  55,  184,  128, -49, 1596,  120,   8,  581,   70,  51,  699, -156,  95, 1780,  -78,  79,  995
    dd   15, -28,  448,  -49,  96,  819, -107, -76,  908, -110,  -8, 1865,   17,  55,  671, -137,  87, 1070
    dd  115, -68, 2018,   34, -79, 1260,   -9,  61, 1396,   26,  48,  523, -124, -88, 1484,  -43,  98,  722
    dd -119, -40, 1904, -108,  -2,  699,   73,  63, 1838,   27, -58,  888,   22, -46, 1502,  -23,  80, 1529
    dd -123,  56, 1430,  -72,  37, 1623,  -34, -58, 1076,   35, -30, 2025,  126, -43, 1532,    7,  97, 1719
    dd -131, -41, 1813, -143, -19,  951,  -22, -83,  562,  131,  84,  774,  -51,  68, 1152,   43,  65, 1069
    dd  -86, -32,  415,  -33,  91, 1279,  116, -32, 1659,  140,  10, 1968,  139,   3,  871,  -47, -64, 1173
    dd   93, -76, 1677, -135, -71,  443,  -78,  75,  994,  146, -83,  918,   36,  53, 1088,  111, -35, 1263
    dd -154,  75, 1606, -101,  75, 1942,  115,  93,  676,   15, -71,  731,   63, -59, 1059, -158,  85, 1923
    dd  -25,  29, 1690,  -68,  30, 1999, -105,  61,  741,  100,  56,  537,  -81,  -4, 1691,  -77,  39, 1724
    dd  112, -99, 1356,    6,  26,  169, -102,  -7, 1929,   -2, -38,  248,  -36,  46,  291, -116,  88, 1125
    dd -124,  95, 1220,  -95, -67, 1481,   84,  41,  468,  -24,  36, 1916,  151,   9,  563,  117,  94, 1624
    dd  -57,  83,  768,   45,  72, 1460,   32,  13, 1972,  105,  16,  377,  -33, -42,  261,   14, -94, 1334
    dd  124, -41, 1335,  -47, -98,  275, -129, -41,  268, -143, -15,  275,  104, -39,  700,   89, -45, 1234
    dd  -92,  86, 1937,  133,  48, 1098,  -35,  22, 1783,   49, -51,  323, -110,  69, 1012,   22,   9,  971
    dd   80,  87,  240, -109, -84,  954,   14, -72,  639,  -61, -51, 1228,   70, -64,  994,  -66, -28, 1077
    dd  -32, -80, 1037,  122, -74,  233,  117, -96,  321,  -38, -57,  962,   89,  24,  567,   46, -84,  467
    dd   35, -99,  929,  -24,  17,  714,   57,  79, 1626,  125,  70, 1601,   90, -60,  518,   -8, -44,  249
    dd  137,  89, 1240, -128,  92,  772, -130, -87, 1326,   85,  29, 2012,  112, -59,  246,  101, -79, 1873
    dd  -64, -82, 1348, -125,  73, 1895,  -39,   4,  375,  132, -36, 1315,  145, -89, 1398, -118,   8, 1476
    dd  139,  45, 1200,    2, -33,  548,    1, -38,  673,   43, -66, 1505,   -6,  18,  777, -122, -97, 1068
    dd  159,  45,  334, -122,  38,  566,  100, -32,  401,   19, -82, 1930,  -34,  -5,  713,  -79,  13, 1837
    dd  119,  81,  749,  154,  68, 1213, -155,  71, 1803,  124, -23, 1488, -106, -65,  671, -100, -72, 1650
    dd  124, -60,  687,  -15,  55,  561,   16, -47, 1537,  -24,  30, 1130,  -31, -86,  319,   57, -29,  220
    dd -158, -14, 1709,  -93,  64,  666,  -77,  90, 1034,  123,  81, 1005,  128, -97,  359, -121,  77, 1981
    dd  -83,  40,  203,   30,  50, 1261,  -84,  11,  391, -138, -21,  876, -139,  -8,  560,  -32,  71,  340
    dd   22,  44, 1940,   49,  59, 1664,  -80, -39, 1900,  -76, -54, 1935,   52, -93,  497,   11,   6, 1772
    dd  -32, -31,  456, -104,  -2, 1916, -140,  21,  585,  -57,  18,  846,   -3, -41,  586, -147,  69,  525
    dd   45, -15,  700, -124,  98,  701,   20,  65, 1173,   45,  74, 1857,  115, -15,  186, -100, -33,  495
    dd  138, -32,  208, -104,  53, 1019,   17,  87, 1740,    1,  12, 1371,  102, -70,  918,  136, -51,  651
    dd -137,  82, 1023, -159,  34, 2025,  116,  76, 1603,  -59,  -6, 1013, -124,  71, 2015,   10,  60,  772
    dd  -96,  85, 1973,   -6,  30,  763,   50, -16,  954,   -8,  42,  390,  -61,   8, 1491,   35,  74, 1662
    dd  -70,  58, 1295,   -5,   4, 1252, -159, -22,  717,  -52,  11, 1739,  137,  56, 1470,    5,  20, 1034
    dd   67,  73,  567,  102,  22, 1755,  -73,  69,  303,  -14,  32, 1489,  158, -14,  321,  -39,  73,  765
    dd  -44, -49,  431, -147, -88,  631,   84,  57, 1870, -122,  17,  978,  135, -50, 1601,   37,  27,  948
    dd  -35, -62, 1473, -157,  93, 1892, -105,   9,  578,  -69,  79, 1190,   78, -87, 1271,  -32, -68, 1064
    dd  -91,  19, 1497,  112,  44, 1349,    3,  94, 1955,   67,  57, 1799,   99,  10, 1831,  121,  15, 1967
    dd  -78,  91, 1894,   84,  16,  660,  -33,  64,  697,  107,  25, 1413,  -37, -29, 1030, -120,  83,  715
    dd  -39, -30,  817,    4,  39,  295,  -89, -61,  603,   37,  78,  442,  -50, -83,  979,   49, -15, 1241
    dd   79,   7,  257,  -54,   8,  927,  140,  79,  170,  135,  -2, 1106, -156,  -9,  741,   40,   8, 1232
    dd  120,  55, 1968,  -47,  25,  579,  -20,  12, 1124, -145,   0,  818,   48,  86,  468,   80, -67, 1404
    dd  114, -93, 1987,   42,  52, 1285, -146, -78, 1446,   60, -65, 1905,   77, -53,  232,  -26,  -2,  800
    dd  -51,  17,  799,   13,  95, 1931,   35, -28, 1670,   56, -35, 1839, -118,  21,  169,  117, -86,  846
    dd  -45,  67,  270, -139,  94,  193,  -33, -48, 1848, -149,  60,  442,  -37, -67, 1099, -101,  45,  576
    dd   79,  80,  654,   29, -57, 1370,  151,  92, 1601, -101, -58,  767, -104,  49,  182,    0,  48, 1517
    dd   33,   2, 1594,  -58, -80, 1342,  -35, -73, 1557,   -5,  76, 1359,  -98,  45, 1732, -138, -11, 1221
    dd   60,  70,  888, -124,  30, 1456,   15, -96, 1869,   56,  26,  346,   62,  -7, 1431,   76,  82,  443
    dd   63, -54, 1632,  108,  67,  683,  156,  38, 1716,   88,  20, 1022,  144, -31,  790,  -34, -77,  701
    dd   71, -37, 1666,   78,  46, 1379,   35, -13,  188,   94, -16,  502,   90, -45,  856,  -27, -12,  702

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

pal times 768 db 0
pal2 times 768 db 0 
f_steps db 0
	
section .text
start:
	mov ax, 0x13
	int 0x10
	push ds
	pop es
	call get_pal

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
	xor di, di	
	push dx
.p:
	call wait_for_retrace
	mov dx, 0x3C8
	xor al, al
	out dx, al
	xor di, di
.p2:
	mov al, [pal2+di]
	cmp al, [pal+di]
	jae .skip
	inc al
	mov [pal2+di], al
.skip:
	mov dx, 0x3C9
	out dx, al
	inc di
	cmp di, 768
	jl .p2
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
	push eax
	push esi
	push edi
	push ebx
	push edx

	mov eax, [f_steps]
	cmp eax, 63
	jg .d
	inc eax
	mov [f_steps], eax
	call fadein
.d:
	call clear_scr

	mov ecx, 300
	lea esi, [stars]
.stars:
	push ecx

	mov eax, [esi]      
	mov ebx, [esi+4]    
	mov ecx, [esi+8]  
	cmp ecx, 20
	jle .res
	
.t2:
	shl eax, 8
	cdq
	idiv ecx
	add eax, 160
	cmp eax, 0
	jl .res
	cmp eax, 320
	jge .res
	mov [xp], eax

	mov eax, ebx
	shl eax, 8
	cdq
	idiv ecx
	add eax, 100
	cmp eax, 0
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

	sub ecx, 4         
	jmp .n2
.res:
	mov ecx, 2048
.n2:
	mov [esi+8], ecx
	add esi, 12
	pop ecx
	dec ecx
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
	
	;; четверть круга 256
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
	
	pop edx
	pop ebx
	pop edi
	pop esi
	pop eax
	in al, 0x60
	dec al
	jnz loop
	
text_mode:	
	mov ax, 3 
	int 0x10
 	ret
