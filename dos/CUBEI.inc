%ifndef CUBEI         
%define CUBEI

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
stars 	times 150 dw 0
sintab 	times 256 dd 0

pal2 	times 768 db 0
scale dd 2.0
tab dd 256.0
fixp dd 65536.0
tmpf dd 0.0

f_steps dd 0
%endif