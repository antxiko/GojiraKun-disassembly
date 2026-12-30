; ==========================================================================
; GOJIRA-KUN - MSX (Toho) - cartucho de 32 KB
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS cabecera: "AB" y la direccion de INIT (0x44A0). Las otras tres
;   direcciones de la cabecera no estan: ahi empieza ya el texto que sigue
;   0x4000..0x4004  (4 bytes)
DATA_cabecera:
	defb 041h,042h,0a0h,044h	; 4000

; ----------------------------------------------------------------------
; DATOS dni_direccion: Datos personales: no se publican. El listado los saca
;   de la ROM de cada cual con incbin (work/dni_direccion.bin, que hace el
;   Makefile). Ninguna instruccion los lee
;   0x4004..0x4068  (100 bytes)
DATA_dni_direccion:
	incbin "work/dni_direccion.bin"	; 4004

; ----------------------------------------------------------------------
; DATOS comentario_de_wao: "PROGRAMMER WAO'S COMMENT": en japones con letras
;   latinas, cuenta que el juego se llamaba GODZILLAND. Ninguna instruccion lo
;   lee
;   0x4068..0x4320  (696 bytes)
DATA_comentario_de_wao:
	defb 020h,020h,020h,020h,050h,052h,04fh,047h,052h,041h,04dh,04dh,045h,052h,020h,057h,041h,04fh,027h,053h,020h,043h,04fh,04dh,04dh,045h,04eh,054h,020h,02dh,02dh,02dh	; 4068      PROGRAMMER WAO'S COMMENT ---
	defb 02dh,02dh,02dh,02dh,02dh,020h,04bh,04fh,04eh,04fh,020h,027h,047h,04fh,05ah,049h,052h,041h,02dh,04bh,055h,04eh,027h,020h,057h,041h,020h,048h,041h,04ah,049h,04dh	; 4088  ----- KONO 'GOZIRA-KUN' WA HAJIM
	defb 045h,020h,057h,041h,020h,027h,047h,04fh,044h,05ah,049h,04ch,04ch,041h,04eh,044h,027h,020h,054h,04fh,020h,049h,055h,020h,04eh,041h,04dh,041h,045h,020h,044h,045h	; 40a8  E WA 'GODZILLAND' TO IU NAMAE DE
	defb 053h,048h,049h,054h,041h,02eh,054h,04fh,04bh,04fh,052h,04fh,047h,041h,020h,054h,04fh,048h,04fh,020h,047h,041h,020h,04bh,059h,055h,04eh,049h,020h,047h,04fh,05ah	; 40c8  SHITA.TOKOROGA TOHO GA KYUNI GOZ
	defb 049h,052h,041h,02dh,04bh,055h,04eh,020h,04eh,049h,020h,053h,048h,049h,059h,04fh,055h,020h,054h,04fh,020h,049h,054h,054h,045h,020h,04bh,049h,04dh,041h,053h,048h	; 40e8  IRA-KUN NI SHIYOU TO ITTE KIMASH
	defb 049h,054h,041h,020h,053h,04fh,04eh,04fh,054h,04fh,04bh,049h,020h,057h,041h,04fh,020h,047h,041h,020h,053h,04fh,054h,054h,04fh,055h,020h,053h,048h,049h,054h,041h	; 4108  ITA SONOTOKI WAO GA SOTTOU SHITA
	defb 054h,04fh,04bh,041h,020h,053h,048h,049h,04eh,041h,049h,054h,04fh,04bh,041h,02eh,053h,04fh,053h,048h,049h,054h,045h,020h,047h,04fh,044h,05ah,049h,04ch,04ch,041h	; 4128  TOKA SHINAITOKA.SOSHITE GODZILLA
	defb 04eh,044h,020h,04eh,04fh,020h,054h,049h,054h,04ch,045h,020h,04eh,04fh,020h,04ch,04fh,047h,04fh,020h,04fh,020h,04bh,041h,049h,054h,045h,049h,054h,041h,020h,044h	; 4148  ND NO TITLE NO LOGO O KAITEITA D
	defb 045h,05ah,041h,049h,04eh,041h,041h,020h,04eh,04fh,020h,04ah,041h,04eh,055h,053h,020h,047h,041h,020h,04eh,041h,04bh,049h,044h,041h,053h,048h,049h,054h,045h,020h	; 4168  EZAINAA NO JANUS GA NAKIDASHITE 
	defb 04dh,049h,04eh,04eh,041h,020h,04eh,041h,044h,041h,04dh,045h,052h,055h,020h,04eh,04fh,04eh,049h,020h,054h,041h,049h,048h,045h,04eh,020h,04bh,055h,052h,04fh,055h	; 4188  MINNA NADAMERU NONI TAIHEN KUROU
	defb 020h,053h,048h,049h,04dh,041h,053h,048h,049h,054h,041h,02eh,054h,04fh,04bh,04fh,052h,04fh,047h,041h,020h,053h,04fh,052h,045h,057h,04fh,020h,04dh,049h,054h,041h	; 41a8   SHIMASHITA.TOKOROGA SOREWO MITA
	defb 020h,04dh,04fh,04fh,020h,057h,041h,020h,04dh,04fh,052h,041h,049h,04eh,041h,04bh,049h,020h,04fh,020h,053h,048h,049h,054h,045h,020h,049h,04dh,041h,053h,048h,049h	; 41c8   MOO WA MORAINAKI O SHITE IMASHI
	defb 054h,041h,02eh,020h,020h,047h,04fh,05ah,049h,052h,041h,02dh,04bh,055h,04eh,020h,057h,041h,020h,059h,041h,04bh,055h,020h,032h,04bh,041h,047h,045h,054h,053h,055h	; 41e8  TA.  GOZIRA-KUN WA YAKU 2KAGETSU
	defb 020h,044h,045h,020h,054h,053h,055h,04bh,055h,054h,054h,041h,020h,04eh,04fh,044h,045h,020h,04fh,057h,041h,052h,049h,04eh,04fh,020h,047h,04fh,052h,04fh,057h,041h	; 4208   DE TSUKUTTA NODE OWARINO GOROWA
	defb 020h,057h,041h,04fh,020h,057h,041h,020h,046h,055h,04dh,045h,04eh,020h,046h,055h,04bh,059h,055h,020h,044h,045h,020h,047h,041h,04eh,042h,041h,052h,049h,04dh,041h	; 4228   WAO WA FUMEN FUKYU DE GANBARIMA
	defb 053h,048h,049h,054h,041h,02eh,053h,04fh,04eh,04fh,020h,059h,04fh,048h,041h,020h,04fh,020h,04bh,055h,052h,041h,054h,054h,041h,020h,04bh,041h,020h,044h,04fh,055h	; 4248  SHITA.SONO YOHA O KURATTA KA DOU
	defb 04bh,041h,020h,053h,048h,049h,052h,041h,04eh,041h,049h,047h,041h,020h,045h,049h,047h,04fh,04eh,04fh,020h,04bh,04fh,054h,04fh,044h,045h,020h,04ah,045h,04dh,049h	; 4268  KA SHIRANAIGA EIGONO KOTODE JEMI
	defb 04eh,049h,020h,047h,041h,020h,04bh,055h,052h,055h,049h,020h,047h,04fh,04dh,049h,042h,041h,04bh,04fh,020h,04fh,020h,04bh,045h,054h,04fh,042h,041h,053h,048h,049h	; 4288  NI GA KURUI GOMIBAKO O KETOBASHI
	defb 04dh,041h,053h,048h,049h,054h,041h,02eh,054h,04fh,04bh,04fh,052h,04fh,047h,041h,020h,054h,053h,055h,04bh,055h,045h,020h,04dh,04fh,020h,04bh,045h,054h,04fh,042h	; 42a8  MASHITA.TOKOROGA TSUKUE MO KETOB
	defb 041h,053h,048h,049h,020h,054h,041h,04eh,04fh,044h,045h,020h,053h,048h,049h,042h,041h,052h,041h,04bh,055h,020h,054h,04fh,055h,042h,055h,04eh,020h,041h,053h,048h	; 42c8  ASHI TANODE SHIBARAKU TOUBUN ASH
	defb 049h,047h,041h,020h,049h,054h,041h,049h,020h,054h,04fh,020h,057h,041h,04dh,045h,049h,054h,045h,049h,054h,041h,04dh,045h,044h,045h,054h,041h,053h,048h,049h,020h	; 42e8  IGA ITAI TO WAMEITEITAMEDETASHI 
	defb 04dh,045h,044h,045h,054h,041h,053h,048h,049h,020h,021h,03fh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 4308  MEDETASHI !?            

; ----------------------------------------------------------------------
; DATOS dibujo_wao: Las letras W, A y O, una debajo de otra, dibujadas con
;   asteriscos: 24 filas de 16. Ninguna instruccion las lee
;   0x4320..0x44a0  (384 bytes)
DATA_dibujo_wao:
	defb 02ah,02ah,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,02ah,02ah	; 4320  **            **
	defb 02ah,02ah,020h,020h,020h,020h,02ah,02ah,02ah,02ah,020h,020h,020h,020h,02ah,02ah	; 4330  **    ****    **
	defb 02ah,02ah,020h,020h,020h,020h,02ah,02ah,02ah,02ah,020h,020h,020h,020h,02ah,02ah	; 4340  **    ****    **
	defb 02ah,02ah,020h,020h,020h,020h,02ah,02ah,02ah,02ah,020h,020h,020h,020h,02ah,02ah	; 4350  **    ****    **
	defb 02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,020h,02ah,02ah	; 4360  ************* **
	defb 02ah,02ah,02ah,02ah,02ah,02ah,02ah,020h,020h,02ah,02ah,02ah,02ah,02ah,02ah,02ah	; 4370  *******  *******
	defb 02ah,02ah,02ah,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,02ah,02ah,02ah	; 4380  ***          ***
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 4390                  
	defb 020h,020h,020h,020h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,020h,020h,020h	; 43a0      *********   
	defb 020h,020h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,020h	; 43b0    ************* 
	defb 02ah,02ah,02ah,020h,02ah,020h,020h,020h,020h,020h,020h,02ah,020h,02ah,02ah,02ah	; 43c0  *** *      * ***
	defb 02ah,02ah,02ah,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,02ah,02ah,02ah	; 43d0  ***          ***
	defb 02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	; 43e0  ****************
	defb 02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	; 43f0  ****************
	defb 02ah,02ah,02ah,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,02ah,02ah,02ah	; 4400  ***          ***
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 4410                  
	defb 020h,020h,020h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,020h,020h,020h	; 4420     **********   
	defb 020h,020h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,020h,020h	; 4430    ************  
	defb 02ah,02ah,02ah,02ah,020h,020h,020h,020h,020h,020h,020h,020h,02ah,02ah,02ah,02ah	; 4440  ****        ****
	defb 02ah,02ah,02ah,02ah,020h,020h,020h,020h,020h,020h,020h,020h,02ah,02ah,02ah,02ah	; 4450  ****        ****
	defb 02ah,02ah,02ah,02ah,020h,020h,020h,020h,020h,020h,020h,020h,02ah,02ah,02ah,02ah	; 4460  ****        ****
	defb 020h,020h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,020h,020h	; 4470    ************  
	defb 020h,020h,020h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,020h,020h,020h	; 4480     **********   
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 4490                  

; ======================================================================
; CODIGO 0x44a0..0x4724  (644 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ARRANQUE Y BUCLE PRINCIPAL =====
; ----------------------------------------------------------------------
init:		; INIT: la BIOS salta aqui al encender
	di			;44a0   ; sin interrupciones hasta que este puesto el gancho
	ld sp,0efffh		;44a1   ; la pila, por encima de todas las variables
	call abre_pagina2		;44a4   ; los 32 KB a la vista: tambien la pagina 2
	call apaga_pantalla		;44a7   ; a oscuras mientras se pinta
	ld a,0c3h		;44aa   ; el codigo de "jp"
	ld (0fd9ah),a		;44ac   ; H.KEYI: lo primero que hace la BIOS en cada interrupcion
	ld hl,cada_cuadro		;44af   ; la rutina de cada cuadro
	ld (0fd9bh),hl		;44b2
	di			;44b5
	ld hl,0e000h		;44b6   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	ld de,0e001h		;44b9   ; 4 KB de variables a cero, de E000 a EFFF
	ld bc,00fffh		;44bc
	ld (hl),000h		;44bf
	ldir		;44c1
	ld sp,hl			;44c3   ; HL ha quedado en EFFF: otra vez la pila arriba
	call prepara_vdp		;44c4   ; VDP, dibujos y colores
	xor a			;44c7
	ld hl,02500h		;44c8   ; los huecos de la VRAM donde van las escenas del editor: letras A0 a F9 de cada tercio, que la partida no pinta nunca
	ld bc,002d0h		;44cb   ; 720 bytes: nueve escenas de 80
	call rellena_vram		;44ce
	ld hl,02d00h		;44d1   ; segundo hueco, en los colores del tercio de en medio
	ld bc,002d0h		;44d4
	call rellena_vram		;44d7
	ld hl,03500h		;44da   ; tercero, en los colores del ultimo tercio
	ld bc,002d0h		;44dd
	call rellena_vram		;44e0
	ld hl,00500h		;44e3   ; y los tres de los dibujos
	ld bc,002d0h		;44e6
	call rellena_vram		;44e9
	ld hl,00d00h		;44ec
	ld bc,002d0h		;44ef
	call rellena_vram		;44f2
	ld hl,01500h		;44f5
	ld bc,002d0h		;44f8
	call rellena_vram		;44fb
a_la_portada:
	call calla_todo		;44fe   ; calla
	call musica		;4501   ; un paso de sonido, para que el silencio llegue al chip
	call quita_moviles		;4504   ; ningun movil
	call portada		;4507   ; portada y menu; vuelve al elegir partida
otra_escena:
	call prepara_escena		;450a   ; pantalla y moviles de la escena que diga E30A
vuelta:		; Una vuelta del juego: tres interrupciones, 20 veces por segundo
	ld hl,(0e366h)		;450d   ; lo que falta para que salga el grande
	dec hl			;4510
	ld a,l			;4511
	or h			;4512   ; el contador es de 16 bits
	ld (0e366h),hl		;4513   ; lo que falta para que salga el grande
	jr nz,espera_tres		;4516   ; todavia no
	ld a,012h		;4518   ; el grande va en dos fichas, la 9 y la 10
	ld (0e126h),a		;451a   ; el tipo de la ficha del grande
	inc a			;451d   ; 13: su otra mitad
	ld (0e146h),a		;451e   ; el tipo de su otra mitad
espera_tres:
	call con_interrupcion		;4521   ; que pueda entrar la interrupcion
	ld hl,0e31ah		;4524   ; las interrupciones pasadas
	ld a,(hl)			;4527
	cp 003h		;4528   ; tres interrupciones por vuelta
	jr c,espera_tres		;452a
	ld (hl),000h		;452c   ; y a contar otra vez
	ld hl,00020h		;452e   ; las fichas de los moviles miden 32 bytes
	ld (0e34bh),hl		;4531   ; lo que mide cada ficha
	call mueve_moviles		;4534   ; cada uno hace lo suyo
	call choques		;4537   ; choques de Gojira y de su golpe con los enemigos
	ld hl,0000dh		;453a   ; las de las rocas, 13
	ld (0e34bh),hl		;453d   ; lo que mide cada ficha
	call mueve_rocas		;4540   ; las diez rocas
	call choques_rocas		;4543   ; choques de las rocas con todos los demas
	ld hl,0e301h		;4546   ; lo que ha pasado en esta vuelta
	bit 1,(hl)		;4549   ; se han acabado las vidas
	jp nz,game_over		;454b
	bit 5,(hl)		;454e   ; ha salido MINIRA: el final
	jp nz,final		;4550
	bit 0,(hl)		;4553   ; no quedan rocas, o ha salido la llave
	call nz,ensena_puertas		;4555   ; aparecen las puertas
	ld hl,0e301h		;4558   ; lo que ha pasado: 0 puertas, 1 game over, 2 en una puerta, 3 otra escena, 5 final, 6 MINIRA
	bit 2,(hl)		;455b   ; esta encima de una puerta
	call nz,cruza_puerta		;455d
	ld hl,0e301h		;4560   ; lo que ha pasado: 0 puertas, 1 game over, 2 en una puerta, 3 otra escena, 5 final, 6 MINIRA
	bit 3,(hl)		;4563   ; ya se ha ido por ella
	jr z,mira_teclas_de_salida		;4565
	ld (hl),000h		;4567   ; sucesos a cero
	jr otra_escena		;4569
mira_teclas_de_salida:
	ld hl,0e005h		;456b   ; el estado de Gojira
	bit 7,(hl)		;456e   ; sin Gojira en pantalla no se mira nada
	jp z,vuelta		;4570
	call mira_esc		;4573   ; ESC
	ld a,007h		;4576   ; fila 7 del teclado
	call 00141h		;4578   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 6,a		;457b   ; SELECT
	jp nz,vuelta		;457d
	bit 4,a		;4580   ; y STOP a la vez: abandona la partida
	jp nz,vuelta		;4582
	call calla_todo		;4585   ; silencio
	ld a,(0e32eh)		;4588   ; 1 si se esta probando una escena del editor
	or a			;458b
	jp z,a_la_portada		;458c   ; en una partida, a la portada
	ret			;458f   ; en una prueba, al editor
mira_esc:		; ESC quita una vida: sirve para salir de una escena en la que ya no se puede ganar
	ld a,007h		;4590
	call 00141h		;4592   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 2,a		;4595   ; ESC es el bit 2
	ret nz			;4597
espera_soltar_esc:
	ld a,007h		;4598
	call 00141h		;459a   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 2,a		;459d
	jr z,espera_soltar_esc		;459f   ; hasta que se suelte
	ld a,(0e006h)		;45a1   ; el tipo de Gojira
	dec a			;45a4   ; solo si Gojira esta entero (tipo 1)
	ret nz			;45a5
	ld ix,0e001h		;45a6   ; la ficha de Gojira
	call pierde_vida		;45aa   ; pierde la vida
	ld (ix+003h),008h		;45ad   ; de rojo, el 8
	ret			;45b1
abre_pagina2:		; Pone en 8000-BFFF la misma ranura que en 4000-7FFF
	di			;45b2
	call 00138h		;45b3   ; BIOS RSLREG - Reads the primary slot register
	rrca			;45b6   ; la ranura de la pagina 1 son los bits 2 y 3
	rrca			;45b7
	and 003h		;45b8
	ld c,a			;45ba
	ld b,000h		;45bb
	ld hl,0fcc1h		;45bd   ; EXPTBL: que ranuras estan ampliadas
	add hl,bc			;45c0
	or (hl)			;45c1
	jp p,abre_ya		;45c2   ; no lo esta: basta con el numero
	ld c,a			;45c5
	inc hl			;45c6   ; SLTTBL esta cuatro bytes mas alla
	inc hl			;45c7
	inc hl			;45c8
	inc hl			;45c9
	ld a,(hl)			;45ca
	and 00ch		;45cb   ; la subranura de la pagina 1
	or c			;45cd   ; y el bit 7, que ya venia puesto
abre_ya:
	ld hl,08000h		;45ce
	call 00024h		;45d1   ; BIOS ENASLT - Switches to specified slot and page definitively
	ret			;45d4

; ----------------------------------------------------------------------
; ===== CADA CUADRO =====
; ----------------------------------------------------------------------
cada_cuadro:		; Pinta los sprites, mira la pausa y hace sonar la musica; no vuelve a la BIOS: saca los registros de la pila y acaba el solo
	pop af			;45d5   ; fuera la direccion de vuelta a la BIOS
	call 0013eh		;45d6   ; BIOS RDVDP - Reads VDP status register | lee el estado del VDP: asi se apaga el aviso de interrupcion
	call sin_interrupcion		;45d9   ; y que no entre otra
	ld a,(0e000h)		;45dc   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	bit 2,a		;45df   ; se esta cargando la VRAM: no tocar nada
	jp nz,fin_del_cuadro		;45e1
	ld hl,0e31ah		;45e4   ; una interrupcion mas para el bucle principal
	inc (hl)			;45e7
	ld hl,03b00h		;45e8
	call 00053h		;45eb   ; BIOS SETWRT - Enables VDP to write | a partir de aqui, atributos de sprites
	ld a,(0e31bh)		;45ee   ; el orden de los sprites, un cuadro si y otro no
	inc a			;45f1
	ld (0e31bh),a		;45f2   ; el orden de los sprites, un cuadro si y otro no
	bit 0,a		;45f5   ; un cuadro en un orden y el siguiente al reves: con mas de cuatro sprites en linea parpadean en vez de faltar siempre el mismo
	jp z,pinta_del_reves		;45f7
	ld ix,0e001h		;45fa   ; la ficha de Gojira
	ld b,00ch		;45fe   ; primero los doce moviles
	ld de,00020h		;4600
	call pinta_fichas		;4603
	ld ix,0e180h		;4606   ; y despues las diez rocas
	ld b,00ah		;460a
	ld de,0000dh		;460c
	call pinta_fichas		;460f
	jp cierra_lista		;4612
pinta_del_reves:
	ld ix,0e1f5h		;4615   ; la ultima roca
	ld b,00ah		;4619
	ld de,0fff3h		;461b   ; -13: hacia atras
	call pinta_fichas		;461e
	ld ix,0e161h		;4621   ; el ultimo movil
	ld de,0ffe0h		;4625   ; -32
	ld b,00ch		;4628
	call pinta_fichas		;462a
	jp cierra_lista		;462d
pinta_fichas:		; B fichas desde IX, separadas DE bytes: cuatro bytes al VDP por cada una que este en pantalla
	push bc			;4630
	ld a,(ix+004h)		;4631   ; el estado
	bit 7,a		;4634   ; bit 7: esta en pantalla
	jp z,siguiente_ficha		;4636
	ld a,(ix+005h)		;4639   ; el tipo
	or a			;463c   ; tipo 0: ficha libre
	jp z,siguiente_ficha		;463d
	ld bc,(00007h)		;4640   ; el puerto del VDP, donde diga la BIOS
	ld a,(ix+000h)		;4644   ; su Y
	dec a			;4647   ; el VDP pinta los sprites una linea mas abajo
	cp 0d0h		;4648   ; una Y de D0 cortaria la lista: esa se salta
	jp z,siguiente_ficha		;464a
	out (c),a		;464d
	ld a,(ix+001h)		;464f   ; su X
	out (c),a		;4652
	ld a,(ix+002h)		;4654   ; el dibujo
	out (c),a		;4657
	ld a,(ix+003h)		;4659   ; el color
	out (c),a		;465c
siguiente_ficha:
	add ix,de		;465e
	pop bc			;4660
	dec b			;4661
	jp nz,pinta_fichas		;4662
	ret			;4665
cierra_lista:
	ld a,0d0h		;4666   ; D0: ya no hay mas sprites
	ld bc,(00007h)		;4668
	out (c),a		;466c
	call pausa		;466e
	ld hl,(0e31ch)		;4671   ; un contador que nadie mira
	dec hl			;4674
	ld (0e31ch),hl		;4675   ; un contador que nadie usa
	ld a,(0e000h)		;4678   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	bit 0,a		;467b   ; en el editor no hay sonido
	jr nz,fin_del_cuadro		;467d
	call musica		;467f   ; un paso de musica
fin_del_cuadro:
	pop ix		;4682   ; los registros, en el orden en que los guardo la BIOS
	pop iy		;4684
	pop af			;4686
	pop bc			;4687
	pop de			;4688
	pop hl			;4689
	ex af,af'			;468a
	exx			;468b
	pop af			;468c
	pop bc			;468d
	pop de			;468e
	pop hl			;468f
	call con_interrupcion		;4690   ; vuelve a dejar pasar las interrupciones
	ei			;4693
	ret			;4694
mira_stop:		; A = bit 4, STOP suelto; bit 0, se acaba de apretar
	ld a,007h		;4695
	call 00141h		;4697   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	ld c,a			;469a   ; la fila entera, para quien llama
	ld a,(0e31eh)		;469b   ; como estaba STOP
	and 0f0h		;469e   ; lo de la vez anterior
	bit 4,a		;46a0   ; ya estaba apretado
	jr z,mira_stop_apunta		;46a2
	bit 4,c		;46a4   ; sigue suelto
	jr nz,mira_stop_apunta		;46a6
	set 0,a		;46a8   ; acaba de apretarse
mira_stop_apunta:
	and 00fh		;46aa
	bit 4,c		;46ac   ; apretado
	jr z,mira_stop_guarda		;46ae
	set 4,a		;46b0   ; suelto
mira_stop_guarda:
	ld (0e31eh),a		;46b2   ; como estaba STOP
	or a			;46b5
	ret			;46b6
pausa:		; STOP: calla, esconde los sprites y hace parpadear PAUSE hasta otro STOP
	ld ix,0e300h		;46b7   ; el mando
	call mira_stop		;46bb
	bit 0,a		;46be   ; no se acaba de apretar
	ret z			;46c0
	bit 6,c		;46c1   ; con SELECT es la orden de abandonar
	ret z			;46c3
	ld a,(0e000h)		;46c4   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	bit 1,a		;46c7   ; en la portada no hay pausa
	ret nz			;46c9
	ld a,0e1h		;46ca   ; E1: el sonido se congela donde esta
	call suena		;46cc
	call musica		;46cf
	ld hl,03b00h		;46d2   ; la Y del primer sprite
	ld a,0d0h		;46d5   ; D0: ninguno se ve
	call 0004dh		;46d7   ; BIOS WRTVRM - Writes data in VRAM
	ld de,0e321h		;46da   ; guarda lo que hay debajo del rotulo
	ld hl,0398dh		;46dd   ; fila 12, columna 13
	ld bc,00007h		;46e0
	call 00059h		;46e3   ; BIOS LDIRMV - Block transfers to memory from VRAM
	di			;46e6
pausa_espera:		; Sin interrupciones: aqui se queda parado
	call mira_stop		;46e7
	bit 0,a		;46ea
	jr nz,pausa_fin		;46ec   ; otro STOP: sigue
	ld hl,0e320h		;46ee   ; el parpadeo de PAUSE
	dec (hl)			;46f1
	call z,pausa_rotulo		;46f2   ; cada 256 pasos, el rotulo
	ld hl,0e320h		;46f5   ; el parpadeo de PAUSE
	dec (hl)			;46f8
	ld b,000h		;46f9
pausa_retarda:
	dec b			;46fb
	jp nz,pausa_retarda		;46fc
	dec (hl)			;46ff
	call z,pausa_hueco		;4700   ; y a medias, el hueco
	jr pausa_espera		;4703
pausa_fin:
	jr pausa_sigue		;4705
pausa_rotulo:
	ld hl,04724h		;4707   ; " PAUSE "
	jr pausa_pinta		;470a
pausa_hueco:
	ld hl,0472bh		;470c   ; siete espacios
pausa_pinta:
	ld de,0398dh		;470f
	ld bc,00007h		;4712
	call 0005ch		;4715   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ret			;4718
pausa_sigue:
	ld a,0e2h		;4719   ; E2: la musica sigue por donde iba
	call suena		;471b
	ld hl,0e321h		;471e   ; lo que habia debajo
	jp pausa_pinta		;4721

; ----------------------------------------------------------------------
; DATOS texto_pausa: " PAUSE " y siete espacios
;   0x4724..0x4732  (14 bytes)
DATA_texto_pausa:
	defb 020h,050h,041h,055h,053h,045h,020h	; 4724
	defb 020h,020h,020h,020h,020h,020h,020h	; 472b

; ======================================================================
; CODIGO 0x4732..0x476c  (58 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== COLORES DE LA PORTADA =====
; ----------------------------------------------------------------------
colores_portada:		; Los colores de los dibujos de la portada, en los dos ultimos tercios
	ld hl,02380h		;4732   ; desde la letra 70
	exx			;4735
	ld de,0476ch		;4736   ; tramos: cuantos bytes, cuantas veces y donde estan
colores_tramo:
	ld a,(de)			;4739   ; cuantos bytes
	inc a			;473a   ; FF: se acabo
	ret z			;473b
	dec a			;473c
	ld c,a			;473d
	inc de			;473e   ; cuantas veces seguidas
	ld a,(de)			;473f
	ld b,a			;4740
	inc de			;4741
	ld a,(de)			;4742   ; de donde salen
	ld l,a			;4743
	inc de			;4744
	ld a,(de)			;4745
	ld h,a			;4746
	inc de			;4747
	push de			;4748
colores_vez:
	push bc			;4749
	push hl			;474a
	ld b,c			;474b   ; los bytes de una vez
colores_byte:
	ld a,(hl)			;474c
	exx			;474d   ; el sitio de la VRAM va en el otro juego de registros
	push hl			;474e
	ld de,00800h		;474f   ; al segundo tercio
	add hl,de			;4752
	call escribe_vram		;4753
	add hl,de			;4756   ; y al tercero
	call escribe_vram		;4757
	pop hl			;475a
	inc hl			;475b   ; el byte siguiente, en la VRAM y en la ROM
	exx			;475c
	inc hl			;475d
	dec b			;475e
	jp nz,colores_byte		;475f
	pop hl			;4762
	pop bc			;4763   ; otra vez los mismos
	dec b			;4764
	jp nz,colores_vez		;4765
	pop de			;4768   ; el tramo siguiente
	jp colores_tramo		;4769

; ----------------------------------------------------------------------
; DATOS tramos_portada: Cuatro bytes por tramo: bytes, veces y direccion. FF
;   acaba
;   0x476c..0x47ba  (78 bytes)
DATA_tramos_portada:
	defb 001h,080h,0bah,047h	; 476c
	defb 001h,0a8h,0bah,047h	; 4770
	defb 008h,004h,0bah,047h	; 4774
	defb 008h,003h,0c2h,047h	; 4778
	defb 008h,001h,0cah,047h	; 477c
	defb 008h,001h,0d2h,047h	; 4780
	defb 008h,001h,0dah,047h	; 4784
	defb 008h,001h,0e2h,047h	; 4788
	defb 008h,001h,0eah,047h	; 478c
	defb 008h,001h,0f2h,047h	; 4790
	defb 008h,001h,0fah,047h	; 4794
	defb 008h,003h,002h,048h	; 4798
	defb 001h,040h,00ah,048h	; 479c
	defb 001h,080h,002h,048h	; 47a0
	defb 001h,080h,002h,048h	; 47a4
	defb 001h,080h,002h,048h	; 47a8
	defb 001h,060h,002h,048h	; 47ac
	defb 001h,028h,00bh,048h	; 47b0
	defb 001h,028h,00ch,048h	; 47b4
	defb 0ffh,0ffh	; 47b8

; ----------------------------------------------------------------------
; DATOS colores_tramos: Los bytes de color de la portada: tinta y papel de
;   cada linea
;   0x47ba..0x480d  (83 bytes)
DATA_colores_tramos:
	defb 005h,005h,005h,005h,005h,005h,002h,002h	; 47ba  ........
	defb 005h,005h,005h,002h,002h,002h,002h,002h	; 47c2  ........
	defb 005h,005h,002h,002h,002h,002h,002h,002h	; 47ca  ........
	defb 005h,005h,005h,005h,005h,000h,002h,002h	; 47d2  ........
	defb 005h,002h,000h,000h,00fh,00fh,00fh,00fh	; 47da  ........
	defb 005h,002h,002h,002h,002h,002h,002h,002h	; 47e2  ........
	defb 005h,005h,005h,002h,002h,002h,002h,002h	; 47ea  ........
	defb 002h,002h,002h,002h,002h,002h,002h,005h	; 47f2  ........
	defb 005h,005h,000h,002h,002h,002h,002h,002h	; 47fa  ........
	defb 002h,002h,002h,00fh,00fh,00fh,00fh,00fh	; 4802  ........
	defb 00fh,0f0h,0a5h	; 480a

; ======================================================================
; CODIGO 0x480d..0x4b9d  (912 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PANTALLA, MANDO Y NUMEROS =====
; ----------------------------------------------------------------------
borra_variables:		; Las fichas de los moviles, las de las rocas y las voces del sonido: 512 bytes
	ld hl,0e001h		;480d   ; la ficha de Gojira
	ld de,0e002h		;4810   ; la X de Gojira
	ld bc,001ffh		;4813   ; de E001 a E200
	ld (hl),000h		;4816
	ldir		;4818
	ret			;481a
esconde_sprites:
	ld a,0d0h		;481b   ; Y = D0 en los 32
	ld hl,03b00h		;481d
	ld bc,00080h		;4820
	call rellena_vram		;4823
	xor a			;4826
	ld (0e004h),a		;4827   ; la ficha de Gojira, sin color
	ret			;482a
compara_16:		; HL contra DE. Nadie la llama
	ld a,l			;482b
	sub e			;482c   ; la parte baja
	ld a,h			;482d
	sbc a,d			;482e   ; y la alta, con lo que se llevo
	ret			;482f
al_azar:		; Un numero de 0 a A-1. Nadie la llama
	push bc			;4830
	push de			;4831
	push hl			;4832
	ld c,a			;4833
	ld b,000h		;4834
	ld a,r		;4836   ; el contador de refresco del Z80, dos veces
	ld e,a			;4838
	ld a,r		;4839
	ld d,a			;483b
	ld hl,(0e329h)		;483c   ; el ultimo numero al azar
	add hl,de			;483f   ; sumado al numero de antes
	ld (0e329h),hl		;4840   ; el ultimo numero al azar
	ld a,010h		;4843   ; dieciseis pasos de division por A
	ld de,00000h		;4845
al_azar_paso:
	add hl,hl			;4848   ; el numero, un bit a la izquierda
	rl e		;4849   ; y ese bit, al resto
	rl d		;484b
	push hl			;484d
	ld l,e			;484e   ; el resto, listo para restarle A
	ld h,d			;484f
	or a			;4850
	sbc hl,bc		;4851   ; cabe
	jr nc,al_azar_cabe		;4853
	pop hl			;4855   ; no cabe: el resto se queda como estaba
	jr al_azar_otro		;4856
al_azar_cabe:
	ex de,hl			;4858   ; cabe: el resto baja
	pop hl			;4859
	inc hl			;485a
al_azar_otro:
	dec a			;485b   ; quedan bits?
	jr nz,al_azar_paso		;485c
	ld a,e			;485e   ; el resto de dividir es el numero al azar
	pop hl			;485f
	pop de			;4860
	pop bc			;4861
	ret			;4862
borra_pantalla:		; Con espacios: las dos primeras filas y el resto
	ld a,020h		;4863
	ld hl,03800h		;4865   ; filas 0 y 1, el marcador
	ld bc,00040h		;4868
	call rellena_vram		;486b
borra_campo:		; Todo menos las dos primeras filas
	ld hl,03840h		;486e
	ld bc,002c0h		;4871   ; 22 filas
	ld a,020h		;4874
	jp rellena_vram		;4876
borra_campo_menos_ultima:		; Deja tambien la ultima, donde estan las vidas
	ld hl,03840h		;4879
	ld bc,002a0h		;487c   ; 21 filas
	ld a,020h		;487f
	jp rellena_vram		;4881
borra_portada:		; Desde la fila 10: el dibujo de la portada, para poner el menu
	ld hl,03940h		;4884
	ld bc,001c0h		;4887   ; 14 filas
	ld a,020h		;488a
	jp rellena_vram		;488c
reinicia_ram:		; Borra los moviles y guarda el record. Nadie la llama
	ld hl,(0e305h)		;488f   ; el record, a salvo en los registros
	ld de,(0e307h)		;4892   ; el record, el byte alto
	ld bc,(0e309h)		;4896   ; lo que hay detras del record
	push bc			;489a
	push de			;489b
	ld hl,0e001h		;489c   ; la ficha de Gojira
	ld de,0e002h		;489f   ; 1022 bytes: entra hasta las variables de E300
	ld bc,003feh		;48a2
	ld (hl),000h		;48a5
	ldir		;48a7
	pop bc			;48a9
	pop hl			;48aa
	pop de			;48ab
	ld (0e305h),hl		;48ac   ; y el record a su sitio
	ld (0e307h),de		;48af   ; el record, el byte alto
	ld (0e309h),bc		;48b3   ; lo que hay detras del record
	ret			;48b7
quita_moviles:
	ld a,080h		;48b8
	ld b,00ch		;48ba
	ld de,00020h		;48bc
	ld hl,0e005h		;48bf   ; el estado de la primera ficha
quita_un_movil:
	ld (hl),000h		;48c2   ; fuera de la pantalla
	add hl,de			;48c4
	dec b			;48c5
	jp nz,quita_un_movil		;48c6
	ret			;48c9
sin_interrupcion:		; Registro 1 del VDP sin la interrupcion, con la pantalla como estuviera
	push af			;48ca
	push bc			;48cb
	ld a,(0e000h)		;48cc   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	and 040h		;48cf   ; bit 6: pantalla encendida
	ld b,082h		;48d1   ; sprites de 16 x 16
	or b			;48d3
	ld b,a			;48d4
	ld c,001h		;48d5
escribe_reg1:
	call 00047h		;48d7   ; BIOS WRTVDP - Writes data in the VDP-register
	pop bc			;48da
	pop af			;48db
	ret			;48dc
con_interrupcion:		; Lo mismo, dejando pasar la interrupcion
	push af			;48dd
	push bc			;48de
	ld a,(0e000h)		;48df   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	and 040h		;48e2
	ld b,0a2h		;48e4   ; el bit 5, la interrupcion
	or b			;48e6
	ld b,a			;48e7
	ld c,001h		;48e8
	jr escribe_reg1		;48ea
espera_e:		; E veces 20.000 vueltas, para que arranque el motor del casete
	push af			;48ec
	push de			;48ed
	ld de,04e20h		;48ee   ; 20.000
espera_e_vuelta:
	dec de			;48f1   ; una vuelta menos de las 20.000
	ld a,e			;48f2
	or d			;48f3
	jr nz,espera_e_vuelta		;48f4   ; aun no
	pop de			;48f6
	pop af			;48f7
	dec e			;48f8
	jr nz,espera_e		;48f9   ; y otras 20.000, hasta E veces
	ret			;48fb
espera_cuadros:		; E veces 20 cuadros. Solo la usa codigo que nadie llama
	push af			;48fc
	push de			;48fd
	ld a,014h		;48fe   ; veinte
espera_un_cuadro:
	push af			;4900
	call con_interrupcion		;4901   ; ya puede entrar la interrupcion
	ei			;4904
	halt			;4905   ; un cuadro
	di			;4906
	call sin_interrupcion		;4907   ; que la interrupcion no toque el VDP mientras tanto
	pop af			;490a
	dec a			;490b
	jr nz,espera_un_cuadro		;490c
	pop de			;490e
	pop af			;490f
	dec e			;4910
	jr nz,espera_cuadros		;4911
	ret			;4913

; ----------------------------------------------------------------------
; El mando: los dos puertos y el teclado, todo junto en E300. 0 es apretado: bit 0 arriba, 1 abajo, 2 izquierda, 3 derecha, 4 boton A, 5 boton B
; ----------------------------------------------------------------------
lee_mando:
	call sin_interrupcion		;4914   ; que la interrupcion no toque el VDP mientras tanto
	ld a,00fh		;4917   ; registro 15 del PSG: elige el puerto 1
	ld e,08fh		;4919
	call 00093h		;491b   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00eh		;491e
	call 00096h		;4920   ; BIOS RDPSG - Reads value from PSG-register | lo que se aprieta en el
	ld c,a			;4923
	ld a,00fh		;4924
	ld e,0cfh		;4926   ; ahora el puerto 2
	call 00093h		;4928   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00eh		;492b
	call 00096h		;492d   ; BIOS RDPSG - Reads value from PSG-register
	and c			;4930   ; un 0 en cualquiera de los dos vale
	ld hl,0e300h		;4931   ; el mando
	ld (hl),a			;4934
	ld a,005h		;4935   ; fila 5
	call 00141h		;4937   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 7,a		;493a   ; Z
	jr nz,mando_espacio		;493c
	res 4,(hl)		;493e   ; como el boton A
mando_espacio:
	ld a,008h		;4940   ; fila 8
	call 00141h		;4942   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 0,a		;4945   ; la barra
	jr nz,mando_x		;4947
	res 4,(hl)		;4949
mando_x:
	ld a,005h		;494b
	call 00141h		;494d   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 5,a		;4950   ; X
	jr nz,mando_cursores		;4952
	res 5,(hl)		;4954   ; como el boton B
mando_cursores:
	ld a,008h		;4956
	call 00141h		;4958   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 5,a		;495b   ; cursor arriba
	jr nz,mando_abajo		;495d
	res 0,(hl)		;495f
mando_abajo:
	bit 6,a		;4961   ; cursor abajo
	jr nz,mando_izquierda		;4963
	res 1,(hl)		;4965
mando_izquierda:
	bit 4,a		;4967   ; cursor izquierda
	jr nz,mando_derecha		;4969
	res 2,(hl)		;496b
mando_derecha:
	bit 7,a		;496d   ; cursor derecha
	jr nz,mando_direccion		;496f
	res 3,(hl)		;4971
mando_direccion:		; Las cuatro direcciones en un numero de 0 a 8: 4 quieto, 5 arriba, 3 abajo, 7 derecha, 1 izquierda
	ld c,(hl)			;4973
	ld a,004h		;4974   ; 4: quieto
	bit 0,c		;4976
	jr nz,mando_dir_abajo		;4978
	add a,001h		;497a   ; arriba suma uno
mando_dir_abajo:
	bit 1,c		;497c
	jr nz,mando_dir_derecha		;497e
	sub 001h		;4980   ; abajo lo quita
mando_dir_derecha:
	bit 3,c		;4982
	jr nz,mando_dir_izquierda		;4984
	add a,003h		;4986   ; derecha suma tres
mando_dir_izquierda:
	bit 2,c		;4988
	jr nz,mando_guarda		;498a
	sub 003h		;498c   ; izquierda los quita
mando_guarda:
	ld (0e317h),a		;498e   ; la direccion del mando
	call con_interrupcion		;4991   ; ya puede entrar la interrupcion
	ret			;4994
numero_de_dos:		; A (0 a 99) en la pantalla HL, con espacio en vez del cero de delante
	ld e,020h		;4995   ; el espacio
	ld c,0ffh		;4997
	ld b,00ah		;4999   ; se cuentan las decenas restando
numero_decenas:
	sub b			;499b
	inc c			;499c
	jr nc,numero_decenas		;499d
	add a,b			;499f   ; la que sobro
	ld b,a			;49a0
	xor a			;49a1
	or c			;49a2   ; sin decenas
	jr nz,numero_con_decena		;49a3
	ld a,e			;49a5
	jr numero_pinta		;49a6
numero_con_decena:
	ld a,030h		;49a8
numero_pinta:
	add a,c			;49aa
	call escribe_vram		;49ab
	inc hl			;49ae
	ld a,030h		;49af   ; "0"
	add a,b			;49b1
	jp escribe_vram		;49b2
espera_cuadro:		; Hasta la proxima interrupcion
	call con_interrupcion		;49b5   ; ya puede entrar la interrupcion
	ld hl,0e31ah		;49b8   ; las interrupciones pasadas
	ld a,(hl)			;49bb
	cp 001h		;49bc   ; al menos una
	jr c,espera_cuadro		;49be
	ld (hl),000h		;49c0
	ret			;49c2
apaga_pantalla:
	ld a,(0e000h)		;49c3   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	res 6,a		;49c6
	ld (0e000h),a		;49c8   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	jp 00041h		;49cb   ; BIOS DISSCR - Inhibits the screen display
enciende_pantalla:
	ld a,(0e000h)		;49ce   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	set 6,a		;49d1
	ld (0e000h),a		;49d3   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	jp 00044h		;49d6   ; BIOS ENASCR - Displays the screen
lee_vram:		; A = el byte HL de la VRAM
	call sin_interrupcion		;49d9   ; que la interrupcion no toque el VDP mientras tanto
	call 0004ah		;49dc   ; BIOS RDVRM - Reads the content of VRAM
	jp con_interrupcion		;49df
escribe_vram:		; A en HL
	call sin_interrupcion		;49e2   ; que la interrupcion no toque el VDP mientras tanto
	call 0004dh		;49e5   ; BIOS WRTVRM - Writes data in VRAM
	jp con_interrupcion		;49e8
rellena_vram:		; BC bytes con A desde HL
	call sin_interrupcion		;49eb   ; que la interrupcion no toque el VDP mientras tanto
	call 00056h		;49ee   ; BIOS FILVRM - Fills VRAM with value
	jp con_interrupcion		;49f1
vram_a_ram:
	call sin_interrupcion		;49f4   ; que la interrupcion no toque el VDP mientras tanto
	call 00059h		;49f7   ; BIOS LDIRMV - Block transfers to memory from VRAM
	jp con_interrupcion		;49fa
ram_a_vram:
	call sin_interrupcion		;49fd   ; que la interrupcion no toque el VDP mientras tanto
	call 0005ch		;4a00   ; BIOS LDIRVM - Block transfers to VRAM from memory
	jp con_interrupcion		;4a03

; ----------------------------------------------------------------------
; ===== LA ENERGIA =====
; ----------------------------------------------------------------------
energia_llena:		; 40 puntos: cinco letras de ocho
	ld a,0ffh		;4a06   ; las cinco letras enteras
	ld hl,0e331h		;4a08   ; la barra de energia, una letra por byte
	ld b,005h		;4a0b
energia_llena_letra:
	ld (hl),a			;4a0d
	inc hl			;4a0e
	dec b			;4a0f
	jp nz,energia_llena_letra		;4a10
	ld a,028h		;4a13   ; 40 puntos
	ld (0e336h),a		;4a15   ; la energia
	call pinta_energia		;4a18
	ret			;4a1b
energia_suma:		; C puntos mas
	ld a,(0e336h)		;4a1c   ; la energia
	add a,c			;4a1f
	cp 040h		;4a20   ; el tope esta en 64, pero 0x4AE8 lo baja luego a 40
	jp c,energia_suma_pinta		;4a22
	ld a,040h		;4a25
energia_suma_pinta:
	ld (0e336h),a		;4a27   ; la energia
	call energia_a_letras		;4a2a
	call pinta_energia		;4a2d
	ret			;4a30
pinta_energia:		; Las letras 5B a 5F del ultimo tercio, punto a punto
	ld hl,012d8h		;4a31   ; sus dibujos
	ld de,00008h		;4a34
	exx			;4a37
	ld hl,0e331h		;4a38   ; una letra, un byte: los puntos encendidos
	ld b,005h		;4a3b   ; cinco letras
pinta_energia_letra:
	push bc			;4a3d
	ld a,(hl)			;4a3e   ; ocho puntos de barra
	inc hl			;4a3f
	exx			;4a40
	push hl			;4a41
	ld b,006h		;4a42   ; seis lineas iguales
pinta_energia_linea:
	call escribe_vram		;4a44
	inc hl			;4a47
	dec b			;4a48
	jp nz,pinta_energia_linea		;4a49
	xor a			;4a4c
	ld b,002h		;4a4d   ; y dos vacias
pinta_energia_vacia:
	call escribe_vram		;4a4f
	inc hl			;4a52
	dec b			;4a53
	jp nz,pinta_energia_vacia		;4a54
	pop hl			;4a57   ; la letra siguiente, ocho bytes mas alla
	add hl,de			;4a58
	exx			;4a59
	pop bc			;4a5a
	dec b			;4a5b
	jp nz,pinta_energia_letra		;4a5c
	ld hl,032d8h		;4a5f   ; sus colores
	ld b,005h		;4a62
	ld a,(0e336h)		;4a64   ; la energia
	cp 014h		;4a67   ; 20 o mas
	jp nc,energia_azul		;4a69
	cp 00ah		;4a6c   ; 10 o mas
	jp nc,energia_amarilla		;4a6e
	jp energia_roja		;4a71
energia_azul:
	ld a,040h		;4a74   ; azul
	ex af,af'			;4a76
	jp energia_color		;4a77
energia_amarilla:
	ld a,0a0h		;4a7a   ; amarilla
	ex af,af'			;4a7c
	jp energia_color		;4a7d
energia_roja:
	ld a,060h		;4a80   ; roja: menos de 10
	ex af,af'			;4a82
energia_color:
	ld a,044h		;4a83   ; azul la linea de arriba
	call escribe_vram		;4a85
	inc hl			;4a88
	ld a,0ffh		;4a89   ; blanco el borde
	call escribe_vram		;4a8b
	inc hl			;4a8e
	ex af,af'			;4a8f
	push af			;4a90
	call escribe_vram		;4a91   ; cuatro lineas del color que toque
	pop af			;4a94
	push af			;4a95
	inc hl			;4a96
	call escribe_vram		;4a97
	pop af			;4a9a   ; la segunda de las cuatro
	push af			;4a9b
	inc hl			;4a9c
	call escribe_vram		;4a9d
	pop af			;4aa0   ; la tercera
	push af			;4aa1
	inc hl			;4aa2
	call escribe_vram		;4aa3
	pop af			;4aa6   ; la cuarta
	ex af,af'			;4aa7
	inc hl			;4aa8
	ld a,0ffh		;4aa9
	call escribe_vram		;4aab
	inc hl			;4aae
	ld a,044h		;4aaf   ; y azul la de abajo
	call escribe_vram		;4ab1
	inc hl			;4ab4
	dec b			;4ab5
	jp nz,energia_color		;4ab6
	ret			;4ab9
energia_quita:		; C puntos menos. Si pilla a Gojira en mitad de un golpe, se quitan dos veces
	xor a			;4aba   ; todavia no se ha repetido
	ld (0e337h),a		;4abb   ; ya se ha quitado dos veces, a cero
energia_quita_otra:
	ld a,(0e336h)		;4abe   ; la energia
	or a			;4ac1
	jp z,energia_apunta		;4ac2
	sub c			;4ac5   ; quita
	jp nc,energia_apunta		;4ac6
	xor a			;4ac9   ; no baja de cero
energia_apunta:
	ld (0e336h),a		;4aca   ; la energia, a cero
	push bc			;4acd
	call energia_a_letras		;4ace
	call pinta_energia		;4ad1
	pop bc			;4ad4
	ld hl,0e011h		;4ad5   ; la cuenta de su golpe
	bit 0,(hl)		;4ad8   ; impar: esta golpeando
	ret z			;4ada
	ld a,(0e337h)		;4adb   ; ya se ha quitado dos veces
	or a			;4ade
	ret nz			;4adf   ; ya van dos
	ld a,001h		;4ae0
	ld (0e337h),a		;4ae2   ; ya se ha quitado dos veces
	jp energia_quita_otra		;4ae5
energia_a_letras:		; Los puntos, repartidos en cinco bytes de ocho bits
	ld a,(0e336h)		;4ae8   ; la energia
	cp 028h		;4aeb   ; nunca mas de 40
	jp c,energia_reparte		;4aed
	ld a,028h		;4af0
	ld (0e336h),a		;4af2   ; la energia
energia_reparte:
	ld hl,0e331h		;4af5   ; la barra de energia, una letra por byte
	ld de,0e332h		;4af8   ; la segunda letra de la barra
	ld (hl),000h		;4afb   ; los cinco a cero
	ld bc,00004h		;4afd
	ldir		;4b00
	or a			;4b02   ; vacia
	ret z			;4b03
	ld b,a			;4b04
energia_un_punto:
	scf			;4b05   ; entra un 1 por la izquierda
	ld hl,0e331h		;4b06   ; la barra de energia, una letra por byte
	rr (hl)		;4b09   ; y corre por los cinco bytes
	inc hl			;4b0b
	rr (hl)		;4b0c
	inc hl			;4b0e
	rr (hl)		;4b0f
	inc hl			;4b11
	rr (hl)		;4b12
	inc hl			;4b14
	rr (hl)		;4b15
	dec b			;4b17
	jp nz,energia_un_punto		;4b18
	ret			;4b1b

; ----------------------------------------------------------------------
; ===== GOJIRA (tipo 1) =====
; La ficha de un movil: +0 Y, +1 X, +2 dibujo, +3 color, +4 estado (7 en pantalla, 6 cayendo, 5 lanzado de un golpe, 4 roca avisada), +5 tipo, +6 que hacer (0 sube o baja, 1 anda, 2 se anima, 7 se borra), +7 y +8 lo que se mueve, +9 a +F la animacion, +10 la cuenta del golpe, +11 el giro, +13 una cuenta, +14 condenado por la bomba
; ----------------------------------------------------------------------
gojira:
	bit 7,(ix+004h)		;4b1c   ; ya esta en la escena
	jp nz,gojira_vuelta		;4b20
	ld a,(0e30fh)		;4b23   ; las vidas
	or a			;4b26
	jr nz,gojira_entra		;4b27   ; aun quedan vidas
	push ix		;4b29
	call calla_todo		;4b2b   ; se acabaron: silencio
	pop ix		;4b2e
	ld b,020h		;4b30   ; 32 cuadros quieto
gojira_pausa_1:
	push bc			;4b32
	call espera_cuadro		;4b33   ; un cuadro
	pop bc			;4b36
	dec b			;4b37
	jp nz,gojira_pausa_1		;4b38
	call quita_moviles		;4b3b   ; fuera todos
	ld a,006h		;4b3e   ; la musica del final de la partida
	call suena		;4b40
	ld b,040h		;4b43   ; y 64 mas
gojira_pausa_2:
	push bc			;4b45
	call espera_cuadro		;4b46   ; un cuadro
	pop bc			;4b49
	dec b			;4b4a
	jp nz,gojira_pausa_2		;4b4b
	ld hl,0e301h		;4b4e   ; lo que ha pasado: 0 puertas, 1 game over, 2 en una puerta, 3 otra escena, 5 final, 6 MINIRA
	set 1,(hl)		;4b51   ; GAME OVER
	ret			;4b53
gojira_entra:		; Pinta la escena y lo pone en su sitio, con la energia llena
	push ix		;4b54
	call calla_todo		;4b56   ; silencio
	pop ix		;4b59
	call esconde_sprites		;4b5b   ; ningun sprite a la vista
	ld a,002h		;4b5e   ; el movil 1 es su golpe
	ld (0e026h),a		;4b60   ; el tipo del golpe: 2 punio, 10 fuego
	ld a,(0e32eh)		;4b63   ; al probar una escena del editor
	push af			;4b66
	xor a			;4b67
	ld (0e32eh),a		;4b68   ; aqui interesa que se monte como en una partida
	call monta_escena		;4b6b   ; la escena
	pop af			;4b6e
	ld (0e32eh),a		;4b6f   ; se esta probando una escena
	call quita_moviles		;4b72
	call energia_llena		;4b75   ; 40 de energia
	ld (ix+008h),0feh		;4b78   ; mira a la izquierda
	ld de,0e338h		;4b7c   ; donde lo pone la escena
	ld hl,04b9dh		;4b7f   ; su tipo, dibujo, color y animacion
	call estrena_ficha		;4b82   ; y sale
	ld hl,00e00h		;4b85   ; 3584 vueltas, unos tres minutos: entonces sale el grande
	ld (0e366h),hl		;4b88   ; lo que falta para que salga el grande
	xor a			;4b8b
	ld (0e126h),a		;4b8c   ; que ya no este, si lo habia
	ld (0e146h),a		;4b8f   ; el tipo de su otra mitad
	ld a,002h		;4b92   ; la musica de empezar, que enlaza con la de siempre
	call suena		;4b94
	call enciende_pantalla		;4b97   ; ya se puede ver
	jp quedan_rocas		;4b9a   ; si no hay rocas, las puertas salen ya

; ----------------------------------------------------------------------
; DATOS ficha_gojira: Tipo, dibujo, color, pasos, cuadros por paso y tabla de
;   la animacion
;   0x4b9d..0x4ba4  (7 bytes)
DATA_ficha_gojira:
	defb 001h,000h,003h,002h,002h	; 4b9d
	defw 05012h	; 4ba2  -> DATA_pasos_gojira

; ======================================================================
; CODIGO 0x4ba4..0x4bc7  (35 bytes)
; ======================================================================


gojira_vuelta:
	bit 6,(ix+004h)		;4ba4   ; cayendo no obedece
	jr nz,$+109		;4ba8
	ld a,(ix+010h)		;4baa   ; la cuenta del golpe
	and 07fh		;4bad   ; ni mientras golpea
	jr nz,$+102		;4baf
	call lee_mando		;4bb1   ; mando y teclas
	call mira_pasos		;4bb4   ; a que lados hay paso
	ld a,(0e317h)		;4bb7   ; la direccion del mando
	ld e,a			;4bba
	ld d,000h		;4bbb
	ld hl,04bc7h		;4bbd   ; una rutina por direccion
	add hl,de			;4bc0
	add hl,de			;4bc1
	ld a,(hl)			;4bc2
	inc hl			;4bc3
	ld h,(hl)			;4bc4
	ld l,a			;4bc5   ; la que toque
	jp (hl)			;4bc6

; ----------------------------------------------------------------------
; DATOS tabla_direcciones: Abajo e izquierda, izquierda, arriba e izquierda,
;   abajo, quieto, arriba, abajo y derecha, derecha, arriba y derecha
;   0x4bc7..0x4bd9  (18 bytes)
DATA_tabla_direcciones:
	defw 04bd9h,04be2h,04be7h	; 4bc7  -> va_abajo_izquierda va_izquierda va_arriba_izquierda
	defw 04bf2h,04c15h,04bf7h	; 4bcd  -> va_abajo gojira_sigue va_arriba
	defw 04bfch,04c05h,04c0ah	; 4bd3  -> va_abajo_derecha va_derecha va_arriba_derecha

; ======================================================================
; CODIGO 0x4bd9..0x4fb6  (989 bytes)
; ======================================================================


va_abajo_izquierda:
	call baja		;4bd9   ; primero, bajar
	bit 0,(ix+006h)		;4bdc   ; lo que tiene que hacer
	jr nz,gojira_sigue		;4be0   ; ha podido: no anda
va_izquierda:
	call anda_izquierda		;4be2
	jr gojira_sigue		;4be5
va_arriba_izquierda:
	call sube		;4be7   ; primero, subir
	bit 0,(ix+006h)		;4bea   ; lo que tiene que hacer
	jr nz,gojira_sigue		;4bee
	jr va_izquierda		;4bf0
va_abajo:
	call baja		;4bf2
	jr gojira_sigue		;4bf5
va_arriba:
	call sube		;4bf7
	jr gojira_sigue		;4bfa
va_abajo_derecha:
	call baja		;4bfc
	bit 0,(ix+006h)		;4bff   ; lo que tiene que hacer
	jr nz,gojira_sigue		;4c03
va_derecha:
	call anda_derecha		;4c05
	jr gojira_sigue		;4c08
va_arriba_derecha:
	call sube		;4c0a
	bit 0,(ix+006h)		;4c0d   ; lo que tiene que hacer
	jr nz,gojira_sigue		;4c11
	jr va_derecha		;4c13
gojira_sigue:		; Lo que hace siempre, se mueva o no
	call mira_caida		;4c15   ; si no hay suelo, cae
	call mira_pinchos		;4c18   ; los pinchos matan
	call mira_puerta		;4c1b   ; y las puertas se cruzan
	ld a,(ix+002h)		;4c1e   ; el dibujo
	cp 018h		;4c21   ; 18 y 1C son su espalda, en la escalera
	jr z,golpe_listo		;4c23   ; en la escalera no se golpea
	cp 01ch		;4c25
	jr z,golpe_listo		;4c27
	ld a,(0e300h)		;4c29   ; el mando
	and 030h		;4c2c   ; los dos botones
	cp 030h		;4c2e
	jp nz,empieza_golpe		;4c30   ; alguno apretado: golpea
golpe_listo:
	res 7,(ix+010h)		;4c33   ; hay que soltar el boton para dar otro
	ret			;4c37
anda_izquierda:
	ld a,(0e344h)		;4c38   ; a donde hay paso
	bit 2,a		;4c3b   ; hay sitio
	jr z,mira_izquierda		;4c3d
	bit 7,(ix+008h)		;4c3f   ; ya miraba hacia ahi
	jr nz,anda_izquierda_ya		;4c43
	ld (ix+009h),001h		;4c45   ; si no, que cambie de dibujo ya
anda_izquierda_ya:
	ld (ix+008h),0feh		;4c49   ; dos puntos por vuelta
	ld hl,05012h		;4c4d   ; los dibujos mirando a la izquierda
anda:
	set 1,(ix+006h)		;4c50   ; que se mueva de lado
	ld a,(ix+000h)		;4c54   ; su Y
	and 00fh		;4c57   ; ya esta a la altura justa
	jr z,anda_animado		;4c59
	ld a,(ix+000h)		;4c5b   ; su Y
	or 00fh		;4c5e   ; si no, se ajusta a la fila de letras
	and 0f8h		;4c60
	ld (ix+000h),a		;4c62   ; su Y
anda_animado:
	set 2,(ix+006h)		;4c65
	ld (ix+00eh),l		;4c69   ; su tabla de dibujos
	ld (ix+00fh),h		;4c6c   ; la parte alta de esa direccion
	ld a,00bh		;4c6f   ; el ruido de los pasos
	call suena		;4c71
	ret			;4c74
mira_izquierda:		; No hay sitio: se gira y mueve los pies
	ld (ix+008h),0feh		;4c75   ; lo que se mueve de lado
	ld hl,05012h		;4c79
	jr anda_animado		;4c7c
anda_derecha:
	ld a,(0e344h)		;4c7e   ; a donde hay paso
	bit 3,a		;4c81   ; hay sitio
	jr z,mira_derecha		;4c83
	bit 7,(ix+008h)		;4c85   ; lo que se mueve de lado
	jr z,anda_derecha_ya		;4c89
	ld (ix+009h),001h		;4c8b   ; lo que falta para el paso siguiente
anda_derecha_ya:
	ld (ix+008h),002h		;4c8f   ; lo que se mueve de lado
	ld hl,05016h		;4c93   ; los dibujos mirando a la derecha
	jr anda		;4c96
mira_derecha:
	ld (ix+008h),002h		;4c98   ; lo que se mueve de lado
	ld hl,05016h		;4c9c
	jr anda_animado		;4c9f
sube:
	ld a,(0e344h)		;4ca1   ; a donde hay paso
	bit 0,a		;4ca4   ; hay escalera por la que subir
	ret z			;4ca6
	bit 7,(ix+007h)		;4ca7   ; lo que se mueve en vertical
	jr nz,sube_ya		;4cab
	ld (ix+009h),001h		;4cad   ; lo que falta para el paso siguiente
sube_ya:
	ld (ix+007h),0feh		;4cb1   ; dos puntos hacia arriba
trepa:
	ld hl,0501ah		;4cb5   ; los dibujos de espaldas
	ld a,(ix+001h)		;4cb8   ; su X
	or 00fh		;4cbb   ; se centra en la escalera
	and 0f8h		;4cbd
	ld (ix+001h),a		;4cbf   ; su X
	set 0,(ix+006h)		;4cc2   ; que se mueva en vertical
	jp anda_animado		;4cc6
baja:
	ld a,(0e344h)		;4cc9   ; a donde hay paso
	bit 1,a		;4ccc   ; hay por donde bajar
	ret z			;4cce
	bit 7,(ix+007h)		;4ccf   ; lo que se mueve en vertical
	jr z,baja_ya		;4cd3
	ld (ix+009h),001h		;4cd5   ; lo que falta para el paso siguiente
baja_ya:
	ld (ix+007h),002h		;4cd9   ; lo que se mueve en vertical
	jr trepa		;4cdd

; ----------------------------------------------------------------------
; Tipo 3: Gojira, tocado por un enemigo. Pierde un punto de energia y en la misma vuelta vuelve a ser el
; ----------------------------------------------------------------------
gojira_tocado:
	ld a,(ix+00dh)		;4cdf   ; vuelve a su tipo
	ld (ix+005h),a		;4ce2   ; el tipo
	ld a,001h		;4ce5
	ld (0e311h),a		;4ce7   ; el enemigo que lo ha tocado lo mira: asi no lo toma por un golpe
	ld a,008h		;4cea   ; el golpe
	call suena		;4cec
	set 2,(ix+006h)		;4cef
	ld c,001h		;4cf3   ; un punto
	call energia_quita		;4cf5
	ld a,(0e336h)		;4cf8   ; la energia
	or a			;4cfb
	jp nz,gojira		;4cfc   ; aun le queda: sigue como si nada
	call pierde_vida		;4cff   ; sin energia pierde la vida
	ld (ix+003h),008h		;4d02   ; en rojo
	ret			;4d06
empieza_golpe:		; Pone en marcha el golpe de quien lleve IX: su golpe es la ficha siguiente
	bit 7,(ix+024h)		;4d07   ; ya esta fuera
	ret nz			;4d0b
	bit 7,(ix+010h)		;4d0c   ; no se ha soltado el boton
	ret nz			;4d10
	ld (ix+010h),082h		;4d11   ; dos vueltas de golpe
	ld a,00ah		;4d15   ; el ruido del golpe
	call suena		;4d17
	ret			;4d1a

; ----------------------------------------------------------------------
; ===== CAER, SUBIR Y TOPAR =====
; ----------------------------------------------------------------------
mira_caida_roca:		; Para las rocas: la lista de lo que no sujeta empieza cuatro letras mas alla, y entra la hierba
	ld a,004h		;4d1b   ; cuatro mas alla
	ld (0e34dh),a		;4d1d   ; que lista de suelos toca
	jr mira_pies		;4d20
mira_caida:		; Si no pisa nada solido empieza a caer
	ld a,(ix+001h)		;4d22   ; su X
	and 01fh		;4d25   ; solo cuando esta justo en una columna
	cp 008h		;4d27
	jr z,mira_caida_ya		;4d29
	cp 018h		;4d2b
	jr z,mira_caida_ya		;4d2d
	ret			;4d2f
mira_caida_ya:
	xor a			;4d30   ; la lista normal
	ld (0e34dh),a		;4d31   ; que lista de suelos toca, a cero
mira_pies:
	ld a,(ix+000h)		;4d34   ; su Y
	add a,008h		;4d37   ; las letras de debajo de sus pies
	ld h,a			;4d39
	ld a,(ix+001h)		;4d3a   ; su X
	add a,003h		;4d3d
	ld l,a			;4d3f
	call letras_de		;4d40   ; lo que hay ahi
	push bc			;4d43
	ld a,d			;4d44   ; la que pisa con el lado izquierdo
	ld hl,04fbah		;4d45   ; las que no sujetan
	ld b,000h		;4d48
	ex af,af'			;4d4a
	ld a,(0e34dh)		;4d4b   ; que lista de suelos toca
	ld c,a			;4d4e
	add hl,bc			;4d4f
	ld c,013h		;4d50   ; diecinueve
	ex af,af'			;4d52
	cpir		;4d53
	pop bc			;4d55
	jr nz,pisa_suelo		;4d56   ; sujeta
	push bc			;4d58
	ld a,e			;4d59   ; y con el derecho
	ld hl,04fd5h		;4d5a   ; las que no sujetan por ese lado
	ld b,000h		;4d5d
	ex af,af'			;4d5f
	ld a,(0e34dh)		;4d60   ; que lista de suelos toca
	ld c,a			;4d63
	add hl,bc			;4d64
	ld c,013h		;4d65
	ex af,af'			;4d67
	cpir		;4d68
	pop bc			;4d6a
	jr nz,pisa_suelo		;4d6b
	ld a,(ix+005h)		;4d6d   ; el tipo
	cp 007h		;4d70   ; las rocas no se agarran a la escalera
	jr z,cae		;4d72
	cp 00eh		;4d74
	jr z,cae		;4d76
	push bc			;4d78
	ld a,b			;4d79
	ld hl,04fb6h		;4d7a   ; cualquier otro si: con escalera a la altura del cuerpo no cae
	ld bc,00004h		;4d7d
	cpir		;4d80
	pop bc			;4d82
	jr z,pisa_suelo		;4d83
	ld a,c			;4d85
	ld bc,00004h		;4d86
	ld hl,04fb6h		;4d89
	cpir		;4d8c
	jr z,pisa_suelo		;4d8e
cae:
	bit 6,(ix+004h)		;4d90   ; ya venia cayendo
	jr nz,cae_ya		;4d94
	ld a,(ix+000h)		;4d96   ; su Y
	ld b,a			;4d99
	and 003h		;4d9a
	or a			;4d9c
	jr z,cae_ya		;4d9d
	ld a,b			;4d9f
	and 0fch		;4da0   ; la altura, a multiplo de cuatro: es lo que baja por vuelta
	ld (ix+000h),a		;4da2   ; su Y
cae_ya:
	ld (ix+007h),004h		;4da5   ; cuatro puntos por vuelta
	ld a,(ix+006h)		;4da9   ; lo que tiene que hacer
	and 0f9h		;4dac   ; nada de andar
	or 001h		;4dae   ; solo bajar
	ld (ix+006h),a		;4db0   ; lo que tiene que hacer
	set 6,(ix+004h)		;4db3
	ret			;4db7
pisa_suelo:
	bit 6,(ix+004h)		;4db8   ; venia cayendo
	jr nz,aterriza		;4dbc
deja_de_caer:
	res 6,(ix+004h)		;4dbe
	ret			;4dc2
aterriza:
	ld a,(ix+000h)		;4dc3   ; su Y
	and 0f8h		;4dc6   ; a la altura justa
	ld (ix+000h),a		;4dc8   ; su Y
	jr deja_de_caer		;4dcb
letras_de:		; H = Y, L = X. Devuelve en B, C, D y E las cuatro letras de la pantalla que hay ahi: arriba izquierda, arriba derecha, abajo izquierda y abajo derecha
	ld a,h			;4dcd
	exx			;4dce
	srl a		;4dcf   ; la fila: Y entre ocho
	srl a		;4dd1
	srl a		;4dd3
	ld de,00020h		;4dd5
	ld hl,0ffe0h		;4dd8   ; una fila antes
letras_fila:
	add hl,de			;4ddb
	or a			;4ddc
	jr z,letras_columna		;4ddd
	dec a			;4ddf
	jr letras_fila		;4de0
letras_columna:
	exx			;4de2
	ld a,l			;4de3
	exx			;4de4
	srl a		;4de5   ; la columna: X entre ocho
	srl a		;4de7
	srl a		;4de9
	ld de,03800h		;4deb   ; la pantalla
	add hl,de			;4dee
	ld e,a			;4def
	ld d,000h		;4df0
	add hl,de			;4df2
	push hl			;4df3
	call lee_vram		;4df4
	ld b,a			;4df7   ; arriba a la izquierda
	inc hl			;4df8
	call lee_vram		;4df9
	ld c,a			;4dfc   ; arriba a la derecha
	ld de,0001fh		;4dfd   ; la fila de abajo
	add hl,de			;4e00
	call lee_vram		;4e01
	ld d,a			;4e04
	inc hl			;4e05
	call lee_vram		;4e06
	ld e,a			;4e09
	pop hl			;4e0a
	ld (0e35eh),hl		;4e0b   ; donde esta, para quien lo quiera
	ret			;4e0e
estrena_ficha:		; DE: X e Y; HL: tipo, dibujo, color, pasos, cuadros por paso y tabla
	ld a,(de)			;4e0f
	ld (ix+001h),a		;4e10   ; su X
	inc de			;4e13
	ld a,(de)			;4e14
	ld (ix+000h),a		;4e15   ; su Y
	ld a,(hl)			;4e18
	ld (ix+00dh),a		;4e19   ; el tipo al que vuelve
	inc hl			;4e1c
	ld a,(hl)			;4e1d
	ld (ix+002h),a		;4e1e   ; el dibujo
	inc hl			;4e21
	ld a,(hl)			;4e22
	ld (ix+003h),a		;4e23   ; el color
	inc hl			;4e26
	ld a,(hl)			;4e27
	ld (ix+00ch),a		;4e28   ; cuantos pasos tiene
	inc hl			;4e2b
	ld a,(hl)			;4e2c
	ld (ix+00ah),a		;4e2d   ; cuadros por paso
	inc hl			;4e30
	ld a,(hl)			;4e31
	ld (ix+00eh),a		;4e32   ; su tabla de dibujos
	inc hl			;4e35
	ld a,(hl)			;4e36
	ld (ix+00fh),a		;4e37   ; la parte alta de esa direccion
	set 7,(ix+004h)		;4e3a   ; en pantalla
	ld (ix+00bh),001h		;4e3e   ; el paso de la animacion
	ld (ix+009h),001h		;4e42   ; la animacion, desde ya
	ret			;4e46

; ----------------------------------------------------------------------
; A donde puede ir desde donde esta, en E344: bit 0 subir, 1 bajar, 2 izquierda, 3 derecha
; ----------------------------------------------------------------------
mira_pasos:
	xor a			;4e47
	ld (0e344h),a		;4e48   ; a donde hay paso, a cero
	ld a,(ix+000h)		;4e4b   ; su Y
	cp 019h		;4e4e   ; arriba del todo no se puede subir
	jp c,mira_bajar		;4e50
	ld a,(ix+000h)		;4e53   ; su Y
	add a,007h		;4e56   ; las letras a la altura de los pies
	ld h,a			;4e58
	ld a,(ix+001h)		;4e59   ; su X
	add a,003h		;4e5c
	ld l,a			;4e5e
	call letras_de		;4e5f   ; lo que hay ahi
	push bc			;4e62
	ld a,b			;4e63
	ld bc,00004h		;4e64
	ld hl,04fb6h		;4e67   ; las cuatro de la escalera
	cpir		;4e6a
	pop bc			;4e6c
	jr nz,mira_subir_abajo		;4e6d   ; no es escalera por la izquierda
	ld a,c			;4e6f
	ld hl,04fb6h		;4e70
	ld bc,00004h		;4e73
	cpir		;4e76
	jr nz,mira_subir_abajo		;4e78   ; ni por la derecha
	jr mira_subir_techo		;4e7a
mira_subir_abajo:
	ld a,d			;4e7c
	ld hl,04fb6h		;4e7d   ; o las dos de debajo
	ld bc,00004h		;4e80
	cpir		;4e83
	jr nz,mira_bajar		;4e85
	ld a,e			;4e87
	ld hl,04fb6h		;4e88
	ld bc,00004h		;4e8b
	cpir		;4e8e
	jr nz,mira_bajar		;4e90
mira_subir_techo:
	ld a,(ix+000h)		;4e92   ; su Y
	dec a			;4e95   ; un punto por encima de la cabeza
	ld h,a			;4e96
	ld a,(ix+001h)		;4e97   ; su X
	add a,003h		;4e9a
	ld l,a			;4e9c
	call letras_de		;4e9d   ; lo que hay ahi
	ld a,b			;4ea0
	ld hl,05008h		;4ea1   ; las que hacen de techo
	push bc			;4ea4
	ld bc,0000ah		;4ea5
	cpir		;4ea8
	pop bc			;4eaa
	jr z,mira_bajar		;4eab
	ld a,c			;4ead
	ld hl,05008h		;4eae
	ld bc,0000ah		;4eb1
	cpir		;4eb4
	jr z,mira_bajar		;4eb6
	ld hl,0e344h		;4eb8   ; a donde hay paso
	set 0,(hl)		;4ebb   ; puede subir
mira_bajar:
	ld a,(ix+000h)		;4ebd   ; su Y
	add a,008h		;4ec0   ; justo debajo de los pies
	ld h,a			;4ec2
	ld a,(ix+001h)		;4ec3   ; su X
	add a,003h		;4ec6
	ld l,a			;4ec8
	call letras_de		;4ec9   ; lo que hay ahi
	ld a,d			;4ecc
	ld hl,04fb6h		;4ecd   ; por las que se puede bajar: escalera y todo lo que no sujeta
	ld bc,00017h		;4ed0   ; 23
	cpir		;4ed3
	jr nz,mira_izquierda_paso		;4ed5
	ld a,e			;4ed7
	ld hl,04fd1h		;4ed8
	ld bc,00017h		;4edb
	cpir		;4ede
	jr nz,mira_izquierda_paso		;4ee0
	ld hl,0e344h		;4ee2   ; a donde hay paso
	set 1,(hl)		;4ee5   ; puede bajar
mira_izquierda_paso:
	ld h,(ix+000h)		;4ee7   ; su Y
	ld a,(ix+001h)		;4eea   ; su X
	dec a			;4eed   ; un punto a su izquierda
	ld l,a			;4eee
	call letras_de		;4eef   ; lo que hay ahi
	ld a,d			;4ef2
	ld hl,04fech		;4ef3   ; las que cierran el paso
	push bc			;4ef6
	ex af,af'			;4ef7
	ld a,(ix+005h)		;4ef8   ; el tipo
	cp 007h		;4efb   ; para una roca la lista es mas larga
	jr z,mira_izquierda_roca		;4efd
	cp 00eh		;4eff
	jr z,mira_izquierda_roca		;4f01
	ld bc,0000ah		;4f03   ; diez para los demas
	jr mira_izquierda_ya		;4f06
mira_izquierda_roca:
	ld bc,0000ch		;4f08   ; doce para una roca: tambien la para la casa de los enemigos
mira_izquierda_ya:
	ex af,af'			;4f0b
	cpir		;4f0c
	pop bc			;4f0e
	jr z,mira_derecha_paso		;4f0f   ; cerrado por abajo
	ld a,b			;4f11
	ld hl,04fech		;4f12
	ex af,af'			;4f15
	ld a,(ix+005h)		;4f16   ; el tipo
	cp 007h		;4f19
	jr z,mira_izquierda_roca_2		;4f1b
	cp 00eh		;4f1d
	jr z,mira_izquierda_roca_2		;4f1f
	ld bc,0000ah		;4f21
	jr mira_izquierda_ya_2		;4f24
mira_izquierda_roca_2:
	ld bc,0000eh		;4f26   ; catorce: y un objeto
mira_izquierda_ya_2:
	ex af,af'			;4f29
	cpir		;4f2a
	jr z,mira_derecha_paso		;4f2c
	ld hl,0e344h		;4f2e   ; a donde hay paso
	set 2,(hl)		;4f31   ; puede ir a la izquierda
mira_derecha_paso:
	ld h,(ix+000h)		;4f33   ; su Y
	ld a,(ix+001h)		;4f36   ; su X
	add a,008h		;4f39   ; un punto a su derecha
	ld l,a			;4f3b
	call letras_de		;4f3c   ; lo que hay ahi
	ld a,e			;4f3f   ; la letra de abajo, a su derecha
	ld hl,04ffah		;4f40   ; las que cierran el paso por ese lado
	push bc			;4f43
	ex af,af'			;4f44
	ld a,(ix+005h)		;4f45   ; el tipo
	cp 007h		;4f48
	jr z,mira_derecha_roca		;4f4a
	cp 00eh		;4f4c
	jr z,mira_derecha_roca		;4f4e
	ld bc,0000ah		;4f50
	jr mira_derecha_ya		;4f53
mira_derecha_roca:
	ld bc,0000ch		;4f55   ; doce para una roca
mira_derecha_ya:
	ex af,af'			;4f58
	cpir		;4f59
	pop bc			;4f5b
	ret z			;4f5c
	ld a,c			;4f5d   ; y la de arriba
	ld hl,04ffah		;4f5e
	ex af,af'			;4f61
	ld a,(ix+005h)		;4f62   ; el tipo
	cp 007h		;4f65
	jr z,mira_derecha_roca_2		;4f67
	cp 00eh		;4f69
	jr z,mira_derecha_roca_2		;4f6b
	ld bc,0000ah		;4f6d   ; diez para los demas
	jr mira_derecha_ya_2		;4f70
mira_derecha_roca_2:
	ld bc,0000eh		;4f72   ; catorce para una roca
mira_derecha_ya_2:
	ex af,af'			;4f75
	cpir		;4f76
	ret z			;4f78   ; cerrado por arriba
	ld hl,0e344h		;4f79   ; a donde hay paso
	set 3,(hl)		;4f7c   ; puede ir a la derecha
	ret			;4f7e
mira_puerta:		; Si esta encima de una flecha, apunta cuanto cambia el numero de la escena
	ld l,(ix+001h)		;4f7f   ; su X
	ld h,(ix+000h)		;4f82   ; su Y
	call letras_de		;4f85   ; lo que hay ahi
	ld hl,0e360h		;4f88   ; cuanto cambia el numero de la escena
	ld a,080h		;4f8b   ; la flecha de arriba
	cp b			;4f8d
	jr nz,mira_puerta_abajo		;4f8e
	ld a,0f9h		;4f90   ; -7: el mapa tiene siete escenas por fila
	ld (hl),a			;4f92
	jr mira_puerta_si		;4f93
mira_puerta_abajo:
	ld a,084h		;4f95
	cp b			;4f97
	jr nz,mira_puerta_izquierda		;4f98
	ld a,007h		;4f9a   ; +7
	ld (hl),a			;4f9c
	jr mira_puerta_si		;4f9d
mira_puerta_izquierda:
	ld a,088h		;4f9f
	cp b			;4fa1
	jr nz,mira_puerta_derecha		;4fa2
	ld a,0ffh		;4fa4   ; -1
	ld (hl),a			;4fa6
	jr mira_puerta_si		;4fa7
mira_puerta_derecha:
	ld a,08ch		;4fa9
	cp b			;4fab
	ret nz			;4fac
	ld a,001h		;4fad   ; +1
	ld (hl),a			;4faf
mira_puerta_si:
	ld hl,0e301h		;4fb0   ; lo que ha pasado: 0 puertas, 1 game over, 2 en una puerta, 3 otra escena, 5 final, 6 MINIRA
	set 2,(hl)		;4fb3   ; en una puerta
	ret			;4fb5

; ----------------------------------------------------------------------
; DATOS letras_escalera: Las cuatro letras de la escalera
;   0x4fb6..0x4fba  (4 bytes)
DATA_letras_escalera:
	defb 070h,071h,072h,073h	; 4fb6

; ----------------------------------------------------------------------
; DATOS no_sujeta_izquierda: Lo que no sujeta por el lado izquierdo: Gojira y
;   los enemigos usan los 19 primeros, las rocas los 19 ultimos (con la
;   hierba, 6C a 6F, y sin la casa de los enemigos, 7C a 7F)
;   0x4fba..0x4fd1  (23 bytes)
DATA_no_sujeta_izquierda:
	defb 07ch,07dh,07eh,07fh	; 4fba
	defb 060h,061h,062h,063h,072h,073h,074h,080h,081h,084h,085h,088h,089h,08ch,08dh	; 4fbe  `abcrst........
	defb 06ch,06dh,06eh,06fh	; 4fcd

; ----------------------------------------------------------------------
; DATOS no_sujeta_derecha: Lo mismo por el lado derecho. 0x4ED8 la lee desde
;   la escalera y 0x4D5A cuatro letras despues
;   0x4fd1..0x4fec  (27 bytes)
DATA_no_sujeta_derecha:
	defb 070h,071h,072h,073h	; 4fd1
	defb 07ch,07dh,07eh,07fh,060h,061h,062h,063h,070h,071h,076h,082h,083h,086h,087h,08ah,08bh,08eh,08fh	; 4fd5  |}~.`abcpqv........
	defb 06eh,06fh,06ch,06dh	; 4fe8

; ----------------------------------------------------------------------
; DATOS cierra_izquierda: Lo que no deja pasar hacia la izquierda: diez
;   letras, y cuatro mas para las rocas
;   0x4fec..0x4ffa  (14 bytes)
DATA_cierra_izquierda:
	defb 066h,067h,06ah,06bh,06eh,076h,077h,07ah,07bh,020h	; 4fec  fgjknvwz{ 
	defb 07eh,07fh,096h,097h	; 4ff6

; ----------------------------------------------------------------------
; DATOS cierra_derecha: Lo que no deja pasar hacia la derecha
;   0x4ffa..0x5008  (14 bytes)
DATA_cierra_derecha:
	defb 064h,065h,068h,069h,06ch,074h,075h,078h,079h,020h	; 4ffa  dehiltuxy 
	defb 07ch,07dh,094h,095h	; 5004

; ----------------------------------------------------------------------
; DATOS hace_de_techo: Lo que no deja subir
;   0x5008..0x5012  (10 bytes)
DATA_hace_de_techo:
	defb 064h,067h,069h,06bh,06dh,06fh,075h,077h,079h,07bh	; 5008  dgikmouwy{

; ----------------------------------------------------------------------
; DATOS pasos_gojira: Dibujo y color de cada paso: dos a la izquierda, dos a
;   la derecha y dos de espaldas
;   0x5012..0x501e  (12 bytes)
DATA_pasos_gojira:
	defb 000h,003h,004h,003h	; 5012
	defb 008h,003h,00ch,003h	; 5016
	defb 018h,003h,01ch,003h	; 501a

; ======================================================================
; CODIGO 0x501e..0x5075  (87 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA RUEDA DE LAS FICHAS =====
; ----------------------------------------------------------------------
mueve_rocas:
	ld b,00ah		;501e   ; diez rocas
	ld ix,0e180h		;5020   ; las diez rocas
	jr mueve_ficha		;5024
mueve_moviles:
	ld b,00ch		;5026   ; doce moviles
	ld ix,0e001h		;5028   ; la ficha de Gojira
mueve_ficha:
	push bc			;502c
	push ix		;502d
	ld a,(ix+005h)		;502f   ; el tipo
	or a			;5032   ; ficha libre
	jr z,ficha_siguiente		;5033
	ld l,a			;5035
	ld h,000h		;5036
	add hl,hl			;5038
	ld de,05075h		;5039   ; una rutina por tipo
	add hl,de			;503c
	ld a,(hl)			;503d
	inc hl			;503e
	ld h,(hl)			;503f
	ld l,a			;5040
	ld a,h			;5041
	cp 0e4h		;5042   ; una direccion de la RAM no puede ser: se salta
	jp nc,ficha_siguiente		;5044
	ld de,despues_del_tipo		;5047   ; la vuelta, a mano
	push de			;504a
	jp (hl)			;504b
despues_del_tipo:
	call cumple		;504c   ; cumple lo que haya apuntado en +6
ficha_siguiente:
	ld (ix+006h),000h		;504f   ; ordenes gastadas
	pop ix		;5053
	ld bc,(0e34bh)		;5055   ; lo que mide cada ficha
	add ix,bc		;5059
	pop bc			;505b
	dec b			;505c
	jp nz,mueve_ficha		;505d
	ld a,(0e361h)		;5060   ; el tiempo que queda con los enemigos parados
	or a			;5063   ; no hay enemigos parados
	jr z,se_acabo_el_reloj		;5064
	dec a			;5066
	ld (0e361h),a		;5067   ; el tiempo que queda con los enemigos parados
	jr nadie_tocado		;506a
se_acabo_el_reloj:
	xor a			;506c
	ld (0e2bfh),a		;506d   ; el tictac tambien para
nadie_tocado:
	xor a			;5070
	ld (0e311h),a		;5071   ; a Gojira lo han tocado en esta vuelta, a cero
	ret			;5074

; ----------------------------------------------------------------------
; DATOS tabla_tipos: Los veinte tipos: nada, Gojira, golpe, Gojira tocado,
;   enemigo 4, lanzado, enemigo 6, roca, enemigos 8 y 9, roca rota, estallido,
;   empujado, enemigo D, roca con objeto, objeto, los dos del fuego y los dos
;   del grande
;   0x5075..0x509d  (40 bytes)
DATA_tabla_tipos:
	defw 0509dh,04b1ch,057a7h,04cdfh	; 5075  -> tipo_nada gojira golpe gojira_tocado
	defw 05968h,0599ah,05aa6h,05e03h	; 507d  -> enemigo_4 lanzado enemigo_6 roca
	defw 05b00h,05b42h,05feah,0603dh	; 5085  -> enemigo_8 enemigo_9 roca_rota estallido
	defw 05a12h,06067h,05e03h,0509dh	; 508d  -> empujado enemigo_d roca tipo_nada
	defw 060ffh,060f7h,0617bh,06214h	; 5095  -> fuego fuego_acierta grande grande_mitad

; ======================================================================
; CODIGO 0x509d..0x51e1  (324 bytes)
; ======================================================================


tipo_nada:
	ret			;509d
cumple:		; Mueve, anima o borra segun los bits de +6
	ld c,(ix+006h)		;509e   ; lo que tiene que hacer
	bit 7,c		;50a1   ; borrarse
	jr nz,fuera_de_pantalla		;50a3
	bit 0,c		;50a5   ; subir o bajar
	call nz,mueve_y		;50a7
	bit 1,c		;50aa   ; andar
	call nz,mueve_x		;50ac
	bit 2,c		;50af   ; animarse
	jr nz,anima		;50b1
	ret			;50b3
fuera_de_pantalla:
	ld (ix+004h),000h		;50b4   ; ya no se ve
	ld (ix+000h),0e0h		;50b8   ; su Y
	ret			;50bc
mueve_y:
	ld a,(ix+000h)		;50bd   ; su Y
	ld b,(ix+007h)		;50c0   ; lo que se mueve en vertical
	add a,b			;50c3
	ld (ix+000h),a		;50c4   ; su Y
	cp 0c8h		;50c7   ; por debajo de la pantalla
	ret c			;50c9
	cp 0e0h		;50ca   ; y sin haber salido por arriba
	ret nc			;50cc
	jp fuera_de_pantalla		;50cd
mueve_x:
	ld h,000h		;50d0
	ld l,(ix+001h)		;50d2   ; su X
	ld e,(ix+008h)		;50d5   ; lo que se mueve de lado
	bit 7,e		;50d8   ; el signo, a 16 bits
	jr z,mueve_x_derecha		;50da
	ld d,0ffh		;50dc
	jr mueve_x_ya		;50de
mueve_x_derecha:
	ld d,000h		;50e0
mueve_x_ya:
	add hl,de			;50e2
	ld (ix+001h),l		;50e3   ; su X
	ld a,l			;50e6
	cp 008h		;50e7   ; se sale por la izquierda
	jr c,fuera_de_pantalla		;50e9
	cp 0f0h		;50eb   ; o por la derecha
	ret c			;50ed
	jr fuera_de_pantalla		;50ee
anima:
	dec (ix+009h)		;50f0   ; todavia no toca cambiar
	ret nz			;50f3
	ld a,(ix+00ah)		;50f4   ; cuadros por paso
	ld (ix+009h),a		;50f7   ; lo que falta para el paso siguiente
	ld a,(ix+00bh)		;50fa   ; el paso de la animacion
	add a,a			;50fd   ; dos bytes por paso: dibujo y color
	ld e,a			;50fe
	ld d,000h		;50ff
	ld l,(ix+00eh)		;5101   ; la tabla de dibujos de esta ficha
	ld h,(ix+00fh)		;5104   ; la parte alta de esa direccion
	add hl,de			;5107
	ld a,(hl)			;5108   ; el dibujo
	ld (ix+002h),a		;5109   ; el dibujo
	inc hl			;510c
	ld a,(hl)			;510d   ; y su color
	ld (ix+003h),a		;510e   ; el color
	ld a,(ix+00bh)		;5111   ; el paso de la animacion
	inc a			;5114   ; para la proxima vez
	ld (ix+00bh),a		;5115   ; el paso de la animacion
	cp (ix+00ch)		;5118   ; ya estan todos
	ret c			;511b
	ld (ix+00bh),000h		;511c   ; desde el primero
	res 2,(ix+006h)		;5120   ; una vuelta entera: ya no hay que animarlo
	ret			;5124

; ----------------------------------------------------------------------
; ===== LOS PUNTOS =====
; ----------------------------------------------------------------------
pinta_puntos:
	ld de,03817h		;5125   ; fila 0, columna 23
	ld hl,0e304h		;5128   ; los puntos, el byte alto
pinta_bcd:		; Tres bytes, dos cifras en cada uno, con espacios en vez de los ceros de delante
	ld a,001h		;512b
	ld (0e32bh),a		;512d   ; aun no ha salido ninguna cifra
	ex de,hl			;5130
	call 00053h		;5131   ; BIOS SETWRT - Enables VDP to write | la direccion, al VDP: los bytes van seguidos
	ex de,hl			;5134
	ld b,003h		;5135
	ld a,(00007h)		;5137
	ld c,a			;513a
pinta_bcd_byte:
	ld a,(hl)			;513b   ; la cifra de la izquierda
	rrca			;513c
	rrca			;513d
	rrca			;513e
	rrca			;513f
	and 00fh		;5140
	or a			;5142
	jr nz,pinta_bcd_cifra		;5143   ; no es cero
	ld a,(0e32bh)		;5145   ; aun no ha salido ninguna cifra
	or a			;5148
	jr z,pinta_bcd_cifra		;5149   ; un cero de en medio si se pinta
	ld a,020h		;514b
	jr pinta_bcd_derecha		;514d
pinta_bcd_cifra:
	add a,030h		;514f
	ex af,af'			;5151
	xor a			;5152
	ld (0e32bh),a		;5153   ; aun no ha salido ninguna cifra, a cero
	ex af,af'			;5156
pinta_bcd_derecha:
	out (c),a		;5157   ; a la pantalla
	ld a,(hl)			;5159
	and 00fh		;515a   ; y la de la derecha
	or a			;515c
	jr nz,pinta_bcd_cifra_2		;515d
	ld a,(0e32bh)		;515f   ; aun no ha salido ninguna cifra
	or a			;5162
	jr z,pinta_bcd_cifra_2		;5163
	ld a,020h		;5165
	jr pinta_bcd_siguiente		;5167
pinta_bcd_cifra_2:
	add a,030h		;5169
	ex af,af'			;516b
	xor a			;516c
	ld (0e32bh),a		;516d   ; aun no ha salido ninguna cifra, a cero
	ex af,af'			;5170
pinta_bcd_siguiente:
	out (c),a		;5171   ; la segunda cifra, a la pantalla
	dec hl			;5173   ; el byte de mas a la derecha
	dec b			;5174
	jp nz,pinta_bcd_byte		;5175
	ret			;5178
record_al_tope:		; Pasados los 999.999 el que se queda en el tope es el record; los puntos vuelven a empezar
	ld de,0e305h		;5179   ; el record
	ld hl,051ffh		;517c
	ld bc,00003h		;517f
	ldir		;5182
	ret			;5184
mira_record:
	ld de,0e302h		;5185   ; los puntos
	ld hl,0e305h		;5188   ; el record
	ld b,003h		;518b
	and a			;518d   ; compara de abajo arriba, arrastrando
mira_record_byte:
	ld a,(de)			;518e
	sbc a,(hl)			;518f
	inc hl			;5190
	inc de			;5191
	dec b			;5192
	jp nz,mira_record_byte		;5193
	ret c			;5196   ; no lo pasa
	ld hl,0e302h		;5197   ; los puntos son el record nuevo
	ld de,0e305h		;519a   ; el record
	ld bc,00003h		;519d
	ldir		;51a0
pinta_record:
	ld de,03806h		;51a2   ; fila 0, columna 6
	ld hl,0e307h		;51a5   ; el record, el byte alto
	jp pinta_bcd		;51a8
suma_puntos:		; C: la entrada de la tabla. En pantalla llevan un cero mas
	ld a,(0e32eh)		;51ab   ; se esta probando una escena
	or a			;51ae
	ret nz			;51af   ; probando una escena no se cuentan
	ld a,(0e303h)		;51b0   ; este valor no se usa
	ld a,c			;51b3
	add a,a			;51b4
	add a,c			;51b5   ; tres bytes por entrada
	ld c,a			;51b6
	ld b,000h		;51b7
	ld hl,051e1h		;51b9
	add hl,bc			;51bc   ; la cantidad
	ld de,0e302h		;51bd   ; los puntos
	ld a,(de)			;51c0
	add a,(hl)			;51c1   ; el byte bajo
	daa			;51c2   ; cuentas en decimal
	ld (de),a			;51c3
	inc de			;51c4
	inc hl			;51c5
	ld a,(de)			;51c6
	adc a,(hl)			;51c7   ; el de en medio, con lo que lleva
	daa			;51c8
	ld (de),a			;51c9
	inc de			;51ca
	inc hl			;51cb
	ld a,(de)			;51cc
	adc a,(hl)			;51cd
	daa			;51ce   ; y el alto
	push de			;51cf
	push af			;51d0
	call c,record_al_tope		;51d1   ; se ha pasado de 999.999
	pop af			;51d4
	pop de			;51d5
	ld (de),a			;51d6
	call mira_record		;51d7   ; es un record?
	call pinta_record		;51da   ; al marcador
	call pinta_puntos		;51dd
	ret			;51e0

; ----------------------------------------------------------------------
; DATOS tabla_puntos: Diez cantidades, la parte baja delante: 1, 2, 3, 4, 5,
;   100, 100, 1000, 1 y 80. Se usan la 0, 1, 2, 4 y 6
;   0x51e1..0x51ff  (30 bytes)
DATA_tabla_puntos:
	defb 001h,000h,000h	; 51e1
	defb 002h,000h,000h	; 51e4
	defb 003h,000h,000h	; 51e7
	defb 004h,000h,000h	; 51ea
	defb 005h,000h,000h	; 51ed
	defb 000h,001h,000h	; 51f0
	defb 000h,001h,000h	; 51f3
	defb 000h,010h,000h	; 51f6
	defb 001h,000h,000h	; 51f9
	defb 080h,000h,000h	; 51fc

; ----------------------------------------------------------------------
; DATOS tope_record: 999.999
;   0x51ff..0x5202  (3 bytes)
DATA_tope_record:
	defb 099h,099h,099h	; 51ff

; ======================================================================
; CODIGO 0x5202..0x54b9  (695 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LAS ESCENAS =====
; 80 bytes por escena: diez filas de dieciseis medias casillas, de las que se pintan quince. 0 vacio, 1 roca, 2 y 6 piedra, 3 hierba, 4 escalera, 5 pinchos, 7 casa de los enemigos, 8 a B puertas (arriba, abajo, izquierda y derecha), C Gojira, D roca con objeto. La que sobra en la primera fila dice que objeto es
; ----------------------------------------------------------------------
monta_escena:
	ld hl,0e180h		;5202   ; las diez rocas
	ld de,0e181h		;5205   ; la segunda ficha de roca, para borrarlas todas
	ld (hl),000h		;5208   ; las diez fichas de rocas
	ld bc,00081h		;520a
	ldir		;520d
	ld iy,0e1f5h		;520f   ; se llenan de la ultima a la primera
	ld hl,0e33eh		;5213   ; las rocas que aun caben
	ld (hl),009h		;5216   ; nueve rocas como mucho
	inc hl			;5218
	ld (hl),002h		;5219   ; dos casas
	inc hl			;521b
	ld (hl),001h		;521c   ; un Gojira
	ld hl,0e34fh		;521e   ; falta poner la roca con objeto
	ld (hl),001h		;5221   ; y una roca con objeto
	ld hl,0e350h		;5223   ; donde esta la puerta de arriba
	ld de,0e351h		;5226   ; la puerta de arriba ya esta puesta
	ld (hl),0ffh		;5229   ; FF: esa puerta no esta
	ld bc,00007h		;522b   ; las cuatro
	ldir		;522e
	call datos_de_escena		;5230   ; donde estan los datos
	ex af,af'			;5233
	ld a,001h		;5234   ; marca de primera fila
	ex af,af'			;5236
	ld hl,03861h		;5237   ; fila 3 de la pantalla, columna 1
	ld b,00ah		;523a   ; diez filas
monta_fila:
	push bc			;523c
	ld b,007h		;523d   ; siete parejas de casillas, y una suelta
monta_pareja:
	push bc			;523f
	ld a,(0e365h)		;5240   ; las del editor estan en la VRAM
	or a			;5243
	jr nz,monta_de_vram		;5244
	ld a,(de)			;5246
	jr monta_izquierda		;5247
monta_de_vram:
	ex de,hl			;5249
	call lee_vram		;524a
	ex de,hl			;524d
monta_izquierda:
	and 0f0h		;524e   ; la casilla de la izquierda
	push hl			;5250
	push af			;5251
	ld a,(0e32eh)		;5252   ; se esta probando una escena
	or a			;5255   ; en el editor se pinta todo tal cual
	jr nz,monta_izquierda_pinta		;5256
	pop af			;5258
	push af			;5259
	cp 0c0h		;525a   ; Gojira
	jp z,apunta_gojira_izquierda		;525c
	cp 070h		;525f   ; casa
	call z,apunta_casa		;5261
	cp 010h		;5264   ; roca
	call z,apunta_roca		;5266
	cp 0d0h		;5269   ; roca con objeto
	call z,roca_especial_izquierda		;526b
	and 0c0h		;526e
	cp 080h		;5270   ; puerta: se apunta y no se pinta
	call z,puerta_izquierda		;5272
monta_izquierda_pinta:
	pop af			;5275
	cp 0e0h		;5276   ; E y F no son nada
	jr c,monta_izquierda_ya		;5278
	xor a			;527a
monta_izquierda_ya:
	pop hl			;527b   ; a 0 lo que no se pinta
	srl a		;527c
	srl a		;527e   ; cuatro letras por casilla
	push de			;5280
	push hl			;5281
	call pinta_casilla		;5282   ; las cuatro letras de la casilla
	pop hl			;5285
	pop de			;5286
	inc hl			;5287   ; la casilla de al lado, dos letras mas alla
	inc hl			;5288
	ld a,(0e365h)		;5289   ; las escenas son las del editor
	or a			;528c
	jr nz,monta_de_vram_2		;528d
	ld a,(de)			;528f   ; el mismo byte: ahora interesa su otra mitad
	jr monta_derecha		;5290
monta_de_vram_2:
	ex de,hl			;5292
	call lee_vram		;5293
	ex de,hl			;5296
monta_derecha:
	and 00fh		;5297   ; la casilla de la derecha
	push hl			;5299
	push af			;529a
	ld a,(0e32eh)		;529b   ; se esta probando una escena
	or a			;529e
	jr nz,monta_derecha_pinta		;529f
	pop af			;52a1
	push af			;52a2
	cp 00ch		;52a3   ; Gojira
	jp z,apunta_gojira_derecha		;52a5
	cp 007h		;52a8   ; casa
	call z,apunta_casa		;52aa
	cp 001h		;52ad   ; roca
	call z,apunta_roca		;52af
	cp 00dh		;52b2   ; roca con objeto
	call z,roca_especial_derecha		;52b4
	and 00ch		;52b7
	cp 008h		;52b9   ; puerta
	call z,puerta_derecha		;52bb
monta_derecha_pinta:
	pop af			;52be
	cp 00eh		;52bf
	jr c,monta_derecha_ya		;52c1
	xor a			;52c3
monta_derecha_ya:
	pop hl			;52c4
	push de			;52c5
	push hl			;52c6
	sla a		;52c7   ; cuatro letras por casilla
	sla a		;52c9
	call pinta_casilla		;52cb   ; se pinta
	pop hl			;52ce
	pop de			;52cf
	inc de			;52d0   ; el byte siguiente
	inc hl			;52d1   ; y la casilla siguiente
	inc hl			;52d2
	pop bc			;52d3
	dec b			;52d4
	jp nz,monta_pareja		;52d5   ; otra pareja
	ld a,(0e365h)		;52d8   ; la columna quince
	or a			;52db
	jr nz,monta_de_vram_3		;52dc
	ld a,(de)			;52de
	jr monta_ultima		;52df
monta_de_vram_3:
	ex de,hl			;52e1
	call lee_vram		;52e2
	ex de,hl			;52e5
monta_ultima:
	ex af,af'			;52e6
	or a			;52e7   ; solo en la primera fila
	jr z,monta_ultima_otra		;52e8
	xor a			;52ea
	ex af,af'			;52eb
	ld b,a			;52ec
	and 007h		;52ed   ; los tres bits de abajo: el objeto de la escena
	ld (0e34eh),a		;52ef   ; el objeto de la escena
	ld a,b			;52f2
	jr monta_ultima_casilla		;52f3
monta_ultima_otra:
	ex af,af'			;52f5
monta_ultima_casilla:
	and 0f0h		;52f6
	push hl			;52f8
	push af			;52f9
	ld a,(0e32eh)		;52fa   ; se esta probando una escena
	or a			;52fd
	jr nz,monta_ultima_pinta		;52fe
	pop af			;5300
	push af			;5301
	cp 0c0h		;5302   ; Gojira
	jp z,apunta_gojira_ultima		;5304
	cp 070h		;5307   ; casa
	call z,apunta_casa		;5309
	cp 010h		;530c   ; roca
	call z,apunta_roca		;530e
	cp 0d0h		;5311   ; roca con objeto
	call z,roca_especial_izquierda		;5313
	and 0c0h		;5316
	cp 080h		;5318
	call z,puerta_izquierda		;531a
monta_ultima_pinta:
	pop af			;531d
	cp 0e0h		;531e
	jr c,monta_ultima_ya		;5320
	xor a			;5322
monta_ultima_ya:
	pop hl			;5323
	srl a		;5324
	srl a		;5326
	push de			;5328
	push hl			;5329
	call pinta_casilla		;532a
	pop hl			;532d
	pop de			;532e
	inc de			;532f
	ld bc,00024h		;5330   ; la fila de casillas siguiente
	add hl,bc			;5333
	pop bc			;5334
	dec b			;5335
	jp nz,monta_fila		;5336
	call dibujo_del_objeto		;5339   ; el dibujo del objeto que toca, en su sitio
	ret			;533c
apunta_gojira_izquierda:
	exx			;533d
	ld hl,monta_izquierda_ya		;533e   ; por donde seguir
	jr apunta_gojira		;5341
apunta_gojira_derecha:
	exx			;5343
	ld hl,monta_derecha_ya		;5344
	jr apunta_gojira		;5347
apunta_gojira_ultima:
	exx			;5349
	ld hl,monta_ultima_ya		;534a
apunta_gojira:
	pop af			;534d
	ld a,(0e340h)		;534e   ; falta poner a Gojira
	or a			;5351   ; ya hay uno: este se borra
	jr z,apunta_gojira_no		;5352
	xor a			;5354
	ld (0e340h),a		;5355   ; falta poner a Gojira, a cero
	push hl			;5358
	call pantalla_a_puntos		;5359
	ld hl,0e338h		;535c   ; su X y su Y
	ld (hl),b			;535f
	inc hl			;5360
	ld (hl),c			;5361
	exx			;5362
	xor a			;5363
	ret			;5364
apunta_gojira_no:
	push hl			;5365
	exx			;5366
	xor a			;5367
	ret			;5368
apunta_casa:		; Las dos primeras; las demas se borran
	ld a,(0e33fh)		;5369   ; las casas que faltan por poner
	or a			;536c
	jr z,borra_casilla		;536d
	dec a			;536f
	ld (0e33fh),a		;5370   ; las casas que faltan por poner
	exx			;5373
	call pantalla_a_puntos		;5374   ; su sitio en puntos
	ld a,(0e33fh)		;5377   ; las casas que faltan por poner
	sla a		;537a
	ld e,a			;537c
	ld d,000h		;537d
	ld hl,0e33ah		;537f   ; dos bytes por casa
	add hl,de			;5382
	ld (hl),b			;5383
	inc hl			;5384
	ld (hl),c			;5385
	exx			;5386
	xor a			;5387
	ret			;5388
borra_casilla:		; Cambia por un 0 la casilla que guardo en la pila quien ha llamado
	pop hl			;5389   ; la direccion de vuelta
	pop af			;538a   ; la casilla
	xor a			;538b   ; vacia
	push af			;538c
	push hl			;538d
	ret			;538e
roca_especial_derecha:		; La de la mitad baja: se pinta como una roca cualquiera
	exx			;538f
	pop hl			;5390
	pop af			;5391
	and 0f0h		;5392
	or 001h		;5394   ; 1: una roca normal
	push af			;5396
	push hl			;5397
	exx			;5398
	jr roca_especial		;5399
roca_especial_izquierda:
	exx			;539b
	pop hl			;539c
	pop af			;539d
	and 00fh		;539e
	or 010h		;53a0   ; lo mismo en la mitad alta
	push af			;53a2
	push hl			;53a3
	exx			;53a4
roca_especial:
	ld a,(0e34fh)		;53a5   ; falta poner la roca con objeto
	or a			;53a8   ; solo la primera
	jr z,borra_casilla		;53a9
	dec a			;53ab
	ld (0e34fh),a		;53ac   ; falta poner la roca con objeto
	call estrena_roca		;53af
	ld (iy+012h),00eh		;53b2   ; tipo E: roca con objeto
	ret			;53b6
puerta_izquierda:
	exx			;53b7
	pop hl			;53b8   ; la vuelta y la casilla que hay en la pila
	pop af			;53b9   ; A = la casilla
	push af			;53ba   ; y otra vez como estaban
	push hl			;53bb
	exx			;53bc
	srl a		;53bd   ; los cuatro bits altos, abajo
	srl a		;53bf
	srl a		;53c1
	srl a		;53c3
	jr apunta_puerta		;53c5
puerta_derecha:
	exx			;53c7
	pop hl			;53c8   ; lo mismo, sin tener que bajar nada
	pop af			;53c9
	push af			;53ca
	push hl			;53cb
	exx			;53cc
apunta_puerta:		; Solo vale la primera de cada clase, y queda escondida
	and 003h		;53cd
	jr nz,apunta_puerta_abajo		;53cf   ; no es la de arriba
	ld a,(0e351h)		;53d1   ; la puerta de arriba ya esta puesta
	inc a			;53d4   ; FF: todavia no hay ninguna
	jr nz,borra_casilla		;53d5
	ld (0e350h),hl		;53d7   ; donde esta la puerta de arriba
	jr borra_casilla		;53da
apunta_puerta_abajo:
	dec a			;53dc
	jr nz,apunta_puerta_izquierda		;53dd
	ld a,(0e353h)		;53df   ; la de abajo ya esta puesta
	inc a			;53e2
	jr nz,borra_casilla		;53e3
	ld (0e352h),hl		;53e5   ; donde esta la de abajo
	jr borra_casilla		;53e8
apunta_puerta_izquierda:
	dec a			;53ea
	jr nz,apunta_puerta_derecha		;53eb
	ld a,(0e355h)		;53ed   ; la de la izquierda ya esta puesta
	inc a			;53f0
	jr nz,borra_casilla		;53f1
	ld (0e354h),hl		;53f3   ; donde esta la de la izquierda
	jr borra_casilla		;53f6
apunta_puerta_derecha:
	ld a,(0e357h)		;53f8   ; la de la derecha ya esta puesta
	inc a			;53fb
	jr nz,borra_casilla		;53fc
	ld (0e356h),hl		;53fe   ; donde esta la de la derecha
	jr borra_casilla		;5401
apunta_roca:
	ld a,(0e33eh)		;5403   ; las rocas que aun caben
	or a			;5406
	jp z,borra_casilla		;5407   ; de la decima en adelante, se borran
	dec a			;540a
	ld (0e33eh),a		;540b   ; las rocas que aun caben
estrena_roca:
	ld (iy+009h),l		;540e   ; su sitio en la pantalla
	ld (iy+00ah),h		;5411   ; la parte alta de ese sitio
	exx			;5414
	call pantalla_a_puntos		;5415   ; y en puntos, para el sprite
	ld (iy+001h),b		;5418   ; su X
	ld (iy+000h),c		;541b   ; su Y
	ld (iy+005h),007h		;541e   ; tipo 7: roca
	xor a			;5422
	ld (iy+006h),a		;5423   ; lo que tiene que hacer
	ld (iy+004h),a		;5426   ; el estado
	set 4,(iy+004h)		;5429   ; que mire enseguida si tiene suelo
	ld (iy+002h),0d8h		;542d   ; el dibujo de la roca
	ld (iy+003h),00eh		;5431   ; gris
	ld bc,0fff3h		;5435   ; la ficha anterior
	add iy,bc		;5438
	exx			;543a
	ret			;543b
pantalla_a_puntos:		; De la direccion en la pantalla a X (B) e Y (C)
	exx			;543c
	push hl			;543d
	exx			;543e
	pop hl			;543f
	ld bc,03800h		;5440   ; la pantalla
	xor a			;5443
	sbc hl,bc		;5444
	ld de,00020h		;5446
	add hl,de			;5449
	ld c,000h		;544a
a_puntos_fila:
	xor a			;544c
	sbc hl,de		;544d
	or h			;544f
	jr nz,a_puntos_siguiente		;5450   ; no es esta fila
	ld a,01fh		;5452   ; la fila tiene 32
	cp l			;5454
	jr c,a_puntos_siguiente		;5455
	ld b,l			;5457
	sla b		;5458   ; por ocho
	sla c		;545a
	sla b		;545c
	sla c		;545e
	sla b		;5460
	sla c		;5462
	ret			;5464
a_puntos_siguiente:
	inc c			;5465
	jr a_puntos_fila		;5466
pinta_casilla:		; A: cuatro veces el numero de la casilla. Cuatro letras seguidas en HL: arriba izquierda, abajo izquierda, arriba derecha, abajo derecha
	add a,060h		;5468   ; las casillas empiezan en la letra 60
	ld b,a			;546a
	call escribe_vram		;546b
	inc b			;546e
	inc b			;546f
	inc hl			;5470
	ld a,b			;5471
	call escribe_vram		;5472
	dec b			;5475
	dec hl			;5476
	ld de,00020h		;5477   ; la fila de abajo
	add hl,de			;547a
	ld a,b			;547b
	call escribe_vram		;547c
	inc b			;547f
	inc b			;5480
	inc hl			;5481
	ld a,b			;5482
	call escribe_vram		;5483
	ret			;5486
datos_de_escena:		; DE = donde estan los 80 bytes de la escena E30A
	ld a,(0e30ah)		;5487   ; la escena
	ld b,a			;548a
	ld a,(0e365h)		;548b   ; las escenas son las del editor
	or a			;548e   ; las del editor, en la VRAM
	ld a,b			;548f
	jr nz,datos_en_vram		;5490
	ld hl,0afb0h		;5492   ; 80 bytes antes de la primera, que esta en B000
	jr datos_suma		;5495
datos_en_vram:		; Seis tramos de nueve escenas
	ld bc,00000h		;5497
datos_en_vram_tramo:
	cp 009h		;549a   ; nueve por tramo
	jr c,datos_en_vram_ya		;549c
	inc c			;549e
	sub 009h		;549f
	jr datos_en_vram_tramo		;54a1
datos_en_vram_ya:
	sla c		;54a3   ; dos bytes por tramo
	ld hl,054b9h		;54a5
	add hl,bc			;54a8
	ld e,(hl)			;54a9   ; donde empieza el suyo
	inc hl			;54aa
	ld d,(hl)			;54ab
	ex de,hl			;54ac   ; HL, el tramo; en A queda la escena dentro de el
datos_suma:
	ld de,00050h		;54ad   ; 80 bytes cada una
	ld b,a			;54b0
	inc b			;54b1
datos_suma_otra:
	add hl,de			;54b2
	dec b			;54b3
	jp nz,datos_suma_otra		;54b4
	ex de,hl			;54b7
	ret			;54b8

; ----------------------------------------------------------------------
; DATOS tramos_vram: 80 bytes antes de cada hueco: 0500, 0D00, 1500, 2500,
;   2D00 y 3500
;   0x54b9..0x54c5  (12 bytes)
DATA_tramos_vram:
	defw 004b0h,00cb0h,014b0h	; 54b9
	defw 024b0h,02cb0h,034b0h	; 54bf

; ======================================================================
; CODIGO 0x54c5..0x54f7  (50 bytes)
; ======================================================================


prepara_escena:
	call apaga_pantalla		;54c5   ; a oscuras mientras se pinta
	call borra_campo_menos_ultima		;54c8
	call pinta_vidas		;54cb   ; vidas en el marcador
	call quita_moviles		;54ce
	call esconde_sprites		;54d1   ; ningun sprite a la vista
	call borra_variables		;54d4   ; todas las fichas libres
	xor a			;54d7
	ld (0e342h),a		;54d8   ; una marca que nadie mira, a cero
	ld hl,054f7h		;54db   ; el reparto de siempre
	call reparte_tipos		;54de
	ret			;54e1
reparte_tipos:
	ld b,010h		;54e2   ; 16: cuatro de mas. Lee los primeros bytes de la rutina siguiente y los escribe donde van las rocas, que se borran luego
	ld ix,0e001h		;54e4   ; la ficha de Gojira
	ld de,00020h		;54e8
reparte_un_tipo:
	ld a,(hl)			;54eb   ; el tipo de esta ficha
	ld (ix+005h),a		;54ec   ; en +5
	inc hl			;54ef
	add ix,de		;54f0   ; la ficha siguiente
	dec b			;54f2
	jp nz,reparte_un_tipo		;54f3
	ret			;54f6

; ----------------------------------------------------------------------
; DATOS reparto: Los tipos de las doce fichas: Gojira y su golpe, enemigos 4 y
;   6 con el suyo, 8, 9 y D; las tres ultimas, para el grande
;   0x54f7..0x5503  (12 bytes)
DATA_reparto:
	defb 001h,002h,004h,002h,006h,002h,008h,009h,00dh,000h,000h,000h	; 54f7  ............

; ======================================================================
; CODIGO 0x5503..0x55c0  (189 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS CHOQUES =====
; ----------------------------------------------------------------------
choques:		; Gojira y su golpe contra las diez fichas restantes
	ld ix,0e001h		;5503   ; la ficha de Gojira
	ld b,002h		;5507   ; las dos primeras
choques_uno:
	bit 7,(ix+004h)		;5509   ; el estado
	jr z,choques_uno_siguiente		;550d
	push bc			;550f
	ld iy,0e041h		;5510   ; la tercera ficha
	ld de,00020h		;5514
	ld b,00ah		;5517   ; diez
choques_otro:
	push bc			;5519
	ld a,(iy+005h)		;551a   ; el tipo
	cp 00bh		;551d   ; un estallido no choca
	jr z,choques_siguiente		;551f
	cp 005h		;5521   ; ni el que ya va lanzado
	jr z,choques_siguiente		;5523
	bit 7,(iy+004h)		;5525   ; el estado
	jr z,choques_siguiente		;5529
	exx			;552b
	call se_tocan		;552c
	call c,choque		;552f
	exx			;5532
choques_siguiente:
	add iy,de		;5533
	pop bc			;5535
	dec b			;5536
	jp nz,choques_otro		;5537
	pop bc			;553a
choques_uno_siguiente:
	add ix,de		;553b
	dec b			;553d
	jp nz,choques_uno		;553e
	ret			;5541
choque:		; Cada uno pasa al tipo que le toca por haber chocado
	ld c,(ix+005h)		;5542   ; el tipo
	ld b,000h		;5545
	ld hl,056b0h		;5547   ; en que se convierte
	add hl,bc			;554a
	ld a,(hl)			;554b
	ld (ix+005h),a		;554c   ; el tipo
	ld c,(iy+005h)		;554f
	ld hl,056b0h		;5552
	add hl,bc			;5555
	ld a,(hl)			;5556
	ld (iy+005h),a		;5557   ; el tipo
	ret			;555a
se_tocan:		; IX e IY, con lo que mide cada dibujo. Acarreo: si
	ld hl,05638h		;555b   ; primero, de alto
	ld a,(ix+002h)		;555e   ; el dibujo
	srl a		;5561   ; dos bytes por dibujo, y los dibujos van de cuatro en cuatro
	ld c,a			;5563
	ld b,000h		;5564
	add hl,bc			;5566
	ld a,(hl)			;5567
	add a,(ix+000h)		;5568   ; su Y
	ld d,a			;556b   ; D: donde empieza
	inc hl			;556c
	add a,(hl)			;556d
	ld e,a			;556e   ; E: donde acaba
	ld hl,05638h		;556f   ; y lo mismo con el otro
	ld a,(iy+002h)		;5572   ; el dibujo
	srl a		;5575
	ld c,a			;5577
	ld b,000h		;5578
	add hl,bc			;557a
	ld a,(hl)			;557b
	add a,(iy+000h)		;557c   ; su Y
	ld b,a			;557f   ; B: donde empieza
	inc hl			;5580
	add a,(hl)			;5581
	ld c,a			;5582   ; C: donde acaba
	call se_pisan		;5583   ; se pisan de alto?
	ret nc			;5586   ; ni siquiera estan a la misma altura
	ld hl,055c0h		;5587   ; y ahora de ancho
	ld a,(ix+002h)		;558a   ; el dibujo
	srl a		;558d
	ld c,a			;558f
	ld b,000h		;5590
	add hl,bc			;5592
	ld a,(hl)			;5593
	add a,(ix+001h)		;5594   ; lo mismo, con la X
	ld d,a			;5597   ; donde empieza
	inc hl			;5598
	add a,(hl)			;5599
	ld e,a			;559a   ; donde acaba
	ld hl,055c0h		;559b
	ld a,(iy+002h)		;559e   ; el dibujo
	srl a		;55a1
	ld c,a			;55a3
	ld b,000h		;55a4
	add hl,bc			;55a6
	ld a,(hl)			;55a7
	add a,(iy+001h)		;55a8   ; su X
	ld b,a			;55ab   ; donde empieza el otro
	inc hl			;55ac
	add a,(hl)			;55ad
	ld c,a			;55ae   ; donde acaba
	call se_pisan		;55af   ; se cruzan?
	ret			;55b2
se_pisan:		; Dos tramos, D a E y B a C
	ld a,b			;55b3
	cp d			;55b4   ; el que empieza antes, delante
	jp c,se_pisan_ya		;55b5
	ld b,d			;55b8
	ld d,a			;55b9
	ld a,c			;55ba
	ld c,e			;55bb
	ld e,a			;55bc
se_pisan_ya:
	ld a,d			;55bd   ; acarreo si el segundo empieza antes de que acabe el primero
	cp c			;55be
	ret			;55bf

; ----------------------------------------------------------------------
; DATOS anchos: Desde que punto y cuantos ocupa de ancho cada dibujo. Todos
;   enteros menos el punio (20 y 24)
;   0x55c0..0x5638  (120 bytes)
DATA_anchos:
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 55c0  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 55c8  ........
	defb 005h,00ah,000h,00bh,000h,00fh,000h,00fh	; 55d0  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 55d8  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 55e0  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 55e8  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 55f0  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 55f8  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 5600  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 5608  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 5610  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 5618  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 5620  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 5628  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 5630  ........

; ----------------------------------------------------------------------
; DATOS altos: Lo mismo, de alto
;   0x5638..0x56b0  (120 bytes)
DATA_altos:
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 5638  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 5640  ........
	defb 000h,00bh,000h,00bh,000h,00fh,000h,00fh	; 5648  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 5650  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 5658  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 5660  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 5668  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 5670  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 5678  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 5680  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 5688  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 5690  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 5698  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 56a0  ........
	defb 000h,00fh,000h,00fh,000h,00fh,000h,00fh	; 56a8  ........

; ----------------------------------------------------------------------
; DATOS tras_un_choque: Tipo que le queda a cada uno al chocar con Gojira o
;   con su golpe: Gojira pasa a 3, los enemigos a 5 (lanzados) y el 8 a C
;   (solo empujado)
;   0x56b0..0x56c4  (20 bytes)
DATA_tras_un_choque:
	defb 000h,003h,002h,003h,005h,005h,005h,007h,00ch,005h	; 56b0  ..........
	defb 00ah,00bh,00ch,005h,00eh,00fh,011h,011h,012h,013h	; 56ba  ..........

; ----------------------------------------------------------------------
; DATOS tras_una_roca: Tipo que le queda al que pilla una roca: B, estallido,
;   Gojira y todos los enemigos menos los que ya van lanzados
;   0x56c4..0x56d8  (20 bytes)
DATA_tras_una_roca:
	defb 000h,00bh,002h,003h,00bh,005h,00bh,007h,00bh,00bh	; 56c4  ..........
	defb 00ah,00bh,00bh,00bh,00eh,00fh,011h,011h,012h,013h	; 56ce  ..........

; ======================================================================
; CODIGO 0x56d8..0x58aa  (466 bytes)
; ======================================================================


choques_rocas:		; Cada roca en marcha contra las nueve primeras fichas: el grande se libra
	ld ix,0e180h		;56d8   ; las diez rocas
	ld b,00ah		;56dc
choques_roca:
	push bc			;56de
	bit 7,(ix+004h)		;56df   ; la que esta quieta es fondo y no aplasta
	jr z,choques_roca_ultima		;56e3
	ld a,(ix+005h)		;56e5   ; el tipo
	cp 007h		;56e8   ; roca
	jr z,choques_roca_si		;56ea
	cp 00eh		;56ec   ; roca con objeto
	jr z,choques_roca_si		;56ee
	jr choques_roca_ultima		;56f0
choques_roca_si:
	ld iy,0e001h		;56f2   ; la ficha de Gojira
	ld de,00020h		;56f6
	ld b,009h		;56f9
choques_roca_otro:
	push bc			;56fb
	bit 7,(iy+004h)		;56fc   ; el estado
	jr z,choques_roca_siguiente		;5700
	ld a,(iy+005h)		;5702   ; el tipo
	cp 00bh		;5705   ; ese ya estalla
	jr z,choques_roca_siguiente		;5707
	exx			;5709
	call roca_toca		;570a
	exx			;570d
	call c,aplasta		;570e
choques_roca_siguiente:
	pop bc			;5711
	add iy,de		;5712
	dec b			;5714
	jp nz,choques_roca_otro		;5715
choques_roca_ultima:
	pop bc			;5718   ; las rocas que faltan
	ld de,0000dh		;5719
	add ix,de		;571c   ; 13 bytes por ficha
	dec b			;571e
	jp nz,choques_roca		;571f
	ret			;5722
aplasta:
	ld c,(iy+005h)		;5723   ; el tipo
	ld b,000h		;5726
	ld hl,056c4h		;5728
	add hl,bc			;572b
	ld a,(hl)			;572c
	ld (iy+005h),a		;572d   ; el tipo
	cp 00bh		;5730   ; no es de los que estallan
	ret nz			;5732
	ld a,001h		;5733   ; era Gojira?
	cp c			;5735
	jr z,aplasta_a_gojira		;5736
	ld (iy+006h),000h		;5738   ; lo que tiene que hacer
	ld (iy+013h),004h		;573c   ; cuatro vueltas por dibujo del estallido
	ld (iy+002h),0e4h		;5740   ; el primer dibujo del estallido
	ld (iy+003h),008h		;5744   ; el color
	res 0,(iy+004h)		;5748
	ld a,00dh		;574c   ; el ruido
	call suena		;574e
	ld c,002h		;5751   ; 30 puntos
	call suma_puntos		;5753   ; a la cuenta
	ret			;5756
aplasta_a_gojira:
	push ix		;5757
	ld ix,0e001h		;5759   ; la ficha de Gojira
	call pierde_vida		;575d   ; una vida menos
	ld (ix+003h),008h		;5760   ; el color
	pop ix		;5764
	ret			;5766
roca_toca:
	ld hl,05638h		;5767
	ld a,(iy+002h)		;576a   ; el dibujo
	srl a		;576d
	ld c,a			;576f   ; el alto del dibujo que haya alcanzado
	ld b,000h		;5770
	add hl,bc			;5772
	ld a,(hl)			;5773
	add a,(iy+000h)		;5774   ; su Y
	ld b,a			;5777   ; donde empieza
	inc hl			;5778
	add a,(hl)			;5779
	ld c,a			;577a   ; donde acaba
	xor a			;577b
	add a,(ix+000h)		;577c   ; su Y
	ld d,a			;577f
	add a,00fh		;5780   ; la roca es un cuadrado entero de 16
	ld e,a			;5782
	call se_pisan		;5783   ; se cruzan?
	ret nc			;5786   ; ni a la misma altura
	ld hl,055c0h		;5787
	ld a,(iy+002h)		;578a   ; el dibujo
	srl a		;578d
	ld c,a			;578f   ; y ahora el ancho
	ld b,000h		;5790
	add hl,bc			;5792
	ld a,(hl)			;5793
	add a,(iy+001h)		;5794   ; su X
	ld b,a			;5797
	inc hl			;5798
	add a,(hl)			;5799
	ld c,a			;579a
	xor a			;579b
	add a,(ix+001h)		;579c   ; su X
	ld d,a			;579f
	add a,00fh		;57a0
	ld e,a			;57a2
	call se_pisan		;57a3   ; acarreo: aplastado
	ret			;57a6

; ----------------------------------------------------------------------
; ===== EL GOLPE (tipo 2) =====
; Vale para el punio de Gojira y para el fogonazo de los enemigos 4 y 6: es la ficha que va detras de la suya, y lee sus datos con indices negativos
; ----------------------------------------------------------------------
golpe:
	ld b,(ix-010h)		;57a7   ; la cuenta del golpe, en la ficha de quien golpea
	ld a,b			;57aa
	and 07fh		;57ab   ; no esta golpeando
	jp nz,golpe_sigue		;57ad
golpe_fuera:
	res 7,(ix+004h)		;57b0
	ret			;57b4
golpe_sigue:
	ld a,(ix-01ch)		;57b5   ; quien golpea ya no esta
	bit 7,a		;57b8
	jr z,golpe_fuera		;57ba
	bit 5,a		;57bc   ; o va lanzado
	jr nz,golpe_fuera		;57be
	ld a,b			;57c0
	dec a			;57c1
	ld (ix-010h),a		;57c2   ; la cuenta del golpe
	set 7,(ix+004h)		;57c5
	ld b,(ix-01fh)		;57c9   ; la X de quien golpea
	ld a,(ix-018h)		;57cc   ; hacia donde mira
	bit 7,a		;57cf
	jp nz,golpe_izquierda		;57d1
	ld a,b			;57d4
	cp 0e0h		;57d5   ; no cabe en la pantalla
	jp nc,golpe_no_cabe		;57d7
	add a,010h		;57da   ; a su derecha
	ld b,024h		;57dc   ; el punio a la derecha
golpe_pon:
	ld (ix+001h),a		;57de   ; su X
	ld (ix+002h),b		;57e1   ; el dibujo
	ld a,(ix-01dh)		;57e4   ; del mismo color
	ld (ix+003h),a		;57e7   ; el color
	ld a,(ix-020h)		;57ea   ; la Y de quien golpea
	ld (ix+000h),a		;57ed   ; su Y
	ld (ix+006h),000h		;57f0   ; lo que tiene que hacer
	ld a,(ix-01bh)		;57f4   ; el tipo de quien golpea
	dec a			;57f7   ; los enemigos no mueven piedras: lo de debajo es solo para Gojira
	ret nz			;57f8
	ld h,(ix+000h)		;57f9   ; su Y
	ld a,(ix+001h)		;57fc   ; su X
	add a,003h		;57ff
	ld l,a			;5801
	call letras_de		;5802   ; lo que hay ahi
	ld c,000h		;5805   ; no es un objeto
	ld a,066h		;5807   ; que letra ha alcanzado, para saber donde empieza la casilla. 66: la roca, arriba a la derecha
	cp b			;5809
	jr z,golpe_66		;580a
	cp e			;580c
	jr z,golpe_66_abajo		;580d
	ld a,096h		;580f   ; 96: lo mismo, de un objeto
	cp b			;5811
	jr z,golpe_objeto_66		;5812
	cp e			;5814
	jr z,golpe_objeto_66_abajo		;5815
	ld a,067h		;5817   ; 67: abajo a la derecha
	cp b			;5819
	jr z,golpe_67		;581a
	ld a,097h		;581c
	cp b			;581e
	jr z,golpe_objeto_67		;581f
	ld a,064h		;5821   ; 64: arriba a la izquierda
	cp b			;5823
	jr z,golpe_a_la_casilla		;5824
	cp e			;5826
	jr z,golpe_64_abajo		;5827
	ld a,094h		;5829
	cp b			;582b
	jr z,golpe_objeto_64		;582c
	cp e			;582e
	jr z,golpe_objeto_64_abajo		;582f
	ld a,065h		;5831   ; 65: abajo a la izquierda
	cp b			;5833
	jr z,golpe_65		;5834
	cp e			;5836
	jr z,golpe_65_abajo		;5837
	ld a,095h		;5839
	cp b			;583b
	jr z,golpe_objeto_65		;583c
	cp e			;583e
	jr z,golpe_objeto_65_abajo		;583f
	ret			;5841
golpe_objeto_65:
	ld c,001h		;5842
golpe_65:
	ld de,0ffe0h		;5844   ; una fila mas arriba
	add hl,de			;5847
	jr golpe_a_la_casilla		;5848
golpe_objeto_66:
	ld c,001h		;584a
golpe_66:
	dec hl			;584c
	jr golpe_a_la_casilla		;584d
golpe_objeto_67:
	ld c,001h		;584f
golpe_67:
	ld de,0ffdfh		;5851   ; una fila mas arriba y una columna menos
	add hl,de			;5854
	jr golpe_a_la_casilla		;5855
golpe_objeto_64_abajo:
	ld c,001h		;5857
golpe_64_abajo:
	ld de,00021h		;5859
	add hl,de			;585c
	jr golpe_a_la_casilla		;585d
golpe_objeto_65_abajo:
	ld c,001h		;585f
golpe_65_abajo:
	inc hl			;5861
	jr golpe_a_la_casilla		;5862
golpe_objeto_66_abajo:
	ld c,001h		;5864
golpe_66_abajo:
	ld de,00020h		;5866
	add hl,de			;5869
	jr golpe_a_la_casilla		;586a
golpe_objeto_64:
	ld c,001h		;586c
golpe_a_la_casilla:		; HL es la esquina de la casilla; C, 1 si es un objeto
	ld a,080h		;586e   ; un golpe, una piedra: se acabo este
	ld (ix-010h),a		;5870   ; la cuenta del golpe
	push hl			;5873
	push bc			;5874
	call busca_roca		;5875   ; que roca es
	pop bc			;5878
	jp nc,golpe_avisa_encima		;5879   ; no es ninguna
	set 1,(iy+006h)		;587c   ; que la empuje
	ld a,(ix-018h)		;5880   ; hacia el mismo lado
	ld (iy+008h),a		;5883   ; lo que se mueve de lado
	xor a			;5886
	or c			;5887   ; es una roca, no un objeto
	jp z,golpe_avisa_encima		;5888
	push ix		;588b
	push iy		;588d
	pop ix		;588f
	call repone_fondo		;5891   ; borra el objeto de la pantalla
	ld (ix+005h),000h		;5894   ; y su ficha
	call quedan_rocas		;5898   ; por si era lo ultimo que quedaba
	ld c,006h		;589b   ; 1000 puntos
	call suma_puntos		;589d   ; a la cuenta
	ld a,(0e34eh)		;58a0   ; el objeto de la escena
	dec a			;58a3
	ld hl,058aah		;58a4   ; una rutina por objeto
	jp salta_a_tabla		;58a7

; ----------------------------------------------------------------------
; DATOS tabla_objetos: Lo que hace cada uno: reloj, corazon, bomba, llave,
;   fuego y MINIRA
;   0x58aa..0x58b6  (12 bytes)
DATA_tabla_objetos:
	defw 058b6h,058cbh,058d3h,058f7h,058ffh,05910h	; 58aa

; ======================================================================
; CODIGO 0x58b6..0x59ff  (329 bytes)
; ======================================================================


objeto_reloj:
	ld a,0ffh		;58b6   ; 255 vueltas, casi trece segundos: los enemigos no se mueven
	ld (0e361h),a		;58b8   ; el tiempo que queda con los enemigos parados
	ld a,(0e2bfh)		;58bb   ; las dos marcas del tictac
	or 006h		;58be   ; dos marcas que lee la partitura del tictac
	ld (0e2bfh),a		;58c0   ; las dos marcas del tictac
	ld a,011h		;58c3   ; el tictac
	call suena		;58c5
	jp objeto_hecho		;58c8
objeto_corazon:
	ld c,00ah		;58cb   ; diez puntos de energia
	call energia_suma		;58cd
	jp objeto_hecho		;58d0
objeto_bomba:
	ld b,00fh		;58d3   ; quince colores
bomba_destello:
	push bc			;58d5
	call espera_cuadro		;58d6   ; un cuadro
	pop bc			;58d9
	push bc			;58da
	ld c,007h		;58db   ; el registro 7: el color del borde y del fondo
	call 00047h		;58dd   ; BIOS WRTVDP - Writes data in the VDP-register
	pop bc			;58e0
	dec b			;58e1
	jp nz,bomba_destello		;58e2
	ld hl,0e055h		;58e5   ; los siete moviles que van detras de Gojira y su golpe
	ld de,00020h		;58e8
	ld b,007h		;58eb
bomba_condena:
	set 0,(hl)		;58ed   ; condenado: estalla en su proxima vuelta
	add hl,de			;58ef
	dec b			;58f0
	jp nz,bomba_condena		;58f1
	jp objeto_hecho		;58f4
objeto_llave:
	ld hl,0e301h		;58f7   ; lo que ha pasado: 0 puertas, 1 game over, 2 en una puerta, 3 otra escena, 5 final, 6 MINIRA
	set 0,(hl)		;58fa   ; las puertas salen aunque queden rocas
	jp objeto_hecho		;58fc
objeto_fuego:
	ld a,010h		;58ff   ; el golpe pasa a ser fuego
	ld (0e026h),a		;5901   ; el tipo del golpe: 2 punio, 10 fuego
	xor a			;5904
	ld (0e025h),a		;5905   ; el estado del golpe, a cero
	ld a,006h		;5908   ; seis disparos
	ld (0e362h),a		;590a   ; los disparos de fuego que quedan
	jp objeto_hecho		;590d
objeto_minira:		; Nada: el final ya ha empezado al abrirse la roca
	jp objeto_hecho		;5910
objeto_hecho:
	pop ix		;5913
golpe_avisa_encima:
	pop hl			;5915
	ld de,0ffc0h		;5916   ; la casilla de encima
	add hl,de			;5919
	call busca_roca		;591a   ; que roca es
	jr nc,golpe_quedan		;591d   ; no hay ninguna roca
	set 4,(iy+004h)		;591f   ; que mire si se ha quedado sin suelo
golpe_quedan:
	call quedan_rocas		;5923   ; quedan rocas?
	ret			;5926
borra_en_pantalla:
	xor a			;5927
	call pinta_casilla		;5928
	ret			;592b
golpe_izquierda:
	ld a,b			;592c
	cp 010h		;592d   ; no cabe
	jr c,golpe_no_cabe		;592f
	sub 010h		;5931
	ld b,020h		;5933   ; el punio a la izquierda
	jp golpe_pon		;5935
golpe_no_cabe:
	ld a,080h		;5938
	ld (ix-010h),a		;593a   ; la cuenta del golpe
	jp golpe_fuera		;593d
busca_roca:		; IY = la roca que esta en HL. Acarreo: la hay
	or a			;5940
	ld iy,0e180h		;5941   ; las diez rocas
	ld b,00ah		;5945
	ld de,0000dh		;5947
busca_roca_otra:
	ld a,(iy+005h)		;594a   ; el tipo
	or a			;594d
	jp z,busca_roca_siguiente		;594e   ; ficha libre
	ld a,(iy+009h)		;5951   ; donde esta en la pantalla
	cp l			;5954
	jp nz,busca_roca_siguiente		;5955   ; no es esta
	ld a,(iy+00ah)		;5958   ; la parte alta de ese sitio
	cp h			;595b
	jp nz,busca_roca_siguiente		;595c
	scf			;595f   ; encontrada
	ret			;5960
busca_roca_siguiente:
	add iy,de		;5961
	dec b			;5963
	jp nz,busca_roca_otra		;5964
	ret			;5967

; ----------------------------------------------------------------------
; ===== LOS ENEMIGOS =====
; Entran por una de las casas y vuelven a salir por ella cada vez que mueren. En la ROM no tienen nombre
; ----------------------------------------------------------------------
enemigo_4:		; Tipo 4, amarillo: persigue y lanza un fogonazo
	call bomba_o_reloj		;5968   ; la bomba o el reloj
	bit 7,(ix+004h)		;596b   ; el estado
	jr nz,enemigo_4_vuelta		;596f   ; ya ha salido
	call espera_turno		;5971
	ret nz			;5974   ; aun no le toca
	call elige_casa		;5975   ; por que casa
	ld hl,059ffh		;5978
	jp estrena_ficha		;597b
enemigo_4_vuelta:
	bit 6,(ix+004h)		;597e   ; cayendo no piensa
	jr nz,enemigo_4_sigue		;5982
	ld bc,05a06h		;5984   ; sus dibujos a la izquierda, a la derecha y de espaldas
	ld de,05a0ah		;5987
	ld hl,05a0eh		;598a
	call persigue		;598d
enemigo_4_sigue:
	call mira_caida		;5990   ; pisa algo?
	call mira_pinchos		;5993
	call dispara		;5996   ; lo tiene a tiro?
	ret			;5999

; ----------------------------------------------------------------------
; Tipo 5: un enemigo que acaba de chocar con Gojira. Si ha sido un golpe, sale lanzado hasta el borde
; ----------------------------------------------------------------------
lanzado:
	bit 7,(ix+004h)		;599a   ; el estado
	jr z,lanzado_no_esta		;599e
	bit 5,(ix+004h)		;59a0   ; ya va por el aire
	jr nz,lanzado_vuela		;59a4
	ld a,(0e311h)		;59a6   ; en esta vuelta Gojira ha perdido energia: lo ha tocado el
	or a			;59a9
	jr z,lanzado_mira_fuego		;59aa
	ld a,(0e026h)		;59ac   ; el tipo del golpe: 2 punio, 10 fuego
	cp 010h		;59af   ; con el fuego no se libra
	jr z,lanzado_nada		;59b1
	ld a,(0e025h)		;59b3   ; el estado del golpe
	bit 7,a		;59b6   ; si a la vez habia golpe, vale el golpe
	jr nz,lanzado_mira_fuego		;59b8
lanzado_nada:
	ld a,(ix+00dh)		;59ba   ; vuelve a lo suyo
	ld (ix+005h),a		;59bd   ; el tipo
	set 2,(ix+006h)		;59c0
	ret			;59c4
lanzado_mira_fuego:
	ld a,(0e026h)		;59c5   ; el tipo del golpe: 2 punio, 10 fuego
	cp 010h		;59c8
	jp nz,lanzado_empieza		;59ca
	call muere		;59cd   ; quemado: estalla
	ld (ix+003h),008h		;59d0   ; el color
	ret			;59d4
lanzado_empieza:
	ld a,008h		;59d5
	call suena		;59d7
	ld a,(0e009h)		;59da   ; hacia donde mira Gojira
	bit 7,a		;59dd
	jr z,lanzado_derecha		;59df
	ld a,0f9h		;59e1   ; siete puntos por vuelta
	jr lanzado_ya		;59e3
lanzado_derecha:
	ld a,007h		;59e5
lanzado_ya:
	ld (ix+008h),a		;59e7   ; lo que se mueve de lado
	set 5,(ix+004h)		;59ea
	ld c,000h		;59ee   ; 10 puntos
	call suma_puntos		;59f0   ; a la cuenta
lanzado_vuela:
	ld (ix+006h),003h		;59f3   ; de lado y en vertical a la vez, sin mirar paredes
	ret			;59f7
lanzado_no_esta:
	ld a,(ix+00dh)		;59f8   ; el tipo al que vuelve
	ld (ix+005h),a		;59fb   ; el tipo
	ret			;59fe

; ----------------------------------------------------------------------
; DATOS ficha_enemigo_4: Tipo, dibujo, color, pasos, cuadros por paso y tabla
;   0x59ff..0x5a06  (7 bytes)
DATA_ficha_enemigo_4:
	defb 004h,0a8h,00bh,002h,002h	; 59ff
	defw 05a06h	; 5a04  -> DATA_pasos_enemigo_4

; ----------------------------------------------------------------------
; DATOS pasos_enemigo_4: Izquierda, derecha y espaldas
;   0x5a06..0x5a12  (12 bytes)
DATA_pasos_enemigo_4:
	defb 0a8h,00bh,0ach,00bh	; 5a06
	defb 0b0h,00bh,0b4h,00bh	; 5a0a
	defb 0b8h,00bh,0bch,00bh	; 5a0e

; ======================================================================
; CODIGO 0x5a12..0x5ae7  (213 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Tipo C: el enemigo 8 despues de un golpe. No sale lanzado: retrocede ocho pasos
; ----------------------------------------------------------------------
empujado:
	ld a,(0e026h)		;5a12   ; el tipo del golpe: 2 punio, 10 fuego
	cp 010h		;5a15   ; el fuego si acaba con el
	jr nz,empujado_mira		;5a17
	ld a,(0e311h)		;5a19   ; a Gojira lo han tocado en esta vuelta
	or a			;5a1c
	jp nz,lanzado_nada		;5a1d
	call muere		;5a20
	ld (ix+003h),008h		;5a23   ; el color
	ret			;5a27
empujado_mira:
	call bomba_o_reloj		;5a28
	bit 0,(ix+004h)		;5a2b   ; ya esta retrocediendo
	jr nz,empujado_vuelta		;5a2f
	ld a,(ix+000h)		;5a31   ; su Y
	and 00fh		;5a34
	cp 008h		;5a36   ; solo si pisa una fila justa
	jr nz,empujado_nada		;5a38
	ld a,(0e311h)		;5a3a   ; a Gojira lo han tocado en esta vuelta
	or a			;5a3d
	jr z,empujado_empieza		;5a3e
	ld a,(0e025h)		;5a40   ; el estado del golpe
	bit 7,a		;5a43
	jr nz,empujado_empieza		;5a45
empujado_nada:
	ld a,(ix+00dh)		;5a47   ; el tipo al que vuelve
	ld (ix+005h),a		;5a4a   ; el tipo
	set 2,(ix+006h)		;5a4d
	ret			;5a51
empujado_empieza:
	ld a,008h		;5a52
	call suena		;5a54
	set 0,(ix+004h)		;5a57
	ld a,(0e009h)		;5a5b   ; hacia donde mira Gojira, y a su velocidad
	ld (ix+008h),a		;5a5e   ; lo que se mueve de lado
	ld (ix+013h),008h		;5a61   ; ocho vueltas
	ld a,(ix+001h)		;5a65   ; su X
	and 0feh		;5a68   ; la X, par
	ld (ix+001h),a		;5a6a   ; su X
empujado_vuelta:
	call mira_pasos		;5a6d   ; a donde hay paso
	ld hl,0e344h		;5a70
	ld a,(ix+008h)		;5a73   ; lo que se mueve de lado
	bit 7,a		;5a76
	jr nz,empujado_izquierda		;5a78
	bit 3,(hl)		;5a7a   ; hay sitio a la derecha
	jr nz,empujado_anda		;5a7c
empujado_para:
	ld (ix+006h),004h		;5a7e   ; lo que tiene que hacer
	res 0,(ix+004h)		;5a82
	jr empujado_nada		;5a86
empujado_izquierda:
	bit 2,(hl)		;5a88
	jr nz,empujado_anda		;5a8a
	jr empujado_para		;5a8c
empujado_anda:
	ld a,(ix+013h)		;5a8e   ; la cuenta que lleva
	or a			;5a91
	jr z,empujado_para		;5a92
	dec a			;5a94
	ld (ix+013h),a		;5a95   ; la cuenta que lleva
	ld (ix+006h),002h		;5a98   ; que se mueva de lado
	call mira_caida		;5a9c   ; y si se queda sin suelo, cae
	bit 6,(ix+004h)		;5a9f   ; el estado
	jr nz,empujado_nada		;5aa3
	ret			;5aa5
enemigo_6:		; Tipo 6, gris: igual que el 4, con tres dibujos al andar
	call bomba_o_reloj		;5aa6   ; la bomba o el reloj
	bit 7,(ix+004h)		;5aa9   ; el estado
	jr nz,enemigo_6_vuelta		;5aad
	call espera_turno		;5aaf   ; aun no le toca
	ret nz			;5ab2
	call elige_casa		;5ab3
	ld hl,05ae7h		;5ab6
	jp estrena_ficha		;5ab9
enemigo_6_vuelta:
	bit 6,(ix+004h)		;5abc   ; el estado
	jr nz,enemigo_6_sigue		;5ac0
	ld bc,05aeeh		;5ac2   ; sus dibujos a la izquierda, a la derecha y de espaldas
	ld de,05af4h		;5ac5
	ld hl,05afah		;5ac8
	call persigue		;5acb
enemigo_6_sigue:
	call mira_caida		;5ace   ; pisa algo?
	call mira_pinchos		;5ad1
	call dispara		;5ad4   ; lo tiene a tiro?
	bit 1,(ix+006h)		;5ad7   ; lo que tiene que hacer
	jr z,enemigo_6_trepa		;5adb
	ld (ix+00ch),003h		;5add   ; de lado son tres dibujos
	ret			;5ae1
enemigo_6_trepa:
	ld (ix+00ch),002h		;5ae2   ; y en la escalera, dos
	ret			;5ae6

; ----------------------------------------------------------------------
; DATOS ficha_enemigo_6: Tipo, dibujo, color, pasos, cuadros por paso y tabla
;   0x5ae7..0x5aee  (7 bytes)
DATA_ficha_enemigo_6:
	defb 006h,030h,00eh,002h,002h	; 5ae7
	defw 05aeeh	; 5aec  -> DATA_pasos_enemigo_6

; ----------------------------------------------------------------------
; DATOS pasos_enemigo_6: Izquierda, derecha y espaldas, de tres en tres
;   0x5aee..0x5b00  (18 bytes)
DATA_pasos_enemigo_6:
	defb 030h,00eh,040h,00eh,034h,00eh	; 5aee
	defb 038h,00eh,044h,00eh,03ch,00eh	; 5af4
	defb 048h,00eh,04ch,00eh,048h,00eh	; 5afa

; ======================================================================
; CODIGO 0x5b00..0x5b2f  (47 bytes)
; ======================================================================


enemigo_8:		; Tipo 8, azul: a golpes solo se le aparta
	call bomba_o_reloj		;5b00
	bit 7,(ix+004h)		;5b03   ; el estado
	jr nz,enemigo_8_vuelta		;5b07
	call espera_turno		;5b09   ; aun no le toca
	ret nz			;5b0c
	call elige_casa		;5b0d
	ld hl,05b2fh		;5b10
	jp estrena_ficha		;5b13
enemigo_8_vuelta:
	bit 6,(ix+004h)		;5b16   ; el estado
	jr nz,enemigo_8_sigue		;5b1a
	ld bc,05b36h		;5b1c   ; sus dibujos
	ld de,05b3ah		;5b1f
	ld hl,05b3eh		;5b22
	call persigue		;5b25
enemigo_8_sigue:
	call mira_caida		;5b28   ; pisa algo?
	call mira_pinchos		;5b2b
	ret			;5b2e

; ----------------------------------------------------------------------
; DATOS ficha_enemigo_8: Tipo, dibujo, color, pasos, cuadros por paso y tabla
;   0x5b2f..0x5b36  (7 bytes)
DATA_ficha_enemigo_8:
	defb 008h,0c0h,004h,002h,002h	; 5b2f
	defw 05b36h	; 5b34  -> DATA_pasos_enemigo_8

; ----------------------------------------------------------------------
; DATOS pasos_enemigo_8: Izquierda, derecha y espaldas
;   0x5b36..0x5b42  (12 bytes)
DATA_pasos_enemigo_8:
	defb 0c0h,004h,0c4h,004h	; 5b36
	defb 0c0h,004h,0c4h,004h	; 5b3a
	defb 0c8h,004h,0cch,004h	; 5b3e

; ======================================================================
; CODIGO 0x5b42..0x5bbd  (123 bytes)
; ======================================================================


enemigo_9:		; Tipo 9, amarillo: cuando esta a la altura de Gojira corre cuatro puntos por vuelta
	call bomba_o_reloj		;5b42
	bit 7,(ix+004h)		;5b45   ; el estado
	jr nz,enemigo_9_vuelta		;5b49
	call espera_turno		;5b4b
	ret nz			;5b4e
	call elige_casa		;5b4f
	ld hl,05bbdh		;5b52
	jp estrena_ficha		;5b55
enemigo_9_vuelta:
	bit 6,(ix+004h)		;5b58   ; el estado
	jr nz,enemigo_9_sigue		;5b5c
	ld bc,05bc4h		;5b5e
	ld de,05bc8h		;5b61
	ld hl,05bcch		;5b64
	call persigue		;5b67
enemigo_9_sigue:
	ld a,(0e001h)		;5b6a   ; la Y de Gojira
	ld b,(ix+000h)		;5b6d   ; su Y
	cp b			;5b70   ; no estan a la misma altura
	jr nz,enemigo_9_cae		;5b71
	ld a,(ix+001h)		;5b73   ; su X
	bit 0,a		;5b76   ; solo con la X par
	jr nz,enemigo_9_cae		;5b78
	ld a,(ix+008h)		;5b7a   ; lo que se mueve de lado
	bit 7,a		;5b7d   ; hacia la derecha
	jr z,enemigo_9_derecha		;5b7f
	ld a,(ix+001h)		;5b81   ; su X
	and 003h		;5b84   ; la X, a multiplo de cuatro, para no saltarse las columnas
	jr z,enemigo_9_corre_izquierda		;5b86
	ld a,(ix+001h)		;5b88   ; su X
	and 0fch		;5b8b
	ld (ix+001h),a		;5b8d   ; su X
	res 1,(ix+006h)		;5b90
	jr enemigo_9_cae		;5b94
enemigo_9_corre_izquierda:
	sub 004h		;5b96   ; -4
	jr enemigo_9_corre		;5b98
enemigo_9_derecha:
	ld a,(ix+001h)		;5b9a   ; su X
	and 003h		;5b9d
	jr z,enemigo_9_corre_derecha		;5b9f
	ld a,(ix+001h)		;5ba1   ; su X
	and 0fch		;5ba4
	add a,004h		;5ba6
	ld (ix+001h),a		;5ba8   ; su X
	res 1,(ix+006h)		;5bab
	jr enemigo_9_cae		;5baf
enemigo_9_corre_derecha:
	add a,004h		;5bb1
enemigo_9_corre:
	ld (ix+008h),a		;5bb3   ; lo que se mueve de lado
enemigo_9_cae:
	call mira_caida		;5bb6   ; pisa algo?
	call mira_pinchos		;5bb9
	ret			;5bbc

; ----------------------------------------------------------------------
; DATOS ficha_enemigo_9: Tipo, dibujo, color, pasos, cuadros por paso y tabla
;   0x5bbd..0x5bc4  (7 bytes)
DATA_ficha_enemigo_9:
	defb 009h,088h,00bh,002h,003h	; 5bbd
	defw 05bc4h	; 5bc2  -> DATA_pasos_enemigo_9

; ----------------------------------------------------------------------
; DATOS pasos_enemigo_9: Izquierda, derecha y espaldas
;   0x5bc4..0x5bd0  (12 bytes)
DATA_pasos_enemigo_9:
	defb 088h,00bh,08ch,00bh	; 5bc4
	defb 090h,00bh,094h,00bh	; 5bc8
	defb 0d0h,00bh,0d4h,00bh	; 5bcc

; ======================================================================
; CODIGO 0x5bd0..0x5dd2  (514 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; A donde va un enemigo: se acerca a Gojira de lado si puede, y si no, por la escalera
; ----------------------------------------------------------------------
persigue:		; BC, DE y HL: sus dibujos a la izquierda, a la derecha y de espaldas
	ld (0e345h),bc		;5bd0   ; los dibujos hacia la izquierda
	ld (0e347h),de		;5bd4   ; los dibujos hacia la derecha
	ld (0e349h),hl		;5bd8   ; los dibujos de espaldas
	call mira_pasos		;5bdb   ; a que lados hay paso
	ld hl,0e344h		;5bde
	ld a,(ix+000h)		;5be1   ; su Y
	and 00fh		;5be4   ; de lado solo se decide con los pies en una fila justa
	jr z,persigue_de_lado		;5be6
	cp 008h		;5be8
	jr nz,persigue_escalera		;5bea
persigue_de_lado:
	bit 3,(ix+011h)		;5bec   ; acaba de girar por no poder: que no se arrepienta
	jr nz,persigue_escalera		;5bf0
	ld a,(0e002h)		;5bf2   ; la X de Gojira
	ld b,(ix+001h)		;5bf5   ; su X
	cp b			;5bf8   ; esta en su misma columna
	jr z,persigue_escalera		;5bf9
	jr c,persigue_mira_izquierda		;5bfb   ; Gojira esta a la izquierda
	bit 3,(hl)		;5bfd   ; hay paso a la derecha
	jr z,persigue_escalera		;5bff
persigue_derecha:
	ld (ix+008h),001h		;5c01   ; lo que se mueve de lado
persigue_anda:
	ld (ix+006h),006h		;5c05   ; andar y animarse
	ld a,(ix+000h)		;5c09   ; su Y
	and 00fh		;5c0c
	jr z,persigue_escalera		;5c0e
	ld a,(ix+000h)		;5c10   ; su Y
	or 00fh		;5c13   ; la altura justa
	and 0f8h		;5c15
	ld (ix+000h),a		;5c17   ; su Y
	jr persigue_escalera		;5c1a
persigue_mira_izquierda:
	bit 2,(hl)		;5c1c
	jr z,persigue_escalera		;5c1e
persigue_izquierda:
	ld (ix+008h),0ffh		;5c20   ; lo que se mueve de lado
	jr persigue_anda		;5c24
persigue_escalera:
	ld a,(ix+001h)		;5c26   ; su X
	and 00fh		;5c29
	cp 008h		;5c2b   ; solo en el centro de una casilla
	jr nz,persigue_olvida		;5c2d
	bit 2,(ix+011h)		;5c2f   ; el ultimo giro
	jr nz,persigue_olvida		;5c33
	ld a,(0e001h)		;5c35   ; la Y de Gojira
	ld b,(ix+000h)		;5c38   ; su Y
	cp b			;5c3b   ; a la misma altura
	jr z,persigue_olvida		;5c3c
	jr nc,persigue_mira_baja		;5c3e   ; Gojira esta mas abajo
	bit 0,(hl)		;5c40   ; puede subir
	jr z,persigue_olvida		;5c42
persigue_sube:
	ld (ix+007h),0ffh		;5c44   ; lo que se mueve en vertical
persigue_trepa:
	ld (ix+006h),005h		;5c48   ; en vertical y animarse
	ld a,(ix+001h)		;5c4c   ; su X
	or 00fh		;5c4f
	and 0f8h		;5c51
	ld (ix+001h),a		;5c53   ; su X
	jr persigue_olvida		;5c56
persigue_mira_baja:
	bit 1,(hl)		;5c58
	jr z,persigue_olvida		;5c5a
persigue_baja:
	ld (ix+007h),001h		;5c5c   ; lo que se mueve en vertical
	jr persigue_trepa		;5c60
persigue_olvida:
	ld a,(ix+006h)		;5c62   ; lo que tiene que hacer
	bit 1,a		;5c65   ; ha andado: se olvida del ultimo giro
	jr z,persigue_olvida_2		;5c67
	res 0,(ix+011h)		;5c69
	res 2,(ix+011h)		;5c6d
	jr persigue_quieto		;5c71
persigue_olvida_2:
	bit 0,a		;5c73
	jr z,persigue_quieto		;5c75
	res 1,(ix+011h)		;5c77
	res 3,(ix+011h)		;5c7b
persigue_quieto:
	or a			;5c7f
	jr nz,persigue_dibujo		;5c80
	bit 7,(ix+011h)		;5c82   ; el ultimo giro
	jr z,persigue_dibujo		;5c86
	ld a,(ix+011h)		;5c88   ; el ultimo giro
	and 003h		;5c8b
	or 004h		;5c8d
	ld (ix+006h),a		;5c8f   ; lo que tiene que hacer
	res 7,(ix+011h)		;5c92
persigue_dibujo:
	bit 0,a		;5c96   ; trepa: de espaldas
	jr z,persigue_dibujo_lado		;5c98
	ld de,(0e349h)		;5c9a   ; los dibujos de espaldas
	jr persigue_dibujo_pon		;5c9e
persigue_dibujo_lado:
	ld a,(ix+008h)		;5ca0   ; lo que se mueve de lado
	bit 7,a		;5ca3
	jr z,persigue_dibujo_derecha		;5ca5
	ld de,(0e345h)		;5ca7   ; los dibujos hacia la izquierda
	jr persigue_dibujo_pon		;5cab
persigue_dibujo_derecha:
	ld de,(0e347h)		;5cad   ; los dibujos hacia la derecha
persigue_dibujo_pon:
	ld (ix+00eh),e		;5cb1   ; su tabla de dibujos
	ld (ix+00fh),d		;5cb4   ; la parte alta de esa direccion
	ld a,(ix+006h)		;5cb7   ; lo que tiene que hacer
	and 0fbh		;5cba
	ret nz			;5cbc   ; se mueve: ya esta
	ld a,(ix+000h)		;5cbd   ; su Y
	and 00fh		;5cc0
	cp 008h		;5cc2   ; no se mueve: sigue hacia donde iba
	jr nz,atascado_escalera		;5cc4
	ld a,(ix+008h)		;5cc6   ; lo que se mueve de lado
	bit 7,a		;5cc9
	jr z,atascado_derecha		;5ccb
	bit 2,(hl)		;5ccd
	jr z,atascado_escalera		;5ccf
	jr atascado_izquierda_ya		;5cd1
atascado_izquierda:
	bit 2,(hl)		;5cd3
	ret z			;5cd5
atascado_izquierda_ya:
	ld (ix+011h),00ah		;5cd6   ; y que lo recuerde un rato
	jp persigue_izquierda		;5cda
atascado_derecha:
	bit 3,(hl)		;5cdd
	jr z,atascado_escalera		;5cdf
	jr atascado_derecha_ya		;5ce1
atascado_derecha_2:
	bit 3,(hl)		;5ce3
	jr z,atascado_izquierda		;5ce5
atascado_derecha_ya:
	ld (ix+011h),00ah		;5ce7   ; el ultimo giro
	jp persigue_derecha		;5ceb
atascado_escalera:
	ld a,(ix+001h)		;5cee   ; su X
	and 00fh		;5cf1
	cp 008h		;5cf3
	ret nz			;5cf5
	ld a,(ix+007h)		;5cf6   ; lo que se mueve en vertical
	bit 7,a		;5cf9
	jr z,atascado_baja		;5cfb
	bit 0,(hl)		;5cfd
	jr z,atascado_baja		;5cff
	jr atascado_sube_ya		;5d01
atascado_sube:
	bit 0,(hl)		;5d03
	jr z,atascado_derecha_2		;5d05
atascado_sube_ya:
	ld (ix+011h),005h		;5d07   ; el ultimo giro
	jp persigue_sube		;5d0b
atascado_baja:
	bit 1,(hl)		;5d0e
	jr z,atascado_sube		;5d10
	ld (ix+011h),005h		;5d12   ; el ultimo giro
	jp persigue_baja		;5d16
dispara:		; Fogonazo si Gojira esta a su altura y a menos de 32 puntos, una de cada cuatro veces
	ld a,(ix+010h)		;5d19   ; la cuenta del golpe
	and 07fh		;5d1c   ; ya hay uno
	ret nz			;5d1e
	res 7,(ix+010h)		;5d1f
	ld a,(0e001h)		;5d23   ; la Y de Gojira
	ld b,(ix+000h)		;5d26   ; su Y
	cp b			;5d29   ; a la misma altura
	ret nz			;5d2a
	ld a,(0e002h)		;5d2b   ; la X de Gojira
	ld b,(ix+001h)		;5d2e   ; su X
	sub b			;5d31
	jr nc,dispara_cerca		;5d32
	neg		;5d34   ; sin signo
dispara_cerca:
	cp 020h		;5d36   ; 32 puntos
	ret nc			;5d38
	ld a,r		;5d39   ; al azar: el contador de refresco del Z80
	and 003h		;5d3b   ; una de cada cuatro
	ret nz			;5d3d
	jp empieza_golpe		;5d3e
bomba_o_reloj:		; Si lo ha condenado la bomba, estalla; si corre el reloj, no hace nada. En los dos casos no vuelve a la rutina del enemigo
	bit 0,(ix+014h)		;5d41   ; condenado por la bomba
	jr z,mira_reloj		;5d45   ; no esta condenado
	res 0,(ix+014h)		;5d47
	pop hl			;5d4b   ; fuera la vuelta
	call muere		;5d4c
	ld (ix+003h),008h		;5d4f   ; el color
	ret			;5d53
mira_reloj:
	ld a,(0e361h)		;5d54   ; el tiempo que queda con los enemigos parados
	or a			;5d57
	ret z			;5d58
	pop hl			;5d59   ; parado: fuera la vuelta
	ret			;5d5a
mira_pinchos:		; Los pinchos matan a cualquiera
	ld h,(ix+000h)		;5d5b   ; su Y
	ld l,(ix+001h)		;5d5e   ; su X
	call letras_de		;5d61   ; lo que hay ahi
	ld b,a			;5d64
	push bc			;5d65
	ld bc,00002h		;5d66
	ld hl,05dd6h		;5d69   ; 74 y 76: las dos letras de arriba
	cpir		;5d6c
	pop bc			;5d6e
	jr z,muere		;5d6f   ; arriba a la izquierda
	ld a,c			;5d71
	ld bc,00002h		;5d72
	ld hl,05dd6h		;5d75
	cpir		;5d78
	jr z,muere		;5d7a   ; arriba a la derecha
	ld a,d			;5d7c
	ld bc,00002h		;5d7d
	ld hl,05dd6h		;5d80
	cpir		;5d83
	jr z,muere		;5d85   ; abajo a la izquierda
	ld a,e			;5d87
	ld bc,00002h		;5d88
	ld hl,05dd6h		;5d8b
	cpir		;5d8e
	jr z,muere		;5d90   ; abajo a la derecha
	ret			;5d92
muere:
	ld a,(ix+005h)		;5d93   ; el tipo
	cp 001h		;5d96   ; Gojira
	jr z,pierde_vida		;5d98
	ld c,001h		;5d9a   ; 20 puntos
	call suma_puntos		;5d9c   ; a la cuenta
estalla:
	ld (ix+006h),000h		;5d9f   ; lo que tiene que hacer
	ld (ix+005h),00bh		;5da3   ; tipo B
	ld (ix+013h),004h		;5da7   ; la cuenta que lleva
	ld (ix+002h),0e4h		;5dab   ; el primer dibujo del estallido
	ld (ix+003h),007h		;5daf   ; el color
	res 0,(ix+004h)		;5db3
	ld a,00dh		;5db7   ; el ruido
	call suena		;5db9
	ret			;5dbc
pierde_vida:
	ld a,(0e32eh)		;5dbd   ; se esta probando una escena
	or a			;5dc0
	jr nz,estalla		;5dc1   ; probando una escena no se gastan
	ld a,(0e30fh)		;5dc3   ; las vidas
	or a			;5dc6
	jr z,pierde_vida_pinta		;5dc7
	dec a			;5dc9
	ld (0e30fh),a		;5dca   ; las vidas
pierde_vida_pinta:
	call pinta_vidas		;5dcd   ; al marcador
	jr estalla		;5dd0

; ----------------------------------------------------------------------
; DATOS letras_roca_y_pinchos: 0x5D69 usa las dos ultimas, 74 y 76, que son
;   los pinchos. Las cuatro de la roca (64 a 67) no las lee nadie
;   0x5dd2..0x5dd8  (6 bytes)
DATA_letras_roca_y_pinchos:
	defb 064h,065h,066h,067h,074h,076h	; 5dd2

; ======================================================================
; CODIGO 0x5dd8..0x60cb  (755 bytes)
; ======================================================================


espera_turno:		; De uno en uno. La cuenta es de 60, pero la bajan a la vez todos los que esperan: con cinco fuera entran deprisa, y el ultimo tarda tres segundos
	ld a,(0e343h)		;5dd8   ; lo que falta para que entre otro enemigo
	or a			;5ddb
	jr z,turno		;5ddc
	dec a			;5dde
	ld (0e343h),a		;5ddf   ; lo que falta para que entre otro enemigo
	inc a			;5de2   ; para que quien llama vea que no es cero
	ret			;5de3
turno:
	ld a,03ch		;5de4   ; 60 para el siguiente
	ld (0e343h),a		;5de6   ; lo que falta para que entre otro enemigo
	ret			;5de9
elige_casa:		; DE = X e Y de la casa por la que sale
	ld a,(0e33fh)		;5dea   ; las casas que faltan por poner
	or a			;5ded   ; las dos casas estan
	jr z,casa_cualquiera		;5dee
	dec a			;5df0
	jr z,casa_segunda		;5df1   ; hay una
	pop hl			;5df3   ; no hay ninguna: no sale nadie
	ret			;5df4
casa_segunda:
	ld de,0e33ch		;5df5   ; donde esta la segunda casa
	ret			;5df8
casa_cualquiera:
	ld a,r		;5df9   ; a cara o cruz, con el contador de refresco del Z80
	and 001h		;5dfb
	jr z,casa_segunda		;5dfd
	ld de,0e33ah		;5dff   ; donde esta la primera casa
	ret			;5e02

; ----------------------------------------------------------------------
; ===== LAS ROCAS (tipos 7 y E) =====
; Quieta, una roca es fondo: cuatro letras. Al moverse se borra del fondo y pasa a ser un sprite, hasta que se para. En su ficha, +9 y +A dicen donde esta en la pantalla y +C que tapaba (bit 0, la mitad de abajo de una escalera; 1, hay escalera debajo; 2, pinchos debajo; 3, estaba entera sobre una escalera)
; ----------------------------------------------------------------------
roca:
	ld a,(ix+004h)		;5e03   ; el estado
	bit 7,a		;5e06
	jp nz,roca_en_marcha		;5e08   ; esta en marcha
	bit 1,(ix+006h)		;5e0b   ; lo que tiene que hacer
	jp nz,roca_empujada		;5e0f   ; la acaban de empujar
	bit 4,a		;5e12   ; nadie la ha avisado: no gasta tiempo mirando
	ret z			;5e14
	call mira_caida_roca		;5e15   ; tiene suelo?
	bit 0,(ix+006h)		;5e18   ; lo que tiene que hacer
	jr nz,roca_arranca		;5e1c
	bit 2,(ix+004h)		;5e1e   ; el estado
	jr nz,roca_quieta		;5e22   ; la primera vez se da otra vuelta de margen
	set 2,(ix+004h)		;5e24
	ret			;5e28
roca_quieta:
	res 2,(ix+004h)		;5e29
	res 4,(ix+004h)		;5e2d   ; aviso atendido
	ret			;5e31
roca_arranca:
	ld a,009h		;5e32   ; el ruido de la roca
	call suena		;5e34
	res 2,(ix+004h)		;5e37
	set 7,(ix+004h)		;5e3b   ; ahora es un sprite
	ld l,(ix+009h)		;5e3f   ; donde esta en la pantalla
	ld h,(ix+00ah)		;5e42   ; la parte alta de ese sitio
	push hl			;5e45
	ld de,0ffc0h		;5e46   ; y la de encima?
	add hl,de			;5e49
	call busca_roca		;5e4a   ; que roca es
	jr nc,roca_borra_fondo		;5e4d
	set 4,(iy+004h)		;5e4f   ; que mire tambien
roca_borra_fondo:
	pop hl			;5e53
	call repone_fondo		;5e54
	xor a			;5e57
	ld (ix+009h),a		;5e58   ; donde esta en la pantalla
	ld (ix+00ah),a		;5e5b   ; la parte alta de ese sitio
	ret			;5e5e
roca_empujada:
	call mira_pasos		;5e5f   ; a donde hay paso
	ld hl,0e344h		;5e62   ; hay sitio a ese lado?
	ld a,(ix+008h)		;5e65   ; lo que se mueve de lado
	bit 7,a		;5e68
	jr z,roca_empujada_derecha		;5e6a
	bit 2,(hl)		;5e6c   ; a la izquierda
	jr z,roca_se_rompe		;5e6e
	ld (ix+008h),0fch		;5e70   ; cuatro puntos por vuelta
	jr roca_arranca		;5e74
roca_empujada_derecha:
	bit 3,(hl)		;5e76
	jr z,roca_se_rompe		;5e78
	ld (ix+008h),004h		;5e7a   ; lo que se mueve de lado
	jr roca_arranca		;5e7e
roca_se_rompe:		; No hay sitio: se rompe
	ld (ix+00bh),003h		;5e80   ; lo que falta para el dibujo siguiente
	ld (ix+002h),0dch		;5e84   ; el primer dibujo de la roca rota
	ld (ix+006h),000h		;5e88   ; lo que tiene que hacer
	set 7,(ix+004h)		;5e8c
	ld l,(ix+009h)		;5e90   ; donde esta en la pantalla
	ld h,(ix+00ah)		;5e93   ; la parte alta de ese sitio
	ld a,(ix+005h)		;5e96   ; el tipo
	ld (ix+005h),00ah		;5e99   ; tipo A
	cp 00eh		;5e9d   ; llevaba un objeto
	jr z,roca_ensena_objeto		;5e9f
repone_fondo:		; Borra la roca de la pantalla y vuelve a pintar el trozo de escalera que tapaba, si lo habia
	bit 2,(ix+00ch)		;5ea1   ; lo que tapaba
	jr nz,repone_pinchos		;5ea5   ; debajo habia pinchos
	bit 3,(ix+00ch)		;5ea7   ; lo que tapaba
	jp z,repone_arriba		;5eab   ; no estaba entera sobre una escalera
	res 3,(ix+00ch)		;5eae
repone_escalera:
	ld a,010h		;5eb2   ; la escalera
	call pinta_casilla		;5eb4
	jp repone_hecho		;5eb7
repone_arriba:
	bit 0,(ix+00ch)		;5eba   ; lo que tapaba
	jr z,repone_abajo		;5ebe   ; no tapaba la escalera a medias
	push hl			;5ec0
	call borra_en_pantalla		;5ec1
	pop hl			;5ec4
	push hl			;5ec5
	ld de,0ffe0h		;5ec6   ; la casilla de encima
	add hl,de			;5ec9
	ld a,010h		;5eca
	call pinta_casilla		;5ecc
	pop hl			;5ecf
repone_abajo:
	bit 1,(ix+00ch)		;5ed0   ; lo que tapaba
	jp z,repone_vacio		;5ed4   ; no hay escalera debajo
	ld de,0ffe0h		;5ed7
	add hl,de			;5eda
	bit 0,(ix+00ch)		;5edb   ; lo que tapaba
	jr nz,repone_abajo_ya		;5edf
	push hl			;5ee1
	call borra_en_pantalla		;5ee2
	pop hl			;5ee5
repone_abajo_ya:
	ld de,00040h		;5ee6   ; la de debajo
	add hl,de			;5ee9
	jr repone_escalera		;5eea
repone_vacio:
	bit 0,(ix+00ch)		;5eec   ; lo que tapaba
	jr nz,repone_hecho		;5ef0
	call borra_en_pantalla		;5ef2
repone_hecho:
	ld (ix+00ch),000h		;5ef5   ; lo que tapaba
	ret			;5ef9
roca_ensena_objeto:
	set 0,(ix+004h)		;5efa
	ld a,00fh		;5efe   ; el ruido del objeto
	call suena		;5f00
	ld a,034h		;5f03   ; el objeto, en la casilla
	call pinta_casilla		;5f05
	ld a,(0e34eh)		;5f08   ; el objeto de la escena
	cp 006h		;5f0b   ; es MINIRA
	ret nz			;5f0d
	ld a,00fh		;5f0e   ; Gojira deja de hacer nada (tipo F)
	ld (0e006h),a		;5f10   ; el tipo de Gojira
	ld hl,0e301h		;5f13   ; lo que ha pasado: 0 puertas, 1 game over, 2 en una puerta, 3 otra escena, 5 final, 6 MINIRA
	set 6,(hl)		;5f16   ; el final, cuando la roca acabe de romperse
	ret			;5f18
repone_pinchos:
	res 2,(ix+00ch)		;5f19
	push hl			;5f1d   ; donde estaba
	xor a			;5f1e
	call pinta_casilla		;5f1f   ; la casilla, vacia
	pop hl			;5f22
	push hl			;5f23   ; la de debajo
	ld de,00020h		;5f24
	add hl,de			;5f27
	ld a,014h		;5f28   ; los pinchos, en la casilla de debajo
	call pinta_casilla		;5f2a   ; cuatro letras
	pop hl			;5f2d
	bit 3,(ix+00ch)		;5f2e   ; lo que tapaba
	jp z,repone_hecho		;5f32   ; no estaba sobre una escalera
	res 3,(ix+00ch)		;5f35
	push hl			;5f39
	ld de,0ffe0h		;5f3a
	add hl,de			;5f3d   ; la direccion se calcula, pero dos instrucciones despues se tira
	ld a,010h		;5f3e
	pop hl			;5f40
	call pinta_casilla		;5f41   ; la escalera, en la propia casilla
	jp repone_hecho		;5f44
roca_en_marcha:
	ld a,(ix+001h)		;5f47   ; su X
	and 01fh		;5f4a
	cp 008h		;5f4c   ; justo en una columna
	jr z,roca_en_columna		;5f4e
	cp 018h		;5f50
	jr z,roca_en_columna		;5f52
	jr roca_de_lado		;5f54
roca_en_columna:
	ld (ix+008h),000h		;5f56   ; de lado no sigue
	call mira_caida_roca		;5f5a   ; cae?
	bit 0,(ix+006h)		;5f5d   ; lo que tiene que hacer
	jr z,roca_de_lado		;5f61
	ld (ix+008h),000h		;5f63   ; lo que se mueve de lado
	ld a,(ix+000h)		;5f67   ; su Y
	and 01fh		;5f6a
	cp 018h		;5f6c   ; justo en una fila
	jr z,roca_borra_lo_que_pisa		;5f6e
	cp 008h		;5f70
	jr z,roca_borra_lo_que_pisa		;5f72
	ret			;5f74
roca_borra_lo_que_pisa:
	ld h,(ix+000h)		;5f75   ; su Y
	ld l,(ix+001h)		;5f78   ; su X
	call letras_de		;5f7b   ; lo que hay ahi
	call lee_vram		;5f7e
	cp 070h		;5f81   ; la escalera se salva
	ret z			;5f83
	call borra_en_pantalla		;5f84   ; lo demas, la hierba, desaparece a su paso
	ret			;5f87
roca_de_lado:
	ld a,(ix+008h)		;5f88   ; lo que se mueve de lado
	or a			;5f8b
	jr z,roca_se_para		;5f8c
	set 1,(ix+006h)		;5f8e
	ret			;5f92
roca_se_para:		; Vuelve a ser fondo, y recuerda lo que hay debajo
	ld h,(ix+000h)		;5f93   ; su Y
	ld l,(ix+001h)		;5f96   ; su X
	call letras_de		;5f99   ; lo que hay ahi
	ld (ix+009h),l		;5f9c   ; donde esta en la pantalla
	ld (ix+00ah),h		;5f9f   ; la parte alta de ese sitio
	res 7,(ix+004h)		;5fa2   ; ya no es un sprite
	push hl			;5fa6
	call lee_vram		;5fa7
	pop hl			;5faa
	cp 071h		;5fab   ; la mitad de abajo de una escalera
	jr nz,roca_mira_abajo		;5fad
	set 0,(ix+00ch)		;5faf
roca_mira_abajo:
	push hl			;5fb3
	ld de,00020h		;5fb4
	add hl,de			;5fb7
	call lee_vram		;5fb8
	pop hl			;5fbb
	cp 070h		;5fbc   ; escalera en la casilla de debajo
	jr nz,roca_mira_aqui		;5fbe
	set 1,(ix+00ch)		;5fc0
	jr roca_mira_pinchos		;5fc4
roca_mira_aqui:
	push hl			;5fc6
	call lee_vram		;5fc7
	pop hl			;5fca
	cp 070h		;5fcb   ; toda la casilla es escalera
	jr nz,roca_mira_pinchos		;5fcd
	set 3,(ix+00ch)		;5fcf
roca_mira_pinchos:
	push hl			;5fd3
	ld de,00020h		;5fd4
	add hl,de			;5fd7
	call lee_vram		;5fd8
	pop hl			;5fdb
	cp 074h		;5fdc   ; pinchos debajo
	jr nz,roca_pinta		;5fde
	set 2,(ix+00ch)		;5fe0
roca_pinta:
	ld a,004h		;5fe4   ; la roca
	call pinta_casilla		;5fe6
	ret			;5fe9
roca_rota:		; Tipo A: dos dibujos y desaparece
	ld a,(ix+00bh)		;5fea   ; lo que falta para el dibujo siguiente
	or a			;5fed
	jr z,roca_rota_paso		;5fee
	dec a			;5ff0
	ld (ix+00bh),a		;5ff1   ; lo que falta para el dibujo siguiente
	ret			;5ff4
roca_rota_paso:
	ld a,(ix+002h)		;5ff5   ; el dibujo
	cp 0dch		;5ff8   ; el segundo dibujo ya ha salido
	jr nz,roca_rota_acaba		;5ffa
	ld (ix+002h),0e0h		;5ffc   ; el dibujo
	ld (ix+00bh),003h		;6000   ; lo que falta para el dibujo siguiente
	ld a,00eh		;6004   ; el ruido de romperse
	call suena		;6006
	ret			;6009
roca_rota_acaba:
	ld c,004h		;600a   ; 50 puntos
	call suma_puntos		;600c   ; a la cuenta
	ld hl,0e301h		;600f   ; lo que ha pasado: 0 puertas, 1 game over, 2 en una puerta, 3 otra escena, 5 final, 6 MINIRA
	bit 6,(hl)		;6012   ; dentro estaba MINIRA
	jr z,roca_rota_quita		;6014
	res 6,(hl)		;6016
	set 5,(hl)		;6018   ; el final
	ld a,(0e000h)		;601a   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	set 1,a		;601d   ; y sin pausa
	ld (0e000h),a		;601f   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
roca_rota_quita:
	bit 0,(ix+004h)		;6022   ; deja un objeto
	jr nz,roca_rota_objeto		;6026
	res 7,(ix+004h)		;6028
	ld (ix+005h),000h		;602c   ; el tipo
	call quedan_rocas		;6030   ; era la ultima?
	ret			;6033
roca_rota_objeto:
	res 7,(ix+004h)		;6034
	ld (ix+005h),00fh		;6038   ; tipo F: un objeto que espera que lo golpeen
	ret			;603c
estallido:		; Tipo B: tres dibujos, y vuelve al tipo que tenia
	ld a,(ix+013h)		;603d   ; la cuenta que lleva
	or a			;6040
	jr z,estallido_paso		;6041
	dec a			;6043
	ld (ix+013h),a		;6044   ; la cuenta que lleva
	ret			;6047
estallido_paso:
	ld a,(ix+002h)		;6048   ; el dibujo
	cp 0ech		;604b   ; el ultimo
	jr z,estallido_acaba		;604d
	ld a,(ix+002h)		;604f   ; el dibujo
	add a,004h		;6052   ; el siguiente dibujo
	ld (ix+002h),a		;6054   ; el dibujo
	ld (ix+013h),002h		;6057   ; la cuenta que lleva
	ret			;605b
estallido_acaba:
	set 7,(ix+006h)		;605c
	ld a,(ix+00dh)		;6060   ; como si no hubiera salido: volvera a entrar
	ld (ix+005h),a		;6063   ; el tipo
	ret			;6066
enemigo_d:		; Tipo D, rojo: vuela hacia Gojira atravesandolo todo
	call bomba_o_reloj		;6067   ; la bomba o el reloj
	bit 7,(ix+004h)		;606a   ; el estado
	jr nz,enemigo_d_vuelta		;606e
	call espera_turno		;6070
	ret nz			;6073
	call elige_casa		;6074
	ld (ix+007h),001h		;6077   ; lo que se mueve en vertical
	ld hl,060cbh		;607b
	jp estrena_ficha		;607e
enemigo_d_vuelta:
	ld (ix+006h),007h		;6081   ; las tres cosas: subir, andar y animarse
	ld a,(0e002h)		;6085   ; la X de Gojira
	ld b,(ix+001h)		;6088   ; su X
	cp b			;608b   ; en la misma columna
	jr nz,enemigo_d_lado		;608c
	ld (ix+008h),000h		;608e   ; lo que se mueve de lado
	jr enemigo_d_altura		;6092
enemigo_d_lado:
	jr c,enemigo_d_izquierda		;6094
	ld (ix+008h),001h		;6096   ; lo que se mueve de lado
	ld hl,060d6h		;609a
	jr enemigo_d_dibujo		;609d
enemigo_d_izquierda:
	ld (ix+008h),0ffh		;609f   ; lo que se mueve de lado
	ld hl,060d2h		;60a3
enemigo_d_dibujo:
	ld (ix+00eh),l		;60a6   ; su tabla de dibujos
	ld (ix+00fh),h		;60a9   ; la parte alta de esa direccion
enemigo_d_altura:
	ld a,(0e001h)		;60ac   ; la Y de Gojira
	ld b,(ix+000h)		;60af   ; su Y
	sub b			;60b2
	push af			;60b3
	jr nc,enemigo_d_cerca		;60b4
	neg		;60b6
enemigo_d_cerca:
	cp 018h		;60b8   ; a menos de 24 puntos de alto sigue como iba: por eso pasa de largo y vuelve
	jr c,enemigo_d_igual		;60ba
	pop af			;60bc
	jr c,enemigo_d_sube		;60bd
	ld (ix+007h),001h		;60bf   ; lo que se mueve en vertical
	ret			;60c3
enemigo_d_sube:
	ld (ix+007h),0ffh		;60c4   ; lo que se mueve en vertical
	ret			;60c8
enemigo_d_igual:
	pop af			;60c9
	ret			;60ca

; ----------------------------------------------------------------------
; DATOS ficha_enemigo_d: Tipo, dibujo, color, pasos, cuadros por paso y tabla
;   0x60cb..0x60d2  (7 bytes)
DATA_ficha_enemigo_d:
	defb 00dh,098h,008h,002h,003h	; 60cb
	defw 060d6h	; 60d0

; ----------------------------------------------------------------------
; DATOS pasos_enemigo_d: Izquierda y derecha
;   0x60d2..0x60da  (8 bytes)
DATA_pasos_enemigo_d:
	defb 098h,008h,09ch,008h	; 60d2
	defb 0a0h,008h,0a4h,008h	; 60d6

; ======================================================================
; CODIGO 0x60da..0x6201  (295 bytes)
; ======================================================================


quedan_rocas:		; Si no queda ninguna, salen las puertas. Los objetos sin recoger tambien cuentan
	ld hl,0e185h		;60da   ; el tipo de la primera roca
	ld de,0000dh		;60dd
	ld b,00ah		;60e0
quedan_rocas_otra:
	ld a,(hl)			;60e2
	or a			;60e3   ; aun queda algo
	ret nz			;60e4
	add hl,de			;60e5
	dec b			;60e6
	jp nz,quedan_rocas_otra		;60e7
	ld hl,0e301h		;60ea   ; lo que ha pasado: 0 puertas, 1 game over, 2 en una puerta, 3 otra escena, 5 final, 6 MINIRA
	set 0,(hl)		;60ed   ; que salgan las puertas
	res 4,(hl)		;60ef
	ld a,00ch		;60f1   ; el aviso
	call suena		;60f3
	ret			;60f6

; ----------------------------------------------------------------------
; Tipo 10: el fuego de Gojira, la recompensa del quinto objeto. El 11 es el mismo cuando ha dado a alguien
; ----------------------------------------------------------------------
fuego_acierta:
	ld (ix+005h),010h		;60f7   ; sigue siendo fuego
	xor a			;60fb
	ld (0e311h),a		;60fc   ; que nadie crea que ha tocado a Gojira
fuego:
	bit 7,(ix+004h)		;60ff   ; ya va por el aire
	jr nz,fuego_vuela		;6103
	ld a,(ix-010h)		;6105   ; la cuenta del golpe
	and 07fh		;6108   ; no ha apretado
	ret z			;610a
	ld a,(0e362h)		;610b   ; los disparos que quedan
	or a			;610e
	jr nz,fuego_sale		;610f
	ld (ix+005h),002h		;6111   ; ninguno: vuelve a ser el punio
	jp golpe		;6115
fuego_sale:
	dec a			;6118
	ld (0e362h),a		;6119   ; los disparos de fuego que quedan
	ld (ix-010h),080h		;611c   ; apretar otra vez para el siguiente
	ld a,(0e001h)		;6120   ; la Y de Gojira
	ld (ix+000h),a		;6123   ; su Y
	ld a,(0e009h)		;6126   ; hacia donde mira Gojira
	ld b,a			;6129
	ld (ix+003h),009h		;612a   ; rojo claro
	set 7,(ix+004h)		;612e
	ld a,(0e002h)		;6132   ; la X de Gojira
	bit 7,b		;6135
	jr z,fuego_derecha		;6137
	ld (ix+008h),0f8h		;6139   ; ocho puntos por vuelta
	ld (ix-01eh),010h		;613d   ; Gojira, con la boca abierta
	ld (ix+002h),028h		;6141   ; el dibujo
	add a,0fch		;6145
	jr fuego_pon		;6147
fuego_derecha:
	ld (ix+008h),008h		;6149   ; lo que se mueve de lado
	ld (ix+002h),02ch		;614d   ; el dibujo
	ld (ix-01eh),014h		;6151   ; el dibujo de quien golpea
	add a,004h		;6155
fuego_pon:
	ld (ix+001h),a		;6157   ; su X
fuego_vuela:
	call mira_pasos		;615a   ; hay pared?
	ld hl,0e344h		;615d
	ld a,(ix+008h)		;6160   ; lo que se mueve de lado
	bit 7,a		;6163
	jr z,fuego_vuela_derecha		;6165
	bit 2,(hl)		;6167
	jr z,fuego_se_apaga		;6169
	jr fuego_sigue		;616b
fuego_vuela_derecha:
	bit 3,(hl)		;616d
	jr z,fuego_se_apaga		;616f
fuego_sigue:
	ld (ix+006h),002h		;6171   ; lo que tiene que hacer
	ret			;6175
fuego_se_apaga:
	ld (ix+006h),080h		;6176   ; que se borre
	ret			;617a

; ----------------------------------------------------------------------
; Tipos 12 y 13: el grande. Sale a los tres minutos, mide 32 puntos de ancho y nada lo para
; ----------------------------------------------------------------------
grande:
	bit 7,(ix+004h)		;617b   ; el estado
	jr nz,grande_vuelta		;617f
	ld a,005h		;6181   ; su musica
	call suena		;6183
	ld de,00000h		;6186
	ld (ix+007h),001h		;6189   ; lo que se mueve en vertical
	ld hl,06201h		;618d
	call estrena_ficha		;6190   ; y sale
	ld (ix+001h),0e8h		;6193   ; entra por la derecha
	ld (ix+000h),018h		;6197   ; arriba
	ret			;619b
grande_vuelta:
	ld (ix+006h),007h		;619c   ; lo que tiene que hacer
	ld a,(0e002h)		;61a0   ; la X de Gojira
	add a,008h		;61a3   ; ocho mas: apunta al centro de los dos sprites
	ld b,(ix+001h)		;61a5   ; su X
	cp b			;61a8
	jr nz,grande_lado		;61a9
	ld (ix+008h),000h		;61ab   ; lo que se mueve de lado
	jr grande_altura		;61af
grande_lado:
	jr c,grande_izquierda		;61b1
	ld a,(ix+001h)		;61b3   ; su X
	cp 0e8h		;61b6
	jr nz,grande_derecha		;61b8
	ld (ix+008h),000h		;61ba   ; lo que se mueve de lado
	jr grande_derecha_dibujo		;61be
grande_derecha:
	ld (ix+008h),001h		;61c0   ; lo que se mueve de lado
grande_derecha_dibujo:
	ld hl,06208h		;61c4
	jr grande_dibujo		;61c7
grande_izquierda:
	ld a,(ix+001h)		;61c9   ; su X
	or a			;61cc
	jr nz,grande_izquierda_ya		;61cd
	ld (ix+008h),000h		;61cf   ; lo que se mueve de lado
	jr grande_izquierda_dibujo		;61d3
grande_izquierda_ya:
	ld (ix+008h),0ffh		;61d5   ; lo que se mueve de lado
grande_izquierda_dibujo:
	ld hl,0620eh		;61d9
grande_dibujo:
	ld (ix+00eh),l		;61dc   ; su tabla de dibujos
	ld (ix+00fh),h		;61df   ; la parte alta de esa direccion
grande_altura:
	ld a,(0e001h)		;61e2   ; la Y de Gojira
	ld b,(ix+000h)		;61e5   ; su Y
	sub b			;61e8
	push af			;61e9
	jr nc,grande_cerca		;61ea
	neg		;61ec
grande_cerca:
	cp 018h		;61ee
	jr c,grande_igual		;61f0
	pop af			;61f2
	jr c,grande_sube		;61f3
	ld (ix+007h),001h		;61f5   ; lo que se mueve en vertical
	ret			;61f9
grande_sube:
	ld (ix+007h),0ffh		;61fa   ; lo que se mueve en vertical
	ret			;61fe
grande_igual:
	pop af			;61ff
	ret			;6200

; ----------------------------------------------------------------------
; DATOS ficha_grande: Tipo, dibujo, color, pasos, cuadros por paso y tabla
;   0x6201..0x6208  (7 bytes)
DATA_ficha_grande:
	defb 012h,068h,00ah,003h,003h	; 6201
	defw 06208h	; 6206  -> DATA_pasos_grande

; ----------------------------------------------------------------------
; DATOS pasos_grande: Derecha e izquierda, tres dibujos
;   0x6208..0x6214  (12 bytes)
DATA_pasos_grande:
	defb 068h,00ah,070h,00ah,078h,00ah	; 6208
	defb 054h,00ah,05ch,00ah,064h,00ah	; 620e

; ======================================================================
; CODIGO 0x6214..0x63ae  (410 bytes)
; ======================================================================


grande_mitad:		; La otra mitad: copia a la primera, 16 puntos a la izquierda
	ld a,(ix-01ch)		;6214   ; el estado de la primera mitad
	ld (ix+004h),a		;6217   ; el estado
	ld a,(ix-020h)		;621a   ; la Y de la primera mitad
	ld (ix+000h),a		;621d   ; su Y
	ld a,(ix-01fh)		;6220   ; la X de la primera mitad
	sub 010h		;6223   ; 16 puntos antes
	ld (ix+001h),a		;6225   ; su X
	ld a,(ix-01dh)		;6228   ; el color de la primera mitad
	ld (ix+003h),a		;622b   ; el color
	ld a,(ix-01eh)		;622e   ; el dibujo de la primera mitad
	cp 066h		;6231   ; su dibujo va cuatro antes o cuatro despues, segun hacia donde mire
	jr c,grande_mitad_menos		;6233
	add a,004h		;6235
	jr grande_mitad_pon		;6237
grande_mitad_menos:
	sub 004h		;6239
grande_mitad_pon:
	ld (ix+002h),a		;623b   ; el dibujo
	ret			;623e

; ----------------------------------------------------------------------
; ===== LAS PUERTAS Y EL MAPA =====
; 49 escenas en siete filas de siete. Las puertas suman 1, -1, 7 o -7 al numero de la escena, y por los bordes se entra por el lado contrario
; ----------------------------------------------------------------------
ensena_puertas:		; Pinta las flechas que tenga la escena, y su nombre abajo a la derecha
	ld hl,0e301h		;623f   ; lo que ha pasado: 0 puertas, 1 game over, 2 en una puerta, 3 otra escena, 5 final, 6 MINIRA
	res 0,(hl)		;6242   ; una sola vez
	ld bc,0e350h		;6244   ; donde esta cada puerta
	exx			;6247
	ld b,004h		;6248   ; cuatro
	ld a,080h		;624a   ; la letra de la primera flecha
ensena_una_puerta:
	push af			;624c
	exx			;624d
	call pinta_flecha		;624e
	pop af			;6251
	add a,004h		;6252   ; cuatro letras por flecha
	exx			;6254
	dec b			;6255
	jp nz,ensena_una_puerta		;6256
	ld a,(0e365h)		;6259   ; 1 si las escenas son las del editor
	or a			;625c
	ret nz			;625d   ; esas no tienen nombre
	ld a,(0e30ah)		;625e   ; la escena
	ld b,a			;6261
	ld de,08d5dh		;6262   ; los nombres, uno detras de otro
	or a			;6265
	jr z,pinta_nombre		;6266   ; el primero ya esta
busca_nombre:
	ld a,(de)			;6268
	and 080h		;6269   ; la ultima letra de cada nombre lleva el bit 7
	inc de			;626b
	jr z,busca_nombre		;626c
	dec b			;626e
	jp nz,busca_nombre		;626f
pinta_nombre:
	ld hl,03af3h		;6272   ; fila 23, columna 19
pinta_nombre_letra:
	ld a,(de)			;6275
	and 07fh		;6276
	call escribe_vram		;6278
	inc hl			;627b
	ld a,(de)			;627c
	inc de			;627d   ; era la ultima
	and 080h		;627e
	jr z,pinta_nombre_letra		;6280
	ret			;6282
pinta_flecha:		; A: su primera letra. BC: donde se apunto su sitio
	push af			;6283   ; guarda la letra
	ld a,(bc)			;6284
	ld l,a			;6285
	inc bc			;6286
	ld a,(bc)			;6287
	ld h,a			;6288
	inc bc			;6289
	pop af			;628a
	inc h			;628b   ; FF: esa puerta no esta en la escena
	ret z			;628c
	dec h			;628d
	push af			;628e
	call escribe_vram		;628f   ; arriba a la izquierda
	pop af			;6292
	inc a			;6293   ; la segunda letra
	ld de,00020h		;6294   ; debajo
	add hl,de			;6297
	push af			;6298
	call escribe_vram		;6299
	pop af			;629c
	inc a			;629d   ; la tercera
	ld de,0ffe1h		;629e   ; una fila mas arriba y una columna mas alla
	add hl,de			;62a1
	push af			;62a2
	call escribe_vram		;62a3
	pop af			;62a6
	inc a			;62a7   ; y la cuarta
	ld de,00020h		;62a8   ; y debajo
	add hl,de			;62ab
	call escribe_vram		;62ac
	ret			;62af
cruza_puerta:		; Cambia el numero de la escena y celebra la salida
	res 2,(hl)		;62b0
	bit 4,(hl)		;62b2   ; un aviso que nadie enciende
	ret nz			;62b4
	ld a,(0e32eh)		;62b5   ; se esta probando una escena
	or a			;62b8   ; en una partida
	jr z,puerta_arriba		;62b9
	pop hl			;62bb   ; en una prueba, una sola escena: fuera la vuelta al bucle, y al editor
	call calla_todo		;62bc   ; silencio
	call borra_variables		;62bf   ; todas las fichas libres
	ret			;62c2
puerta_arriba:
	ld a,(0e360h)		;62c3   ; cuanto cambia el numero
	cp 0f9h		;62c6   ; no es la de arriba
	jr nz,puerta_abajo		;62c8
	ld a,(0e30ah)		;62ca   ; la escena
	ld hl,063aeh		;62cd   ; las siete de la primera fila
	ld bc,00007h		;62d0
	cpir		;62d3
	jr nz,puerta_arriba_normal		;62d5
	ld b,02ah		;62d7   ; de la primera a la ultima: +42
	jr puerta_cambia		;62d9
puerta_arriba_normal:
	ld a,0f9h		;62db
	jr puerta_cuanto		;62dd
puerta_abajo:
	cp 007h		;62df
	jr nz,puerta_izq		;62e1
	ld a,(0e30ah)		;62e3   ; la escena
	ld hl,063b5h		;62e6   ; las siete de la ultima fila
	ld bc,00007h		;62e9
	cpir		;62ec
	jr nz,puerta_abajo_normal		;62ee
	ld b,0d6h		;62f0   ; -42
	jr puerta_cambia		;62f2
puerta_abajo_normal:
	ld a,007h		;62f4
	jr puerta_cuanto		;62f6
puerta_izq:
	cp 0ffh		;62f8
	jr nz,puerta_der		;62fa
	ld a,(0e30ah)		;62fc   ; la escena
	ld hl,063bch		;62ff   ; las de la primera columna
	ld bc,00007h		;6302
	cpir		;6305
	jr nz,puerta_izq_normal		;6307
	ld b,006h		;6309   ; +6
	jr puerta_cambia		;630b
puerta_izq_normal:
	ld a,0ffh		;630d
	jr puerta_cuanto		;630f
puerta_der:
	ld a,(0e30ah)		;6311   ; la escena
	ld hl,063c3h		;6314   ; las de la ultima columna
	ld bc,00007h		;6317
	cpir		;631a
	jr nz,puerta_der_normal		;631c
	ld b,0fah		;631e   ; -6
	jr puerta_cambia		;6320
puerta_der_normal:
	ld a,001h		;6322
puerta_cuanto:
	ld b,a			;6324
puerta_cambia:
	ld a,(0e30ah)		;6325   ; la escena
	add a,b			;6328   ; la escena nueva
	ld (0e30ah),a		;6329   ; la escena
	ld hl,0e301h		;632c   ; lo que ha pasado: 0 puertas, 1 game over, 2 en una puerta, 3 otra escena, 5 final, 6 MINIRA
	set 3,(hl)		;632f   ; para el bucle: a preparar otra
	xor a			;6331   ; fuera la ficha de Gojira de la rueda
	ld (0e005h),a		;6332   ; el estado de Gojira, a cero
	ld (0e025h),a		;6335   ; el estado del golpe
	call calla_todo		;6338   ; silencio
	ld a,004h		;633b   ; la musica de haber pasado
	call suena		;633d
	ld ix,0e001h		;6340   ; la ficha de Gojira
	ld b,019h		;6344   ; 25 cuadros
celebra_1:
	push bc			;6346
	call espera_cuadro		;6347   ; un cuadro
	pop bc			;634a
	dec b			;634b
	jp nz,celebra_1		;634c
	ld (ix+003h),002h		;634f   ; verde
	ld b,002h		;6353   ; y dos veces 25
celebra_2:
	push bc			;6355
	ld b,019h		;6356
celebra_3:
	push bc			;6358
	call espera_cuadro		;6359   ; un cuadro
	pop bc			;635c
	dec b			;635d
	jp nz,celebra_3		;635e
	ld (ix+003h),00ch		;6361   ; verde oscuro
	pop bc			;6365
	dec b			;6366
	jp nz,celebra_2		;6367
	ld (ix+003h),000h		;636a   ; transparente
	ld bc,001e0h		;636e   ; 480 cuadros: ocho segundos
celebra_energia:
	push bc			;6371
	call espera_cuadro		;6372   ; un cuadro
	pop bc			;6375
	push bc			;6376   ; uno de cada cuatro
	ld a,c			;6377
	and 003h		;6378
	jr nz,celebra_sigue		;637a   ; no toca
	ld c,001h		;637c   ; un punto de energia
	call energia_quita		;637e
	ld a,(0e336h)		;6381   ; la energia
	or a			;6384
	jr z,celebra_sigue		;6385   ; ya no queda
	ld c,002h		;6387   ; cada punto de energia, 30
	call suma_puntos		;6389   ; a la cuenta
celebra_sigue:
	pop bc			;638c
	dec bc			;638d
	ld a,c			;638e
	or b			;638f
	jr nz,celebra_energia		;6390
	ld a,(0e30fh)		;6392   ; y una vida mas por escena
	inc a			;6395
	ld (0e30fh),a		;6396   ; las vidas
	call pinta_vidas		;6399   ; al marcador
	call borra_variables		;639c   ; todas las fichas libres
	call esconde_sprites		;639f   ; ningun sprite a la vista
	ld hl,03af3h		;63a2   ; borra el nombre
	ld bc,0000ch		;63a5   ; doce letras
	ld a,020h		;63a8
	call rellena_vram		;63aa
	ret			;63ad

; ----------------------------------------------------------------------
; DATOS borde_arriba: Las siete escenas de la primera fila del mapa, del 0 al
;   6
;   0x63ae..0x63b5  (7 bytes)
DATA_borde_arriba:
	defb 000h,001h,002h,003h,004h,005h,006h	; 63ae

; ----------------------------------------------------------------------
; DATOS borde_abajo: Las de la ultima: 42 a 48
;   0x63b5..0x63bc  (7 bytes)
DATA_borde_abajo:
	defb 02ah,02bh,02ch,02dh,02eh,02fh,030h	; 63b5

; ----------------------------------------------------------------------
; DATOS borde_izquierda: Las de la primera columna
;   0x63bc..0x63c3  (7 bytes)
DATA_borde_izquierda:
	defb 000h,007h,00eh,015h,01ch,023h,02ah	; 63bc

; ----------------------------------------------------------------------
; DATOS borde_derecha: Las de la ultima columna
;   0x63c3..0x63ca  (7 bytes)
DATA_borde_derecha:
	defb 006h,00dh,014h,01bh,022h,029h,030h	; 63c3

; ======================================================================
; CODIGO 0x63ca..0x64b3  (233 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== GAME OVER Y EL FINAL =====
; ----------------------------------------------------------------------
game_over:
	xor a			;63ca
	ld (0e368h),a		;63cb   ; un byte que nadie mira, a cero
	ld a,(0e000h)		;63ce   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	set 1,a		;63d1   ; sin pausa
	ld (0e000h),a		;63d3   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	call borra_variables		;63d6   ; todas las fichas libres
	call esconde_sprites		;63d9   ; ningun sprite a la vista
	call borra_campo		;63dc
	ld b,001h		;63df
	ld hl,0696dh		;63e1   ; "GAME  OVER"
	call pinta_textos		;63e4
	ld bc,00100h		;63e7   ; 256 cuadros
game_over_espera:
	push bc			;63ea
	call espera_cuadro		;63eb   ; un cuadro
	pop bc			;63ee
	dec bc			;63ef
	ld a,b			;63f0
	or c			;63f1
	jr nz,game_over_espera		;63f2
	jp a_la_portada		;63f4
final:		; Gojira ha encontrado a MINIRA
	ld a,(0e32eh)		;63f7   ; se esta probando una escena
	or a			;63fa
	jr z,final_ya		;63fb   ; en una partida
	call calla_todo		;63fd   ; en una prueba no hay final
	call borra_variables		;6400   ; todas las fichas libres
	ld hl,0e301h		;6403   ; lo que ha pasado: 0 puertas, 1 game over, 2 en una puerta, 3 otra escena, 5 final, 6 MINIRA
	res 5,(hl)		;6406
	ret			;6408
final_ya:
	call calla_todo		;6409   ; silencio
	ld a,001h		;640c   ; la musica del final
	ld (0e31fh),a		;640e   ; una marca que nadie mira
	call suena		;6411
	ld bc,00100h		;6414   ; 256 cuadros mirando la escena
	call espera_bc		;6417   ; esos cuadros
	call borra_variables		;641a   ; todas las fichas libres
	call esconde_sprites		;641d   ; ningun sprite a la vista
	call borra_pantalla		;6420   ; pantalla en blanco
	xor a			;6423
	call tine_letras		;6424   ; letras en negro: van a salir de la oscuridad
	ld de,064e9h		;6427   ; los textos
final_linea:
	ld a,(de)			;642a
	inc de			;642b   ; FF: ya esta todo
	inc a			;642c
	jp z,final_acaba		;642d
	dec a			;6430
	ld l,a			;6431   ; donde va
	ld a,(de)			;6432
	inc de			;6433
	ld h,a			;6434
final_letra:
	ld a,(de)			;6435
	inc de			;6436
	cp 05eh		;6437   ; 5E: fin de la linea
	jr z,final_linea		;6439
	cp 0feh		;643b   ; FE: espera a que la musica llegue a su sitio
	jr nz,final_mira_pagina		;643d
	push de			;643f
	xor a			;6440   ; la partitura lo pone a 1 cada vez que da la vuelta
	ld (0e2beh),a		;6441   ; la musica del final ha dado la vuelta, a cero
final_espera_musica:
	ld a,(0e2beh)		;6444   ; la musica del final ha dado la vuelta
	or a			;6447
	jr z,final_espera_musica		;6448
	call calla_todo		;644a   ; silencio
	ld a,006h		;644d   ; la musica del GAME OVER
	call suena		;644f
	pop de			;6452
	ld hl,0e301h		;6453   ; lo que ha pasado: 0 puertas, 1 game over, 2 en una puerta, 3 otra escena, 5 final, 6 MINIRA
	res 5,(hl)		;6456   ; las pausas, mas largas
	jr final_linea		;6458
final_mira_pagina:
	cp 05ch		;645a   ; 5C: fin de la pagina
	jr nz,final_pinta_letra		;645c
	push de			;645e
	call final_pagina		;645f
	pop de			;6462
	jr final_linea		;6463
final_pinta_letra:
	call escribe_vram		;6465
	inc hl			;6468
	jr final_letra		;6469
final_acaba:
	call prepara_vdp		;646b   ; los dibujos otra vez a su sitio
	jp a_la_portada		;646e
final_pagina:		; Enciende la pagina, la deja leer y la apaga
	ld b,006h		;6471   ; seis colores
	ld hl,064b3h		;6473
final_enciende:
	ld a,(hl)			;6476
	inc hl			;6477
	exx			;6478
	call tine_letras		;6479
	ld bc,00007h		;647c   ; siete cuadros cada uno
	call espera_bc		;647f   ; esos cuadros
	exx			;6482
	dec b			;6483
	jp nz,final_enciende		;6484
	ld hl,0e301h		;6487   ; E301 bit 5: aun no ha acabado la musica
	bit 5,(hl)		;648a
	jr nz,final_corta		;648c
	ld bc,00100h		;648e   ; 256 cuadros para la ultima
	jr final_lee		;6491
final_corta:
	ld bc,000a0h		;6493   ; 160 para las demas
final_lee:
	call espera_bc		;6496   ; esos cuadros
	ld b,006h		;6499   ; y otros seis hasta el negro
	ld hl,064b9h		;649b
final_apaga:
	ld a,(hl)			;649e
	inc hl			;649f
	exx			;64a0
	call tine_letras		;64a1
	ld bc,00007h		;64a4
	call espera_bc		;64a7   ; esos cuadros
	exx			;64aa
	dec b			;64ab
	jp nz,final_apaga		;64ac
	call borra_pantalla		;64af   ; pantalla en blanco
	ret			;64b2

; ----------------------------------------------------------------------
; DATOS colores_final: Negro, azul, celeste, cian, gris y blanco; y de vuelta
;   0x64b3..0x64bf  (12 bytes)
DATA_colores_final:
	defb 000h,040h,050h,070h,0e0h,0f0h	; 64b3
	defb 0f0h,0e0h,070h,050h,040h,000h	; 64b9

; ======================================================================
; CODIGO 0x64bf..0x64e9  (42 bytes)
; ======================================================================


tine_letras:		; El color A en las letras de los tres tercios
	ld e,a			;64bf   ; guarda el color
	ld hl,02100h		;64c0   ; de la 20 a la 5A
	ld bc,001d8h		;64c3   ; 59 letras de ocho lineas
	call rellena_vram		;64c6
	ld a,e			;64c9
	ld hl,02900h		;64ca   ; el segundo tercio
	ld bc,001d8h		;64cd
	call rellena_vram		;64d0
	ld a,e			;64d3
	ld hl,03100h		;64d4   ; y el tercero
	ld bc,001d8h		;64d7
	call rellena_vram		;64da
	ret			;64dd
espera_bc:		; BC cuadros
	push bc			;64de
	call espera_cuadro		;64df   ; un cuadro
	pop bc			;64e2
	dec bc			;64e3
	ld a,b			;64e4
	or c			;64e5
	jr nz,espera_bc		;64e6
	ret			;64e8

; ----------------------------------------------------------------------
; DATOS textos_final: El final y los creditos. Cada linea: direccion en la
;   pantalla y letras; 5E acaba la linea, 5C la pagina, FE espera a la musica
;   y FF se acabo
;   0x64e9..0x6659  (368 bytes)
DATA_textos_final:
	defb 029h,039h,043h,04fh,04eh,047h,052h,041h,054h,055h,04ch,041h,054h,049h,04fh,04eh,053h,021h,05eh	; 64e9  )9CONGRATULATIONS!^
	defb 0a8h,039h,059h,04fh,055h,020h,046h,04fh,055h,04eh,044h,020h,04dh,049h,04eh,049h,052h,041h,02eh,05ch	; 64fc  .9YOU FOUND MINIRA.\
	defb 06dh,039h,053h,054h,041h,046h,046h,05ch	; 6510  m9STAFF\
	defb 02ah,039h,050h,052h,04fh,047h,052h,041h,04dh,04dh,045h,044h,020h,042h,059h,05eh	; 6518  *9PROGRAMMED BY^
	defb 08bh,039h,057h,041h,04fh,020h,049h,053h,048h,049h,04dh,041h,052h,055h,05ch	; 6528  .9WAO ISHIMARU\
	defb 026h,039h,043h,048h,041h,052h,041h,043h,054h,045h,052h,020h,044h,045h,053h,049h,047h,04eh,045h,044h,020h,042h,059h,05eh	; 6537  &9CHARACTER DESIGNED BY^
	defb 08bh,039h,04ah,041h,04eh,020h,054h,045h,052h,041h,04dh,04fh,054h,04fh,05ch	; 654f  .9JAN TERAMOTO\
	defb 02bh,039h,050h,052h,04fh,044h,055h,043h,045h,044h,020h,042h,059h,05eh	; 655e  +9PRODUCED BY^
	defb 085h,039h,057h,041h,04fh,020h,04ah,041h,04eh,020h,026h,020h,050h,041h,043h,020h,046h,055h,04ah,049h,053h,048h,049h,04dh,041h,05ch	; 656c  .9WAO JAN & PAC FUJISHIMA\
	defb 029h,039h,04dh,055h,053h,049h,043h,020h,043h,04fh,04dh,050h,04fh,053h,045h,044h,020h,042h,059h,05eh	; 6586  )9MUSIC COMPOSED BY^
	defb 08bh,039h,04dh,02eh,04dh,049h,059h,041h,04dh,04fh,054h,04fh,05ch	; 659a  .9M.MIYAMOTO\
	defb 02ch,039h,048h,045h,04ch,050h,045h,044h,020h,042h,059h,05eh	; 65a7  ,9HELPED BY^
	defb 08ch,039h,04ch,055h,04eh,041h,052h,049h,041h,04eh,05ch	; 65b3  .9LUNARIAN\
	defb 027h,039h,053h,04fh,055h,04eh,044h,020h,050h,052h,04fh,047h,052h,041h,04dh,04dh,045h,044h,020h,042h,059h,05eh	; 65be  '9SOUND PROGRAMMED BY^
	defb 08ch,039h,04ah,045h,04dh,049h,04eh,049h,020h,048h,049h,052h,04fh,04eh,04fh,05ch	; 65d4  .9JEMINI HIRONO\
	defb 02bh,039h,044h,049h,052h,045h,043h,054h,045h,044h,020h,042h,059h,05eh	; 65e4  +9DIRECTED BY^
	defb 08bh,039h,04dh,04fh,04fh,020h,04eh,049h,049h,054h,041h,04eh,049h,05ch	; 65f2  .9MOO NIITANI\
	defb 029h,039h,047h,041h,04dh,045h,020h,044h,045h,053h,049h,047h,04eh,045h,044h,020h,042h,059h,05eh	; 6600  )9GAME DESIGNED BY^
	defb 08dh,039h,043h,04fh,04dh,050h,049h,04ch,045h,05ch	; 6613  .9COMPILE\
	defb 02bh,039h,050h,052h,045h,053h,045h,04eh,054h,045h,044h,020h,042h,059h,05eh	; 661d  +9PRESENTED BY^
	defb 084h,039h,054h,04fh,048h,04fh,020h,043h,049h,04eh,045h,046h,049h,04ch,045h,02dh,053h,04fh,046h,054h,020h,04ch,049h,042h,052h,041h,052h,059h,05ch	; 662c  .9TOHO CINEFILE-SOFT LIBRARY\
	defb 000h,000h,0feh	; 6649
	defb 06bh,039h,047h,041h,04dh,045h,020h,04fh,056h,045h,052h,05ch	; 664c  k9GAME OVER\
	defb 0ffh	; 6658

; ======================================================================
; CODIGO 0x6659..0x6831  (472 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA PORTADA Y EL MENU =====
; ----------------------------------------------------------------------
portada:
	call apaga_pantalla		;6659   ; a oscuras mientras se pinta
portada_ya:
	ld a,(0e000h)		;665c   ; la interrupcion no toca la VRAM
	set 2,a		;665f
	res 0,a		;6661   ; y vuelve el sonido
	ld (0e000h),a		;6663   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	call borra_variables		;6666   ; todas las fichas libres
	call esconde_sprites		;6669   ; ningun sprite a la vista
	call borra_pantalla		;666c   ; pantalla en blanco
	call pinta_puntos		;666f   ; los puntos de la ultima partida
	call pinta_record		;6672   ; y el record
	ld hl,(0e302h)		;6675   ; el marcador entero, a la pila: la zona de abajo se va a usar de almacen
	ld bc,(0e304h)		;6678   ; los puntos, el byte alto
	ld de,(0e306h)		;667c   ; el record, el byte de en medio
	push hl			;6680
	push bc			;6681
	push de			;6682
	ld hl,(0e305h)		;6683   ; el record
	ld bc,(0e307h)		;6686   ; el record, el byte alto
	ld de,(0e309h)		;668a   ; lo que hay detras del record
	push hl			;668e
	push bc			;668f
	push de			;6690
	ld a,(0e000h)		;6691   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	set 2,a		;6694
	ld (0e000h),a		;6696   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	call escenas_a_ram		;6699   ; las escenas del editor, de la VRAM a la RAM: la portada les pisa el sitio
	ld hl,07fe3h		;669c   ; el titulo, en el primer tercio
	ld de,00000h		;669f
	ld bc,00160h		;66a2
	call ram_a_vram		;66a5   ; a la VRAM
	ld hl,07bc3h		;66a8   ; el dibujo grande, en el segundo
	ld de,00b80h		;66ab
	ld bc,00420h		;66ae
	call ram_a_vram		;66b1   ; a la VRAM
	ld hl,07bc3h		;66b4   ; y otra vez en el tercero
	ld de,01380h		;66b7
	ld bc,00420h		;66ba
	call ram_a_vram		;66bd   ; a la VRAM
	ld de,01760h		;66c0   ; tres letras del marco
	ld hl,06bdfh		;66c3
	ld bc,00018h		;66c6
	call ram_a_vram		;66c9   ; a la VRAM
	call colores_portada		;66cc   ; los colores
	ld a,0a0h		;66cf   ; amarillo
	ld hl,02000h		;66d1
	ld bc,00098h		;66d4
	call rellena_vram		;66d7   ; 19 letras: el titulo
	ld a,0f0h		;66da   ; blanco
	ld hl,02098h		;66dc
	ld bc,000b8h		;66df
	call rellena_vram		;66e2   ; y las de debajo
	ld hl,02150h		;66e5
	ld bc,00010h		;66e8
	ld a,00ah		;66eb
	call rellena_vram		;66ed
	ld b,006h		;66f0   ; los seis primeros textos: el titulo y lo de debajo
	ld hl,0694fh		;66f2
	call pinta_textos		;66f5
	ld b,004h		;66f8   ; cuatro mas: el marcador
	ld hl,06961h		;66fa
	call pinta_textos		;66fd
	call pinta_portada		;6700   ; el dibujo grande
	call enciende_pantalla		;6703   ; ya se puede ver
	ld a,(0e300h)		;6706   ; lo que se este apretando no cuenta
	ld b,a			;6709
	ld a,(0e317h)		;670a   ; la direccion del mando
	ld c,a			;670d
	exx			;670e
portada_espera:
	call lee_mando		;670f   ; mando y teclas
	ld a,(0e300h)		;6712   ; los dos botones
	and 030h		;6715
	cp 030h		;6717
	jr z,portada_espera		;6719   ; ninguno
portada_suelta:
	call lee_mando		;671b   ; mando y teclas
	ld a,(0e300h)		;671e   ; el mando
	and 030h		;6721
	cp 030h		;6723
	jr nz,portada_suelta		;6725   ; hasta soltarlo
	exx			;6727
	ld a,b			;6728
	ld (0e300h),a		;6729   ; el mando
	ld a,c			;672c
	ld (0e317h),a		;672d   ; la direccion del mando
	call borra_portada		;6730   ; fuera el dibujo
	call escenas_a_vram		;6733   ; y las escenas del editor, otra vez a la VRAM
	pop de			;6736   ; el marcador, a su sitio
	pop bc			;6737
	pop hl			;6738
	ld (0e305h),hl		;6739   ; el record
	ld (0e307h),bc		;673c   ; el record, el byte alto
	ld (0e309h),de		;6740   ; lo que hay detras del record
	pop de			;6744
	pop bc			;6745
	pop hl			;6746
	ld (0e302h),hl		;6747   ; los puntos
	ld (0e304h),bc		;674a   ; los puntos, el byte alto
	ld (0e306h),de		;674e   ; el record, el byte de en medio
	ld a,(0e000h)		;6752   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	set 1,a		;6755   ; sin pausa
	res 2,a		;6757
	ld (0e000h),a		;6759   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	ld b,009h		;675c   ; el titulo, las tres opciones
	ld hl,0694fh		;675e
	call pinta_textos		;6761
	xor a			;6764
	ld (0e30ah),a		;6765   ; la escena, a cero
	ld (0e301h),a		;6768   ; lo que ha pasado: 0 puertas, 1 game over, 2 en una puerta, 3 otra escena, 5 final, 6 MINIRA
	ld a,003h		;676b   ; tres vidas, por si se elige probar
	ld (0e30fh),a		;676d   ; las vidas
	ld ix,0e001h		;6770   ; la mano que senala es la ficha de Gojira
	xor a			;6774
	ld (ix+002h),0fch		;6775   ; su dibujo
	ld (0e32dh),a		;6779   ; la primera opcion
	ld (ix+003h),a		;677c   ; el color
	ld (0e319h),a		;677f   ; la casilla que se pone, por cuatro
	ld (0e35dh),a		;6782   ; lo que lleva apretado
	inc a			;6785
	ld (ix+005h),a		;6786   ; el tipo
	ld (0e35bh),a		;6789   ; con que ritmo se repiten las teclas
	ld (ix+000h),078h		;678c   ; a su altura
	ld (ix+001h),040h		;6790   ; su X
	set 7,(ix+004h)		;6794   ; en pantalla
	ld a,0d0h		;6798
	ld hl,03b00h		;679a
	call escribe_vram		;679d
	ld hl,08c55h		;67a0   ; la mano no esta entre los dibujos del juego: se pone encima del ultimo
	ld de,01fe0h		;67a3
	ld bc,00020h		;67a6
	call ram_a_vram		;67a9   ; a la VRAM
menu:
	call lee_mando_con_repeticion		;67ac   ; con repeticion al dejar apretado
	call lee_mando		;67af   ; mando y teclas
	ld a,(0e35ah)		;67b2   ; lo recien apretado
	bit 0,a		;67b5   ; arriba
	call nz,menu_sube		;67b7
	bit 1,a		;67ba   ; abajo
	call nz,menu_baja		;67bc
	ld a,(0e300h)		;67bf   ; el mando
	and 030h		;67c2   ; los dos botones
	cp 030h		;67c4
	jr nz,menu_elegido		;67c6   ; alguno: elegido
	ld a,(ix+003h)		;67c8   ; la mano cambia de color sin parar
	inc a			;67cb
	and 00fh		;67cc
	ld (ix+003h),a		;67ce   ; el color
	call con_interrupcion		;67d1   ; ya puede entrar la interrupcion
	ei			;67d4
	halt			;67d5
	di			;67d6
	call sin_interrupcion		;67d7   ; que la interrupcion no toque el VDP mientras tanto
	jr menu		;67da
menu_sube:
	ld a,(0e32dh)		;67dc   ; la opcion del menu
	or a			;67df
	jp z,menu_mueve		;67e0   ; ya esta en la primera
	dec a			;67e3
menu_mueve:
	ld (0e32dh),a		;67e4   ; la opcion del menu
	inc a			;67e7
	ld b,a			;67e8
	ld a,068h		;67e9   ; 104 puntos, y 16 por opcion
	ld c,010h		;67eb
menu_mueve_16:
	add a,c			;67ed
	dec b			;67ee
	jp nz,menu_mueve_16		;67ef
	ld (ix+000h),a		;67f2   ; su Y
	ret			;67f5
menu_baja:
	ld a,(0e32dh)		;67f6   ; la opcion del menu
	cp 002h		;67f9   ; no hay mas que tres
	jp nc,menu_mueve		;67fb
	inc a			;67fe
	jr menu_mueve		;67ff
menu_elegido:
	ld a,(ix+003h)		;6801   ; el color
	inc a			;6804
	and 00fh		;6805
	ld (ix+003h),a		;6807   ; el color
	call espera_cuadro		;680a   ; un cuadro
	call lee_mando		;680d   ; mando y teclas
	ld a,(0e300h)		;6810   ; el mando
	and 030h		;6813
	cp 030h		;6815   ; hasta soltar el boton
	jr nz,menu_elegido		;6817
	ld a,(0e32dh)		;6819   ; la opcion del menu
	ld hl,06831h		;681c   ; una rutina por opcion
	ld (ix+005h),000h		;681f   ; fuera la mano
	res 7,(ix+004h)		;6823
salta_a_tabla:		; HL: la tabla; A: la entrada
	add a,a			;6827   ; dos bytes por entrada
	ld d,000h		;6828
	ld e,a			;682a
	add hl,de			;682b   ; el sitio en la tabla
	ld e,(hl)			;682c
	inc hl			;682d
	ld d,(hl)			;682e
	ex de,hl			;682f   ; HL, la rutina
	jp (hl)			;6830   ; su "ret" vuelve a quien haya llamado al menu

; ----------------------------------------------------------------------
; DATOS tabla_menu: GAME, EDIT y USER'S GAME
;   0x6831..0x6837  (6 bytes)
DATA_tabla_menu:
	defw 06866h,06837h,0685eh	; 6831  -> menu_game menu_edit menu_users_game

; ======================================================================
; CODIGO 0x6837..0x68f8  (193 bytes)
; ======================================================================


menu_edit:
	call apaga_pantalla		;6837   ; a oscuras mientras se pinta
	call borra_pantalla		;683a   ; pantalla en blanco
	call dibujos_de_juego		;683d   ; los dibujos de la partida
	res 7,(ix+004h)		;6840
	ld (ix+005h),000h		;6844   ; el tipo
	ld a,001h		;6848
	ld (0e365h),a		;684a   ; las escenas son las de la VRAM
	call esconde_sprites		;684d   ; ningun sprite a la vista
	ld a,(0e000h)		;6850   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	set 0,a		;6853   ; sin sonido
	ld (0e000h),a		;6855   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	call editor		;6858
	jp portada_ya		;685b   ; al salir, otra vez la portada
menu_users_game:		; Una partida con las escenas del editor
	ld a,001h		;685e
	ld (0e365h),a		;6860   ; las de la VRAM
	xor a			;6863
	jr empieza_partida		;6864
menu_game:
	xor a			;6866
	ld (0e365h),a		;6867   ; las del cartucho
empieza_partida:
	ld hl,0e302h		;686a   ; los puntos, a cero
	ld (hl),a			;686d
	ld de,0e303h		;686e   ; los puntos, el byte de en medio
	ld bc,00002h		;6871
	ldir		;6874
	ld (0e30ah),a		;6876   ; escena 0
	ld a,(0e000h)		;6879   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	res 1,a		;687c   ; ya se puede pausar
	ld (0e000h),a		;687e   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	call apaga_pantalla		;6881   ; a oscuras mientras se pinta
	call borra_pantalla		;6884   ; pantalla en blanco
pantalla_de_juego:
	call dibujos_de_juego		;6887
	ld b,006h		;688a   ; TOP, SCORE, los dos ceros de detras, LIFE y la barra
	ld hl,06961h		;688c
	call pinta_textos		;688f
	call pinta_puntos		;6892   ; al marcador
	call pinta_record		;6895
	call pinta_vidas		;6898
	call energia_llena		;689b
	call borra_variables		;689e   ; todas las fichas libres
	call esconde_sprites		;68a1   ; ningun sprite a la vista
	ret			;68a4
pinta_textos:		; B textos de la lista HL. Cada uno: cuantas letras, donde van y las letras
	push bc			;68a5
	ld e,(hl)			;68a6   ; donde esta el texto
	inc hl			;68a7
	ld d,(hl)			;68a8
	inc hl			;68a9
	push hl			;68aa
	ex de,hl			;68ab
	ld c,(hl)			;68ac   ; cuantas letras
	inc hl			;68ad
	ld b,000h		;68ae
	ld e,(hl)			;68b0   ; donde va
	inc hl			;68b1
	ld d,(hl)			;68b2
	inc hl			;68b3
	call ram_a_vram		;68b4   ; a la pantalla
	pop hl			;68b7
	pop bc			;68b8
	dec b			;68b9   ; quedan mas textos
	jp nz,pinta_textos		;68ba
	ret			;68bd
elige_escena_con_teclas:		; Con SELECT apretado, los cursores cambian el numero de la escena. Nadie la llama
	ld b,007h		;68be   ; las siete primeras filas del teclado
elige_escena_fila:
	ld a,b			;68c0
	dec a			;68c1
	call 00141h		;68c2   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	inc a			;68c5
	ret nz			;68c6   ; hay otra tecla apretada
	dec b			;68c7
	jp nz,elige_escena_fila		;68c8
	ld a,007h		;68cb
	call 00141h		;68cd   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 6,a		;68d0   ; SELECT
	ret nz			;68d2
	ld a,008h		;68d3
	call 00141h		;68d5   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	ld hl,0e30ah		;68d8   ; la escena
	bit 3,a		;68db   ; la fila 8, el bit 3
	jr z,elige_escena_menos		;68dd
	bit 2,a		;68df   ; y el 2
	jr z,elige_escena_mas		;68e1
	ret			;68e3
elige_escena_menos:
	xor 0f7h		;68e4   ; solo esa y ninguna mas
	ret nz			;68e6
	dec (hl)			;68e7
	jr elige_escena_espera		;68e8
elige_escena_mas:
	xor 0fbh		;68ea
	ret nz			;68ec
	inc (hl)			;68ed
	jr elige_escena_espera		;68ee
elige_escena_espera:
	ld e,001h		;68f0
	call espera_cuadros		;68f2
	jp pinta_numero_siguiente		;68f5

; ----------------------------------------------------------------------
; DATOS ld_b_1: "ld b,1": el principio que le falta a la rutina de detras, a
;   la que nadie llama
;   0x68f8..0x68fa  (2 bytes)
DATA_ld_b_1:
	defb 006h,001h	; 68f8

; ======================================================================
; CODIGO 0x68fa..0x694f  (85 bytes)
; ======================================================================


pinta_game_over:		; "GAME  OVER". Nadie la llama
	ld hl,0696dh		;68fa
	call pinta_textos		;68fd
	ret			;6900
pinta_round_over:		; "ROUND  OVER", un texto que no sale nunca. Nadie la llama
	ld b,001h		;6901
	ld hl,0696fh		;6903   ; "ROUND OVER"
	call pinta_textos		;6906
	ret			;6909
pinta_vidas:
	ld a,(0e32eh)		;690a   ; se esta probando una escena
	or a			;690d   ; en el editor, el numero de la escena
	jr nz,pinta_numero_escena		;690e
	jr pinta_vidas_ya		;6910
pinta_numero_escena:
	ld hl,03835h		;6912   ; arriba a la derecha
pinta_numero_siguiente:
	ld a,(0e30ah)		;6915   ; la escena
	cp 0ffh		;6918   ; por debajo de la primera
	jr z,escena_ultima		;691a
	cp 032h		;691c   ; por encima de la 50
	jr z,escena_primera		;691e
pinta_numero_ya:
	inc a			;6920   ; en pantalla empiezan en 1
	call numero_de_dos		;6921
pinta_vidas_ya:
	ld a,(0e32eh)		;6924   ; se esta probando una escena
	or a			;6927
	ret nz			;6928
	ld a,(0e30fh)		;6929   ; las vidas
	or a			;692c   ; ninguna
	jr z,pinta_vidas_numero		;692d
	dec a			;692f   ; la que se esta jugando no se cuenta
	cp 064h		;6930   ; 100 o mas
	jr nc,pinta_vidas_tope		;6932
pinta_vidas_numero:
	ld hl,03ae9h		;6934   ; fila 23, columna 9
	call numero_de_dos		;6937
	ret			;693a
pinta_vidas_tope:
	ld a,064h		;693b   ; como mucho, 99
	ld (0e30fh),a		;693d   ; las vidas
	ld a,063h		;6940
	jr pinta_vidas_numero		;6942
ret_suelto:		; Un "ret" al que no llega nadie
	ret			;6944
escena_ultima:
	ld a,031h		;6945   ; de la primera hacia atras, a la 50
	jr escena_da_la_vuelta		;6947
escena_primera:
	xor a			;6949
escena_da_la_vuelta:
	ld (0e30ah),a		;694a   ; la escena, a cero
	jr pinta_numero_ya		;694d

; ----------------------------------------------------------------------
; DATOS tabla_textos: Nueve textos de la portada y el menu, seis del marcador,
;   GAME OVER y ROUND OVER. Los usa 0x68A5
;   0x694f..0x6971  (34 bytes)
DATA_tabla_textos:
	defw 06971h,06984h,06994h,069a4h	; 694f  -> DATA_textos 0x6984 0x6994 0x69a4
	defw 069b7h,069c5h,069d3h,069dah	; 6957
	defw 069e1h,069efh,069f5h,069fdh	; 695f
	defw 06a01h,06a05h,06a0ch,06a14h	; 6967
	defw 06a21h	; 696f

; ----------------------------------------------------------------------
; DATOS textos: Los textos: cuantas letras, donde van y las letras
;   0x6971..0x6a2e  (189 bytes)
DATA_textos:
	defb 010h,048h,038h,02ah,02ah,02ah,001h,002h,02ah,02ah,02bh,001h,002h,00ah,02ah,02ah,00bh,00ch,00dh	; 6971  .H8***..**+...**...
	defb 00dh,06bh,038h,02ah,020h,010h,010h,00fh,02ah,020h,010h,010h,010h,010h,003h,004h	; 6984  .k8* ...* ......
	defb 00dh,08bh,038h,02ah,020h,012h,012h,011h,02ah,020h,012h,012h,012h,02ah,005h,006h	; 6994  ..8* ...* ...*..
	defb 010h,0a8h,038h,02ah,02ah,02ah,02ah,020h,02ah,02ah,02ah,009h,020h,02ah,02ah,02ah,009h,007h,008h	; 69a4  ..8**** ***. ***...
	defb 00bh,0cbh,038h,013h,014h,015h,016h,017h,018h,019h,01ah,01bh,01ch,01dh	; 69b7  ..8...........
	defb 00bh,0ebh,038h,01eh,01fh,021h,022h,023h,024h,025h,026h,027h,028h,029h	; 69c5  ..8..!"#$%&'()
	defb 004h,0eeh,039h,047h,041h,04dh,045h	; 69d3
	defb 004h,02eh,03ah,045h,044h,049h,054h	; 69da
	defb 00bh,06bh,03ah,055h,053h,045h,052h,027h,053h,020h,047h,041h,04dh,045h	; 69e1  .k:USER'S GAME
	defb 003h,002h,038h,054h,04fh,050h	; 69ef
	defb 005h,011h,038h,053h,043h,04fh,052h,045h	; 69f5  ..8SCORE
	defb 001h,00ch,038h,030h	; 69fd
	defb 001h,01dh,038h,030h	; 6a01
	defb 004h,0e4h,03ah,04ch,049h,046h,045h	; 6a05
	defb 005h,0ech,03ah,05bh,05ch,05dh,05eh,05fh	; 6a0c  ..:[\]^_
	defb 00ah,08bh,039h,047h,041h,04dh,045h,020h,020h,04fh,056h,045h,052h	; 6a14  ..9GAME  OVER
	defb 00ah,08bh,039h,052h,04fh,055h,04eh,044h,020h,04fh,056h,045h,052h	; 6a21  ..9ROUND OVER

; ======================================================================
; CODIGO 0x6a2e..0x6a54  (38 bytes)
; ======================================================================


pinta_portada:		; La pantalla de la portada, letra a letra desde la fila 8
	ld de,06a54h		;6a2e
	ld hl,03900h		;6a31   ; fila 8
pinta_portada_letra:
	ld a,(de)			;6a34
	inc a			;6a35   ; FF: cuantas veces y que letra
	jr nz,pinta_portada_una		;6a36
	inc de			;6a38
	ld a,(de)			;6a39
	ld b,a			;6a3a
	inc de			;6a3b
	ld a,(de)			;6a3c
pinta_portada_repite:
	push af			;6a3d   ; guarda la letra
	call escribe_vram		;6a3e   ; y la pinta
	pop af			;6a41
	inc hl			;6a42
	dec b			;6a43   ; hasta B veces
	jp nz,pinta_portada_repite		;6a44
	jr pinta_portada_sigue		;6a47
pinta_portada_una:
	inc a			;6a49   ; FE: se acabo
	ret z			;6a4a
	dec a			;6a4b
	dec a			;6a4c
	call escribe_vram		;6a4d
	inc hl			;6a50
pinta_portada_sigue:
	inc de			;6a51
	jr pinta_portada_letra		;6a52

; ----------------------------------------------------------------------
; DATOS pantalla_portada: Las letras de la portada. FF, cuantas y cual es una
;   repeticion; FE acaba
;   0x6a54..0x6bdf  (395 bytes)
DATA_pantalla_portada:
	defb 0ffh,009h,020h,043h,04fh,050h,059h,052h,049h,047h,048h,054h,020h,040h,031h,039h	; 6a54  .. COPYRIGHT @19
	defb 038h,035h,0ffh,008h,020h,020h,020h,020h,054h,04fh,048h,04fh,020h,043h,049h,04eh	; 6a64  85..    TOHO CIN
	defb 045h,046h,049h,04ch,045h,02dh,053h,04fh,046h,054h,020h,04ch,049h,042h,052h,041h	; 6a74  EFILE-SOFT LIBRA
	defb 052h,059h,020h,020h,020h,020h,0ech,0ffh,01bh,0edh,0eeh,020h,020h,020h,0eah,0ffh	; 6a84  RY    .....   ..
	defb 01bh,0f3h,0ebh,020h,020h,020h,0eah,0ffh,004h,0f3h,0efh,0f0h,0ffh,005h,0f3h,080h	; 6a94  ...   ..........
	defb 095h,096h,097h,098h,081h,0ffh,00ah,0f3h,0ebh,020h,020h,020h,0eah,0ffh,004h,0f3h	; 6aa4  .........   ....
	defb 0f1h,0f2h,0f3h,0f3h,08ah,099h,09ah,0aeh,0afh,0b0h,0b1h,0b2h,09bh,0ffh,004h,0f3h	; 6ab4  ................
	defb 070h,071h,072h,0f3h,0f3h,0f3h,0ebh,020h,020h,020h,0eah,0ffh,008h,0f3h,08bh,0b3h	; 6ac4  pqr....   ......
	defb 0b4h,0b5h,0a6h,0a7h,0a8h,0a9h,0bch,08ch,0f3h,0f3h,073h,074h,075h,076h,077h,0f3h	; 6ad4  ..........stuvw.
	defb 0f3h,0ebh,020h,020h,020h,0eah,0ffh,007h,0f3h,087h,09fh,0b6h,0b7h,0b8h,0aah,0abh	; 6ae4  ..   ...........
	defb 0ach,0adh,0bdh,09ch,08dh,0f3h,0f3h,078h,079h,07ah,0f3h,0f3h,0f3h,0ebh,020h,020h	; 6af4  .......xyz....  
	defb 020h,0eah,0ffh,007h,0f3h,088h,0beh,0bfh,0c5h,0c0h,0c1h,0c2h,0c3h,0c4h,0c5h,0c6h	; 6b04   ...............
	defb 08eh,0f3h,0f3h,07bh,07ch,07dh,0f3h,0f3h,0f3h,0ebh,020h,020h,020h,0eah,0ffh,004h	; 6b14  ...{|}....   ...
	defb 0f3h,082h,0b9h,0a0h,089h,0c7h,0c8h,0c9h,0cah,0cbh,0cbh,0cbh,0cbh,0cbh,0cdh,0ceh	; 6b24  ................
	defb 08fh,0f3h,0f3h,07eh,0f3h,070h,071h,072h,0ebh,020h,020h,020h,0eah,0ffh,004h,0f3h	; 6b34  ...~.pqr.   ....
	defb 083h,0bah,0bbh,0a2h,0cfh,0d0h,0d1h,0d2h,0c5h,0c5h,0c5h,0c5h,0c5h,0d3h,0d4h,090h	; 6b44  ................
	defb 0f3h,0f3h,07eh,073h,074h,075h,076h,0ebh,020h,020h,020h,0eah,0ffh,004h,0f3h,084h	; 6b54  ..~stuv.   .....
	defb 0a1h,0c5h,0d5h,0d6h,0d7h,0c5h,0d8h,0c5h,0c5h,0c5h,0c5h,0c5h,0dah,091h,0f3h,0f3h	; 6b64  ................
	defb 0f3h,07eh,0f3h,078h,079h,07ah,0ebh,020h,020h,020h,0eah,0ffh,005h,0f3h,085h,0d9h	; 6b74  .~.xyz.   ......
	defb 0c5h,0c5h,0dbh,0dch,0ddh,0deh,0c5h,0c5h,0c5h,0c5h,0e3h,0e4h,092h,0f3h,0f3h,07eh	; 6b84  ...............~
	defb 0f3h,07bh,07ch,07dh,0ebh,020h,020h,020h,0eah,0ffh,006h,0f3h,086h,0dfh,0c5h,0c5h	; 6b94  .{|}.   ........
	defb 0e1h,0c5h,0e5h,0c5h,0c5h,0c5h,0c5h,0e9h,0c5h,09dh,093h,0f3h,07eh,0f3h,0f3h,07eh	; 6ba4  ............~..~
	defb 0f3h,0ebh,020h,020h,020h,0eah,070h,071h,072h,070h,071h,071h,072h,0e0h,0c5h,0c5h	; 6bb4  ..   .pqrpqqr...
	defb 0c5h,0e2h,0a4h,0a5h,0e6h,0e7h,0c5h,0c5h,0e8h,0a3h,09eh,094h,07fh,071h,070h,07fh	; 6bc4  .............qp.
	defb 072h,0ebh,020h,020h,020h,0ech,0ffh,01bh,0edh,0eeh,0feh	; 6bd4  r.   ......

; ----------------------------------------------------------------------
; DATOS marco_portada: Tres letras del marco del dibujo: EC, ED y EE
;   0x6bdf..0x6bf7  (24 bytes)
DATA_marco_portada:
	defb 003h,003h,000h,000h,000h,000h,000h,000h	; 6bdf  ........
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h	; 6be7  ........
	defb 0c0h,0c0h,000h,000h,000h,000h,000h,000h	; 6bef  ........

; ----------------------------------------------------------------------
; DATOS registros_repetidos: Otra copia de los ocho registros del VDP que hay
;   en 0x8231, y cuatro FF. No la lee nadie
;   0x6bf7..0x6c03  (12 bytes)
DATA_registros_repetidos:
	defb 002h,082h,00eh,0ffh,003h,076h,003h,001h	; 6bf7  .....v..
	defb 0ffh,0ffh,0ffh,0ffh	; 6bff

; ----------------------------------------------------------------------
; DATOS dibujos_sprites: Cuarenta dibujos de 16 x 16, 32 bytes cada uno.
;   0x824F dice que numero lleva cada uno y si va tambien en espejo
;   0x6c03..0x7103  (1280 bytes)
DATA_dibujos_sprites:
	defb 000h,00fh,03bh,0fbh,0fbh,00fh,01fh,0ffh,07dh,03eh,03fh,01fh,01dh,01bh,07bh,07ch	; 6c03  ..;.....}>?...{|
	defb 008h,09ch,0ech,0e8h,0f6h,0f7h,07ah,0b8h,0bdh,0bdh,07ch,0fdh,0fdh,0feh,0fah,007h	; 6c13  ......z...|.....
	defb 00fh,03bh,0fbh,0fbh,00fh,0ffh,07fh,01bh,03bh,03bh,03ch,01fh,0ffh,0f1h,003h,003h	; 6c23  .;......;;<.....
	defb 09ch,0dch,0ech,0f2h,0f3h,0fbh,0fah,079h,07bh,07ch,0fdh,0fdh,0fch,0ffh,0fah,0f8h	; 6c33  .......y{|......
	defb 00fh,07bh,07bh,01bh,00fh,01fh,07fh,03bh,01bh,01bh,01ch,01fh,01fh,03dh,07bh,07bh	; 6c43  .{{....;.....={{
	defb 09ch,0dch,0ech,0f3h,0f3h,0fah,0f9h,07bh,07bh,07ch,0fdh,0fdh,0fch,0feh,0fah,0fbh	; 6c53  .......{{|......
	defb 003h,007h,00eh,00eh,01fh,01fh,03eh,07eh,0feh,0dfh,01eh,03eh,07fh,0feh,0fbh,079h	; 6c63  ......>~...>...y
	defb 080h,0c0h,0e0h,0e0h,0f0h,0f6h,0feh,0fch,0f8h,0f8h,0fch,0feh,0feh,0dfh,080h,0c0h	; 6c73  ................
	defb 000h,003h,00fh,00eh,01eh,0dfh,0ffh,07eh,03eh,03fh,03fh,07eh,0feh,0f7h,002h,007h	; 6c83  .......~>??~....
	defb 000h,080h,0e0h,0e0h,0f0h,0f0h,0f8h,0fch,0feh,0f6h,0f0h,0f8h,0fch,0feh,0beh,03ch	; 6c93  ...............<
	defb 000h,000h,000h,000h,003h,001h,006h,003h,001h,000h,000h,000h,000h,000h,000h,000h	; 6ca3  ................
	defb 000h,060h,0b0h,0cch,05eh,0beh,06eh,047h,017h,07fh,03fh,000h,000h,000h,000h,000h	; 6cb3  .`..^.nG..?.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cc3  ................
	defb 010h,078h,0fah,0ffh,0fch,07ch,038h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cd3  .x...|8.........
	defb 02fh,031h,0f5h,0f9h,00fh,0f7h,076h,001h,03bh,03bh,038h,00dh,075h,079h,003h,003h	; 6ce3  /1....v.;;8.uy..
	defb 060h,060h,040h,050h,010h,078h,078h,078h,07ch,01ch,0ech,0f4h,0f4h,0f6h,0fbh,0f8h	; 6cf3  ``@P.xxx|.......
	defb 000h,02fh,031h,0f5h,0f9h,00fh,0f7h,076h,002h,077h,07bh,03ch,03dh,003h,07bh,07ch	; 6d03  ./1....v.w{<=.{|
	defb 000h,060h,060h,040h,040h,010h,078h,038h,0dch,06ch,074h,0f4h,0f4h,0feh,0fah,003h	; 6d13  .``@@.x8.lt.....
	defb 02fh,0f1h,0f5h,019h,00fh,017h,0fah,0f9h,007h,01bh,018h,01dh,01dh,00dh,073h,07bh	; 6d23  /.............s{
	defb 060h,060h,040h,050h,010h,078h,078h,078h,07ch,01ch,0ech,0f4h,0f4h,0f6h,0fah,0fbh	; 6d33  ``@P.xxx|.......
	defb 003h,007h,00ch,012h,01fh,01fh,02eh,06eh,0eeh,0dfh,00fh,036h,071h,0fbh,0fbh,079h	; 6d43  .......n...6q..y
	defb 080h,0c0h,060h,090h,0f0h,0f6h,0eeh,0ech,0e0h,0d8h,0bch,0beh,03eh,0dfh,080h,0c0h	; 6d53  ..`.........>...
	defb 000h,000h,003h,00fh,00ch,0d2h,0efh,06fh,00eh,036h,03ah,07bh,0fah,0f5h,003h,007h	; 6d63  .......o.6:{....
	defb 000h,000h,080h,0e0h,060h,090h,0e8h,0ech,0eeh,0f6h,0c0h,0d8h,0bch,03eh,0beh,03ch	; 6d73  ....`........>.<
	defb 001h,001h,003h,006h,01fh,008h,007h,000h,006h,0bah,0f7h,07fh,00fh,01eh,07eh,0c0h	; 6d83  ..............~.
	defb 0a0h,0fch,06eh,0f7h,0efh,0c7h,087h,007h,0c3h,023h,0b9h,03fh,07fh,01fh,001h,000h	; 6d93  ..n......#.?....
	defb 000h,000h,000h,000h,000h,000h,000h,03eh,0ffh,0beh,0beh,0bfh,07fh,07fh,07fh,06dh	; 6da3  .......>.......m
	defb 000h,000h,000h,000h,000h,001h,005h,005h,087h,0deh,0fch,070h,04ch,0beh,0bfh,0b9h	; 6db3  ...........pL...
	defb 000h,000h,001h,001h,003h,006h,01fh,008h,007h,03bh,0f7h,0ffh,00fh,0feh,01ch,000h	; 6dc3  .........;......
	defb 000h,000h,0a0h,0f0h,068h,0f6h,0efh,0dfh,087h,0c3h,0bfh,03fh,07fh,01fh,001h,000h	; 6dd3  ....h......?....
	defb 000h,000h,000h,000h,01ch,0ffh,07fh,07fh,0bfh,0beh,0fdh,0fbh,0ffh,0ffh,0ffh,03ch	; 6de3  ...............<
	defb 000h,000h,000h,000h,000h,000h,0c0h,0f0h,000h,0deh,0feh,0f0h,0cch,0feh,0ffh,0f9h	; 6df3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,0bah,0f7h,07fh,007h,01eh,07eh,0c0h	; 6e03  ..............~.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,030h,078h,081h,03fh,07fh,0ffh,0ffh,000h	; 6e13  ........0x.?....
	defb 020h,030h,03ch,03eh,03fh,03fh,03fh,03fh,03fh,03eh,0edh,0fbh,0ffh,0ffh,0ffh,0fch	; 6e23   0<>?????>......
	defb 000h,000h,000h,080h,0f0h,0e0h,0c0h,080h,000h,0dch,0feh,0f2h,0cdh,0feh,0ffh,0f9h	; 6e33  ................
	defb 000h,000h,000h,007h,00ch,00dh,00ch,00fh,077h,078h,03fh,01fh,00fh,00fh,03eh,03eh	; 6e43  ........wx?...>>
	defb 000h,000h,000h,070h,098h,0d8h,098h,0f8h,077h,00fh,0feh,0fch,0f8h,03ch,0fah,0fbh	; 6e53  ...p....w....<..
	defb 000h,000h,000h,007h,00ch,00dh,00ch,00fh,017h,038h,03fh,07fh,06fh,00fh,03eh,03eh	; 6e63  .........8?.o.>>
	defb 000h,000h,000h,070h,098h,0d8h,098h,0f8h,074h,00eh,0feh,0ffh,0fbh,03ch,0fah,0fbh	; 6e73  ...p....t....<..
	defb 000h,001h,003h,007h,08bh,07ah,03bh,0ffh,0feh,001h,007h,00dh,073h,003h,01eh,000h	; 6e83  .....z;.....s...
	defb 080h,080h,010h,0a8h,06ah,0fdh,06eh,05eh,0f3h,02dh,09eh,0dfh,0dfh,08fh,006h,00ch	; 6e93  ....j.n^.-......
	defb 000h,000h,001h,003h,007h,08bh,07ah,03bh,0ffh,0feh,001h,07eh,001h,001h,000h,003h	; 6ea3  ......z;...~....
	defb 000h,080h,080h,000h,090h,068h,0eah,07dh,05eh,0f3h,02dh,09eh,0dfh,0eeh,0dch,0e0h	; 6eb3  .....h.}^.-.....
	defb 000h,000h,000h,000h,000h,000h,000h,080h,08fh,0ebh,0a5h,0b6h,0ffh,0bfh,0a3h,0a1h	; 6ec3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0f8h,0fch,0feh,0ffh,079h,086h,0fah,0f6h	; 6ed3  ............y...
	defb 00fh,03fh,07fh,07fh,03fh,03fh,09fh,09fh,0efh,0a7h,0b7h,0ffh,0dfh,09bh,093h,000h	; 6ee3  .?..??..........
	defb 0ffh,0feh,0fch,0f8h,0f8h,0f8h,0f0h,0e0h,0e0h,0e0h,0e8h,0fch,0feh,0fbh,0f1h,000h	; 6ef3  ................
	defb 04fh,07bh,0fbh,0ffh,00fh,0ffh,07fh,01bh,03bh,03bh,038h,01fh,07fh,079h,003h,003h	; 6f03  O{......;;8..y..
	defb 01ch,0f8h,0f0h,0f8h,0dch,0e0h,0f0h,078h,078h,078h,0fch,0fch,0fch,0feh,0fbh,0f8h	; 6f13  .......xxx......
	defb 000h,04fh,07bh,0fbh,0ffh,00fh,0ffh,07fh,03bh,03dh,03eh,01fh,01fh,01bh,07bh,07ch	; 6f23  .O{.....;=>...{|
	defb 000h,08eh,0fch,0f8h,0dch,0eeh,0f0h,078h,0bch,0bch,07ch,0fch,0fch,0feh,0fah,003h	; 6f33  .......x..|.....
	defb 003h,0e7h,07fh,03eh,06fh,0dch,03fh,07ch,0ffh,0dch,01fh,03ch,07fh,0feh,0fbh,079h	; 6f43  ...>o.?|...<...y
	defb 08eh,0dch,0f8h,0eeh,0f0h,076h,0feh,07ch,0f8h,078h,0fch,07eh,0feh,0dfh,080h,0c0h	; 6f53  .....v.|.x.~....
	defb 0e0h,073h,03fh,0efh,01eh,0dfh,0fch,07fh,03ch,03fh,03ch,07fh,0fch,0f7h,002h,007h	; 6f63  .s?.....<?<.....
	defb 000h,08eh,0fch,0f8h,0ech,0f6h,078h,0fch,07eh,0f6h,070h,0f8h,07ch,0feh,0beh,03ch	; 6f73  ......x.~.p.|..<
	defb 03ch,062h,0c1h,049h,041h,0c1h,0c1h,0e3h,07fh,07dh,0eah,0f7h,0bfh,03dh,07eh,0ffh	; 6f83  <b.IA....}...=~.
	defb 078h,08ch,006h,026h,004h,004h,006h,08eh,0ffh,07bh,0b9h,0dch,0beh,07fh,006h,000h	; 6f93  x..&.....{......
	defb 000h,01eh,031h,060h,060h,064h,020h,031h,0ffh,0feh,0b5h,03bh,07dh,0feh,030h,000h	; 6fa3  ..1``d 1...;}.0.
	defb 000h,03ch,046h,082h,082h,093h,083h,0c7h,0feh,0beh,06eh,0dfh,0fdh,0bch,07eh,0ffh	; 6fb3  .<F.......n...~.
	defb 03ch,06eh,0dfh,05fh,07fh,0ffh,0ffh,0ffh,07fh,07dh,0eah,0f7h,0bfh,03dh,07eh,0ffh	; 6fc3  <n._.....}...=~.
	defb 078h,0dch,0f6h,0feh,0f4h,0fch,0feh,0feh,0ffh,07bh,0b9h,0dch,0beh,07fh,006h,000h	; 6fd3  x........{......
	defb 000h,01eh,03bh,06fh,07fh,06fh,03fh,03fh,0ffh,0feh,0b5h,03bh,07dh,0feh,030h,000h	; 6fe3  ..;o.o??...;}.0.
	defb 000h,03ch,076h,0fah,0fah,0ffh,0ffh,0ffh,0feh,0beh,06eh,0dfh,0fdh,0bch,07eh,0ffh	; 6ff3  .<v.......n...~.
	defb 003h,007h,00fh,00dh,01bh,01fh,02dh,06bh,0eeh,0d6h,016h,03bh,07ch,0fbh,0fbh,079h	; 7003  ......-k...;|..y
	defb 080h,0c0h,0e0h,0a0h,0d0h,0f6h,076h,0b4h,0f0h,0e8h,0dch,0deh,03eh,0dfh,080h,0c0h	; 7013  ......v.....>...
	defb 000h,003h,00fh,00fh,01dh,0dbh,0efh,06fh,02fh,02dh,02bh,076h,0f6h,0f7h,000h,007h	; 7023  .......o/-+v....
	defb 000h,080h,0e0h,0e0h,0f0h,0b0h,0d0h,0f4h,0f6h,0b6h,0d0h,0e8h,0dch,0deh,03eh,03ch	; 7033  ..............><
	defb 000h,007h,01bh,02fh,037h,04fh,05fh,04fh,05fh,057h,04fh,047h,022h,020h,018h,007h	; 7043  .../7O_O_WOG" ..
	defb 000h,0f0h,0ach,0f2h,0eah,0fdh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0aah,056h,00ch,0f0h	; 7053  .............V..
	defb 000h,000h,003h,01bh,00bh,000h,02eh,00fh,004h,044h,061h,07bh,022h,026h,014h,005h	; 7063  .........Da{"&..
	defb 000h,000h,0e0h,0e4h,082h,0deh,0dfh,01fh,03fh,00fh,005h,001h,008h,086h,0ech,0e0h	; 7073  ........?.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,056h,032h,000h,04ch,0e6h	; 7083  ...........V2.L.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,018h,040h,09ch,08ah,026h	; 7093  .......... .@..&
	defb 000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,092h,030h,002h,027h,090h,045h	; 70a3  ........ ..0.'.E
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,010h,044h,00eh,062h,035h,040h	; 70b3  ...........D.b5@
	defb 000h,000h,028h,010h,019h,032h,013h,085h,026h,030h,03bh,09dh,00eh,042h,0b1h,00ah	; 70c3  ..(..2..&0;..B..
	defb 020h,000h,082h,060h,030h,03ch,000h,0d4h,08ch,005h,0b8h,082h,057h,082h,0b9h,01ah	; 70d3   ..`0<......W...
	defb 000h,008h,000h,000h,008h,000h,040h,000h,004h,000h,000h,080h,008h,000h,020h,000h	; 70e3  ......@....... .
	defb 040h,001h,000h,080h,002h,000h,080h,000h,000h,011h,000h,000h,080h,000h,008h,082h	; 70f3  @...............

; ----------------------------------------------------------------------
; DATOS dibujos_letras: 148 letras de ocho bytes: numeros, abecedario y las
;   casillas de las escenas
;   0x7103..0x75a3  (1184 bytes)
DATA_dibujos_letras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7103  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 710b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7113  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 711b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7123  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 712b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7133  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 713b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7143  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 714b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7153  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 715b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7163  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 716b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7173  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 717b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7183  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 718b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7193  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 719b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 71a3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 71ab  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 71b3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 71bb  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 71c3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 71cb  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 71d3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 71db  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 71e3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 71eb  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 71f3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 71fb  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7203  ........
	defb 000h,038h,038h,038h,038h,000h,038h,038h	; 720b  .8888.88
	defb 000h,036h,036h,024h,000h,000h,000h,000h	; 7213  .66$....
	defb 000h,074h,074h,0feh,074h,0feh,074h,074h	; 721b  .tt.t.tt
	defb 000h,010h,0feh,0d0h,0feh,016h,0feh,010h	; 7223  ........
	defb 000h,0c6h,0ceh,01ch,038h,070h,0e6h,0c6h	; 722b  ....8p..
	defb 000h,070h,088h,052h,072h,0ech,0ech,072h	; 7233  .p.Rr..r
	defb 000h,038h,038h,020h,000h,000h,000h,000h	; 723b  .88 ....
	defb 000h,00ch,018h,038h,038h,038h,018h,00ch	; 7243  ...888..
	defb 000h,030h,018h,01ch,01ch,01ch,018h,030h	; 724b  .0.....0
	defb 000h,010h,054h,038h,0feh,038h,054h,010h	; 7253  ..T8.8T.
	defb 000h,038h,038h,038h,0feh,038h,038h,038h	; 725b  .888.888
	defb 000h,000h,000h,000h,038h,038h,030h,020h	; 7263  ....880 
	defb 000h,000h,000h,000h,07eh,000h,000h,000h	; 726b  ....~...
	defb 000h,000h,000h,000h,000h,070h,070h,070h	; 7273  .....ppp
	defb 000h,006h,00eh,01ch,038h,070h,0e0h,0c0h	; 727b  ....8p..
	defb 000h,038h,064h,0e2h,0e2h,0e2h,064h,038h	; 7283  .8d...d8
	defb 000h,038h,0f8h,038h,038h,038h,038h,0feh	; 728b  .8.8888.
	defb 000h,07ch,08eh,00eh,03ch,070h,0e0h,0feh	; 7293  .|..<p..
	defb 000h,07ch,08eh,00eh,03ch,00eh,08eh,07ch	; 729b  .|..<..|
	defb 000h,03ch,05ch,09ch,09ch,09ch,0feh,01ch	; 72a3  .<\.....
	defb 000h,0feh,080h,0fch,00eh,00eh,08eh,07ch	; 72ab  .......|
	defb 000h,03ch,060h,0fch,08eh,08eh,08eh,07ch	; 72b3  .<`....|
	defb 000h,0feh,08eh,00eh,01ch,038h,038h,038h	; 72bb  .....888
	defb 000h,07ch,0e2h,0f2h,07ch,09eh,08eh,07ch	; 72c3  .|..|..|
	defb 000h,07ch,0e2h,0e2h,07eh,00eh,08eh,07ch	; 72cb  .|..~..|
	defb 000h,000h,038h,038h,000h,038h,038h,000h	; 72d3  ..88.88.
	defb 000h,000h,038h,038h,000h,038h,038h,070h	; 72db  ..88.88p
	defb 000h,00eh,01ch,038h,070h,038h,01ch,00eh	; 72e3  ...8p8..
	defb 000h,000h,000h,07eh,000h,07eh,000h,000h	; 72eb  ...~.~..
	defb 000h,070h,038h,01ch,00eh,01ch,038h,070h	; 72f3  .p8...8p
	defb 000h,07ch,0ceh,00eh,01ch,038h,000h,038h	; 72fb  .|...8.8
	defb 000h,07ch,082h,0bah,0a2h,0bah,082h,07ch	; 7303  .|.....|
	defb 000h,07ch,08eh,08eh,08eh,0feh,08eh,08eh	; 730b  .|......
	defb 000h,0fch,0e2h,0e2h,0fch,0e2h,0e2h,0fch	; 7313  ........
	defb 000h,07ch,0e2h,0e0h,0e0h,0e0h,0e2h,07ch	; 731b  .|.....|
	defb 000h,0f8h,0e4h,0e2h,0e2h,0e2h,0e4h,0f8h	; 7323  ........
	defb 000h,0feh,0e0h,0e0h,0feh,0e0h,0e0h,0feh	; 732b  ........
	defb 000h,0feh,0e0h,0e0h,0feh,0e0h,0e0h,0e0h	; 7333  ........
	defb 000h,07ch,0e2h,0e0h,0eeh,0e2h,0e2h,07ch	; 733b  .|.....|
	defb 000h,0e2h,0e2h,0e2h,0feh,0e2h,0e2h,0e2h	; 7343  ........
	defb 000h,038h,038h,038h,038h,038h,038h,038h	; 734b  .8888888
	defb 000h,00eh,00eh,00eh,00eh,08eh,08eh,07ch	; 7353  .......|
	defb 000h,0e2h,0e4h,0e8h,0f0h,0e8h,0e4h,0e2h	; 735b  ........
	defb 000h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0feh	; 7363  ........
	defb 000h,0fch,0eah,0eah,0eah,0eah,0eah,0eah	; 736b  ........
	defb 000h,0fch,0e2h,0e2h,0e2h,0e2h,0e2h,0e2h	; 7373  ........
	defb 000h,07ch,0e2h,0e2h,0e2h,0e2h,0e2h,07ch	; 737b  .|.....|
	defb 000h,0fch,0e2h,0e2h,0e2h,0fch,0e0h,0e0h	; 7383  ........
	defb 000h,07ch,0e2h,0e2h,0e2h,0eah,0e6h,07ch	; 738b  .|.....|
	defb 000h,0fch,0e2h,0e2h,0e2h,0fch,0e2h,0e2h	; 7393  ........
	defb 000h,07ch,0e2h,0e0h,07ch,00eh,08eh,07ch	; 739b  .|..|..|
	defb 000h,0feh,038h,038h,038h,038h,038h,038h	; 73a3  ..888888
	defb 000h,0e2h,0e2h,0e2h,0e2h,0e2h,0e2h,07ch	; 73ab  .......|
	defb 000h,0e2h,0e2h,074h,074h,038h,038h,010h	; 73b3  ...tt88.
	defb 000h,0eah,0eah,0eah,0eah,0eah,0eah,07ch	; 73bb  .......|
	defb 000h,0c2h,0e4h,078h,038h,03ch,04eh,086h	; 73c3  ...x8<N.
	defb 000h,0e2h,0e2h,074h,038h,038h,038h,038h	; 73cb  ...t8888
	defb 000h,0feh,00eh,01ch,038h,070h,0e0h,0feh	; 73d3  ....8p..
	defb 000h,07ch,070h,070h,070h,070h,070h,07ch	; 73db  .|ppppp|
	defb 000h,0e2h,074h,038h,0feh,038h,0feh,038h	; 73e3  ..t8.8.8
	defb 000h,07ch,01ch,01ch,01ch,01ch,01ch,07ch	; 73eb  .|.....|
	defb 000h,010h,038h,06ch,000h,000h,000h,000h	; 73f3  ..8l....
	defb 000h,000h,000h,000h,000h,000h,000h,0feh	; 73fb  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7403  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 740b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7413  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 741b  ........
	defb 000h,007h,01bh,02fh,037h,04fh,05fh,04fh	; 7423  .../7O_O
	defb 05fh,057h,04fh,047h,022h,020h,018h,007h	; 742b  _WOG" ..
	defb 000h,0f0h,0ach,0f2h,0eah,0fdh,0fdh,0ffh	; 7433  ........
	defb 0ffh,0ffh,0ffh,0ffh,0aah,056h,00ch,0f0h	; 743b  .....V..
	defb 03fh,05fh,03fh,05fh,03fh,04fh,03fh,04bh	; 7443  ?_?_?O?K
	defb 037h,00fh,045h,01bh,005h,012h,001h,000h	; 744b  7.E.....
	defb 0ffh,037h,0c3h,075h,0e9h,0fdh,0dbh,0f1h	; 7453  .7.u....
	defb 0fbh,0bfh,0f9h,0edh,0ebh,0ffh,05bh,000h	; 745b  ......[.
	defb 029h,05dh,0ebh,000h,099h,0bfh,096h,08ch	; 7463  )]......
	defb 05ah,02dh,029h,028h,038h,018h,000h,000h	; 746b  Z-)(8...
	defb 009h,055h,0cbh,000h,0adh,02bh,096h,02ch	; 7473  .U...+.,
	defb 0d8h,010h,008h,000h,000h,000h,000h,000h	; 747b  ........
	defb 001h,02bh,0e5h,003h,004h,001h,003h,001h	; 7483  .+......
	defb 003h,058h,005h,001h,001h,001h,001h,001h	; 748b  .X......
	defb 080h,080h,080h,0e8h,09bh,026h,080h,080h	; 7493  .....&..
	defb 080h,080h,0d4h,020h,080h,0c0h,080h,080h	; 749b  ... ....
	defb 012h,0b6h,049h,0ffh,0cch,05ah,000h,0d7h	; 74a3  ..I..Z..
	defb 0ddh,077h,0b9h,0edh,06bh,0d5h,02ah,000h	; 74ab  .w..k.*.
	defb 012h,0b6h,049h,0ffh,0cch,05ah,000h,0d7h	; 74b3  ..I..Z..
	defb 0ddh,0f7h,0a9h,0edh,0ebh,095h,02ah,000h	; 74bb  ......*.
	defb 03fh,05fh,03fh,05fh,03fh,04fh,03fh,04bh	; 74c3  ?_?_?O?K
	defb 037h,00fh,045h,01bh,005h,012h,001h,000h	; 74cb  7.E.....
	defb 0ffh,037h,0c3h,075h,0e9h,0fdh,0dbh,0f1h	; 74d3  .7.u....
	defb 0fbh,0bfh,0f9h,0edh,0ebh,0ffh,05bh,000h	; 74db  ......[.
	defb 0ffh,080h,080h,07fh,080h,080h,080h,080h	; 74e3  ........
	defb 080h,080h,080h,07fh,080h,07fh,080h,07fh	; 74eb  ........
	defb 0ffh,005h,009h,0f1h,011h,011h,011h,011h	; 74f3  ........
	defb 011h,011h,011h,011h,011h,0d1h,011h,0ffh	; 74fb  ........
	defb 080h,080h,081h,083h,087h,08fh,09fh,083h	; 7503  ........
	defb 083h,083h,083h,083h,083h,080h,080h,0ffh	; 750b  ........
	defb 000h,080h,0c0h,0e0h,0f0h,0f8h,0fch,0e0h	; 7513  ........
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,000h,000h,0ffh	; 751b  ........
	defb 080h,080h,083h,083h,083h,083h,083h,083h	; 7523  ........
	defb 09fh,08fh,087h,083h,081h,080h,080h,0ffh	; 752b  ........
	defb 000h,000h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; 7533  ........
	defb 0fch,0f8h,0f0h,0e0h,0c0h,080h,000h,0ffh	; 753b  ........
	defb 080h,080h,081h,083h,087h,08fh,09fh,0bfh	; 7543  ........
	defb 09fh,08fh,087h,083h,081h,080h,080h,0ffh	; 754b  ........
	defb 000h,000h,000h,000h,000h,0fch,0fch,0fch	; 7553  ........
	defb 0fch,0fch,000h,000h,000h,000h,000h,0ffh	; 755b  ........
	defb 080h,080h,080h,080h,080h,09fh,09fh,09fh	; 7563  ........
	defb 09fh,09fh,080h,080h,080h,080h,080h,0ffh	; 756b  ........
	defb 000h,000h,040h,060h,070h,0f8h,0fch,0feh	; 7573  ..@`p...
	defb 0fch,0f8h,070h,060h,040h,000h,000h,0ffh	; 757b  ..p`@...
	defb 000h,00fh,03bh,0fbh,0fbh,00fh,01fh,0ffh	; 7583  ..;.....
	defb 07dh,03eh,03fh,01fh,01dh,01bh,07bh,07ch	; 758b  }>?...{|
	defb 008h,09ch,0ech,0e8h,0f6h,0f7h,07ah,0b8h	; 7593  ......z.
	defb 0bdh,0bdh,07ch,0fdh,0fdh,0feh,0fah,007h	; 759b  ..|.....

; ----------------------------------------------------------------------
; DATOS colores_letras: Los colores de esas 148 letras
;   0x75a3..0x7a43  (1184 bytes)
DATA_colores_letras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 75a3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 75ab  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 75b3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 75bb  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 75c3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 75cb  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 75d3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 75db  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 75e3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 75eb  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 75f3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 75fb  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7603  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 760b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7613  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 761b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7623  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 762b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7633  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 763b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7643  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 764b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7653  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 765b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7663  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 766b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7673  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 767b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7683  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 768b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7693  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 769b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 76a3  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 76ab  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 76b3  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 76bb  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 76c3  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 76cb  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 76d3  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 76db  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 76e3  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 76eb  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 76f3  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 76fb  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 7703  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 770b  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 7713  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 771b  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 7723  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 772b  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 7733  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 773b  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 7743  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 774b  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 7753  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 775b  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 7763  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 776b  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 7773  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 777b  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 7783  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 778b  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 7793  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 779b  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 77a3  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 77ab  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 77b3  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 77bb  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 77c3  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 77cb  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 77d3  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 77db  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 77e3  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 77eb  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 77f3  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 77fb  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 7803  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 780b  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 7813  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 781b  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 7823  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 782b  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 7833  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 783b  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 7843  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 784b  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 7853  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 785b  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 7863  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 786b  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 7873  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 787b  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 7883  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 788b  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 7893  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 789b  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 78a3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 78ab  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 78b3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 78bb  ........
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; 78c3  ........
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; 78cb  ........
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; 78d3  ........
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; 78db  ........
	defb 090h,090h,090h,090h,090h,090h,090h,090h	; 78e3  ........
	defb 090h,090h,090h,090h,090h,090h,090h,090h	; 78eb  ........
	defb 09ah,09ah,09ah,09ah,09ah,09ah,09ah,09ah	; 78f3  ........
	defb 09ah,09ah,09ah,09ah,09ah,09ah,090h,090h	; 78fb  ........
	defb 0c0h,0c0h,0c0h,000h,080h,080h,080h,080h	; 7903  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; 790b  ........
	defb 0c0h,0c0h,0c0h,000h,080h,080h,080h,080h	; 7913  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; 791b  ........
	defb 0c0h,0a0h,0c0h,0c0h,040h,040h,040h,0c0h	; 7923  ....@@@.
	defb 0c0h,0a0h,0c0h,0a0h,040h,040h,040h,0c0h	; 792b  ....@@@.
	defb 0c0h,0c0h,0c0h,0c0h,040h,040h,0a0h,0c0h	; 7933  ....@@..
	defb 0c0h,0c0h,0c0h,0a0h,040h,040h,0a0h,0c0h	; 793b  ....@@..
	defb 0f0h,0f0h,0f4h,040h,047h,040h,000h,090h	; 7943  ...@G@..
	defb 090h,090h,090h,090h,090h,090h,090h,090h	; 794b  ........
	defb 0f0h,0f0h,0f4h,040h,047h,040h,000h,090h	; 7953  ...@G@..
	defb 09ah,09ah,09ah,09ah,09ah,090h,090h,090h	; 795b  ........
	defb 090h,090h,090h,090h,090h,090h,090h,090h	; 7963  ........
	defb 090h,090h,090h,090h,090h,090h,090h,090h	; 796b  ........
	defb 09ah,09ah,09ah,09ah,09ah,09ah,09ah,09ah	; 7973  ........
	defb 09ah,09ah,09ah,09ah,09ah,09ah,090h,090h	; 797b  ........
	defb 0f0h,0f0h,0f0h,04fh,0f0h,0f0h,0f0h,0f0h	; 7983  ...O....
	defb 0f0h,0f0h,0f0h,04fh,0f0h,04fh,0f0h,04fh	; 798b  ...O.O.O
	defb 0f0h,040h,040h,040h,040h,040h,040h,040h	; 7993  .@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; 799b  @@@@@@@@
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 79a3  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 79ab  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 79b3  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 79bb  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 79c3  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 79cb  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 79d3  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 79db  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 79e3  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 79eb  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 79f3  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 79fb  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 7a03  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 7a0b  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 7a13  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 7a1b  ........
	defb 020h,020h,020h,020h,020h,020h,020h,020h	; 7a23          
	defb 020h,020h,020h,020h,020h,020h,020h,020h	; 7a2b          
	defb 020h,020h,020h,020h,020h,020h,020h,020h	; 7a33          
	defb 020h,020h,020h,020h,020h,020h,020h,020h	; 7a3b          

; ----------------------------------------------------------------------
; DATOS dibujos_objetos: Los seis objetos: reloj, corazon, bomba, llave, fuego
;   y MINIRA. Cuatro letras cada uno, que van a parar a la 94
;   0x7a43..0x7b03  (192 bytes)
DATA_dibujos_objetos:
	defb 000h,07fh,040h,047h,044h,047h,047h,043h	; 7a43  ..@GDGGC
	defb 041h,042h,044h,044h,045h,047h,040h,07fh	; 7a4b  ABDDEG@.
	defb 000h,0ffh,001h,0f1h,011h,0f1h,0f1h,0e1h	; 7a53  ........
	defb 0c1h,0a1h,091h,091h,0d1h,0f1h,001h,0ffh	; 7a5b  ........
	defb 000h,07fh,040h,04eh,05fh,05fh,05fh,057h	; 7a63  ..@N___W
	defb 057h,04bh,047h,043h,041h,040h,040h,07fh	; 7a6b  WKGCA@@.
	defb 000h,0ffh,001h,039h,07dh,0fdh,0f5h,0f5h	; 7a73  ...9}...
	defb 0f5h,0e9h,0f1h,0e1h,0c1h,081h,001h,0ffh	; 7a7b  ........
	defb 000h,07fh,040h,040h,041h,041h,047h,04fh	; 7a83  ..@@AAGO
	defb 05fh,05fh,057h,053h,049h,047h,040h,07fh	; 7a8b  __WSIG@.
	defb 000h,0ffh,001h,0c1h,021h,001h,0e1h,0d1h	; 7a93  ....!...
	defb 0e9h,0e9h,0f9h,0f9h,0f1h,0e1h,001h,0ffh	; 7a9b  ........
	defb 000h,07fh,040h,047h,048h,050h,050h,051h	; 7aa3  ..@GHPPQ
	defb 04fh,040h,040h,040h,040h,040h,040h,07fh	; 7aab  O@@@@@@.
	defb 000h,0ffh,001h,001h,081h,081h,081h,091h	; 7ab3  ........
	defb 0b5h,0edh,079h,039h,019h,00dh,001h,0ffh	; 7abb  ..y9....
	defb 000h,07fh,040h,046h,041h,058h,04dh,04fh	; 7ac3  ..@FAXMO
	defb 04fh,05dh,05dh,04fh,047h,043h,040h,07fh	; 7acb  O]]OGC@.
	defb 000h,0ffh,001h,001h,0a1h,099h,0f9h,0fdh	; 7ad3  ........
	defb 07dh,0bdh,0fdh,0d9h,071h,0e1h,001h,0ffh	; 7adb  }...q...
	defb 000h,000h,000h,007h,00ch,00dh,00ch,00fh	; 7ae3  ........
	defb 077h,078h,03fh,01fh,00fh,00fh,03eh,03eh	; 7aeb  wx?...>>
	defb 000h,000h,000h,070h,098h,0d8h,098h,0f8h	; 7af3  ...p....
	defb 077h,00fh,0feh,0fch,0f8h,03ch,0fah,0fbh	; 7afb  w....<..

; ----------------------------------------------------------------------
; DATOS colores_objetos
;   0x7b03..0x7bc3  (192 bytes)
DATA_colores_objetos:
	defb 000h,0f0h,0a0h,0f0h,0a0h,0a0h,0a0h,0a0h	; 7b03  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0f0h,0a0h,0a0h	; 7b0b  ........
	defb 000h,0f0h,0a0h,0f0h,0a0h,0a0h,0a0h,0a0h	; 7b13  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0f0h,0a0h,0a0h	; 7b1b  ........
	defb 000h,0f0h,080h,080h,080h,080h,080h,080h	; 7b23  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; 7b2b  ........
	defb 000h,0f0h,080h,080h,080h,080h,080h,080h	; 7b33  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; 7b3b  ........
	defb 000h,0f0h,050h,050h,050h,050h,050h,050h	; 7b43  ..PPPPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h	; 7b4b  PPPPPPPP
	defb 000h,0f0h,050h,050h,050h,050h,050h,050h	; 7b53  ..PPPPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h	; 7b5b  PPPPPPPP
	defb 000h,0f0h,0a0h,0f0h,0a0h,0a0h,0a0h,0a0h	; 7b63  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 7b6b  ........
	defb 000h,0f0h,0a0h,0f0h,0a0h,0a0h,0a0h,0a0h	; 7b73  ........
	defb 0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h,0a0h	; 7b7b  ........
	defb 000h,0f0h,080h,080h,080h,080h,080h,080h	; 7b83  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; 7b8b  ........
	defb 000h,0f0h,080h,080h,080h,080h,080h,080h	; 7b93  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; 7b9b  ........
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; 7ba3  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; 7bab  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; 7bb3  00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h	; 7bbb  00000000

; ----------------------------------------------------------------------
; DATOS dibujos_portada: 132 letras, de la 70 a la F3: el dibujo grande de la
;   portada
;   0x7bc3..0x7fe3  (1056 bytes)
DATA_dibujos_portada:
	defb 000h,000h,000h,01ch,07eh,07fh,0e3h,081h	; 7bc3  ....~...
	defb 000h,0e0h,071h,039h,039h,01bh,09eh,0fch	; 7bcb  ..q99...
	defb 000h,070h,0fch,0fch,0feh,006h,01bh,0fdh	; 7bd3  .p......
	defb 001h,001h,002h,002h,002h,004h,004h,004h	; 7bdb  ........
	defb 000h,00eh,01fh,03fh,03ch,070h,073h,046h	; 7be3  ...?<psF
	defb 0f9h,0f9h,0fdh,0ffh,07fh,07fh,0ffh,0efh	; 7beb  ........
	defb 0fch,0fch,05eh,0dfh,0cfh,0ffh,09fh,00fh	; 7bf3  ..^.....
	defb 0c0h,040h,040h,040h,040h,040h,040h,000h	; 7bfb  .@@@@@@.
	defb 045h,00dh,009h,00bh,017h,017h,016h,006h	; 7c03  E.......
	defb 0cfh,0cfh,0dfh,0dfh,09bh,03bh,03bh,033h	; 7c0b  .....;;3
	defb 0c5h,0e6h,0f2h,0fbh,0ddh,0efh,0e7h,0e7h	; 7c13  ........
	defb 00eh,00eh,00eh,006h,003h,003h,001h,001h	; 7c1b  ........
	defb 037h,03fh,02fh,00fh,00fh,007h,007h,007h	; 7c23  7?/.....
	defb 006h,006h,006h,006h,004h,004h,004h,008h	; 7c2b  ........
	defb 003h,003h,003h,003h,003h,003h,003h,003h	; 7c33  ........
	defb 003h,0e3h,073h,03bh,03bh,01bh,09bh,0ffh	; 7c3b  ..s;;...
	defb 000h,000h,000h,000h,001h,003h,007h,00fh	; 7c43  ........
	defb 000h,000h,000h,000h,000h,000h,000h,080h	; 7c4b  ........
	defb 000h,001h,003h,007h,00fh,00fh,00fh,00fh	; 7c53  ........
	defb 00fh,00fh,007h,007h,007h,003h,001h,001h	; 7c5b  ........
	defb 001h,001h,000h,000h,000h,000h,000h,000h	; 7c63  ........
	defb 01fh,00fh,003h,003h,003h,001h,000h,000h	; 7c6b  ........
	defb 07fh,01fh,01fh,00fh,00fh,00fh,007h,003h	; 7c73  ........
	defb 000h,000h,000h,001h,003h,003h,001h,001h	; 7c7b  ........
	defb 000h,000h,000h,000h,000h,000h,001h,001h	; 7c83  ........
	defb 000h,000h,000h,001h,083h,087h,0e7h,0e3h	; 7c8b  ........
	defb 000h,000h,001h,001h,001h,000h,000h,003h	; 7c93  ........
	defb 00fh,007h,007h,003h,007h,00fh,00fh,03fh	; 7c9b  .......?
	defb 000h,000h,000h,080h,0c0h,0e0h,0f0h,0f8h	; 7ca3  ........
	defb 000h,000h,000h,000h,080h,080h,080h,080h	; 7cab  ........
	defb 080h,080h,0c0h,0c0h,0c0h,0e0h,0feh,0ffh	; 7cb3  ........
	defb 000h,080h,0c0h,0c0h,0e0h,0e0h,0e0h,0e0h	; 7cbb  ........
	defb 0e0h,0c0h,0c0h,0c0h,080h,080h,000h,000h	; 7cc3  ........
	defb 0fch,0f0h,0e0h,0c0h,0c0h,0f8h,0feh,0ffh	; 7ccb  ........
	defb 000h,080h,080h,0c0h,0c0h,0e0h,0e0h,0e0h	; 7cd3  ........
	defb 000h,000h,000h,000h,000h,080h,0e0h,0f0h	; 7cdb  ........
	defb 000h,000h,080h,0c0h,0e0h,0e0h,0f0h,0f0h	; 7ce3  ........
	defb 000h,000h,000h,07fh,0ffh,0ffh,0c0h,000h	; 7ceb  ........
	defb 000h,000h,000h,080h,0dfh,0ffh,0ffh,070h	; 7cf3  .......p
	defb 000h,000h,000h,000h,0e1h,0ffh,0ffh,01eh	; 7cfb  ........
	defb 000h,000h,000h,0f8h,0fch,0feh,087h,003h	; 7d03  ........
	defb 07fh,0ffh,0ffh,0e1h,0e0h,0f0h,0f0h,0c0h	; 7d0b  ........
	defb 081h,0c7h,0ffh,0feh,07ch,01ch,038h,030h	; 7d13  ....|.80
	defb 0e0h,0f0h,0fch,07fh,01fh,01fh,00fh,007h	; 7d1b  ........
	defb 0f8h,0fch,03fh,01fh,01fh,00fh,007h,007h	; 7d23  ..?.....
	defb 0f0h,0f0h,0f0h,0fch,0feh,0ffh,0cfh,087h	; 7d2b  ........
	defb 0fch,07fh,0ffh,0ffh,011h,098h,0cch,046h	; 7d33  .......F
	defb 03fh,0f0h,0f8h,0fch,0f8h,0e0h,0f0h,0f8h	; 7d3b  ?.......
	defb 0c0h,0e0h,0e0h,07fh,03fh,0bfh,0e1h,0e0h	; 7d43  ....?...
	defb 0c0h,0c0h,0f0h,0f0h,0f8h,0f8h,0fch,03fh	; 7d4b  .......?
	defb 0f3h,0fbh,0ffh,07fh,09fh,08fh,0c4h,0c6h	; 7d53  ........
	defb 080h,000h,03fh,0ffh,0e3h,081h,000h,000h	; 7d5b  ..?.....
	defb 007h,07fh,0ffh,086h,003h,001h,000h,000h	; 7d63  ........
	defb 080h,0f0h,0fch,037h,01bh,089h,0cch,064h	; 7d6b  ...7...d
	defb 0f8h,0e0h,0c0h,080h,080h,000h,000h,000h	; 7d73  ........
	defb 01fh,007h,003h,001h,01dh,03fh,07fh,073h	; 7d7b  .....?.s
	defb 0f8h,0f0h,0e0h,0c0h,0c0h,0dch,0feh,0feh	; 7d83  ........
	defb 01fh,007h,003h,001h,001h,000h,000h,000h	; 7d8b  ........
	defb 000h,000h,000h,080h,080h,0c0h,0e0h,0f8h	; 7d93  ........
	defb 073h,07fh,03fh,01dh,001h,003h,007h,01fh	; 7d9b  s.?.....
	defb 0e3h,0c1h,0c0h,0c0h,0e0h,0e0h,0f0h,0fch	; 7da3  ........
	defb 000h,000h,000h,001h,001h,003h,007h,01fh	; 7dab  ........
	defb 0fch,0fch,0b8h,038h,070h,0e0h,0e0h,080h	; 7db3  ...8p...
	defb 000h,000h,000h,000h,000h,007h,01fh,03fh	; 7dbb  .......?
	defb 01ch,01eh,006h,002h,000h,0e0h,0f8h,0feh	; 7dc3  ........
	defb 038h,038h,060h,040h,000h,007h,01fh,07fh	; 7dcb  88`@....
	defb 003h,001h,000h,000h,000h,0c0h,0f0h,0fch	; 7dd3  ........
	defb 0c0h,0e0h,0e0h,080h,0c1h,0e1h,071h,03fh	; 7ddb  ......q?
	defb 060h,0c0h,0c0h,0cch,088h,098h,090h,090h	; 7de3  `.......
	defb 000h,001h,003h,003h,007h,007h,00fh,00fh	; 7deb  ........
	defb 01fh,00fh,003h,003h,002h,002h,004h,004h	; 7df3  ........
	defb 000h,000h,00ch,018h,010h,030h,020h,000h	; 7dfb  .....0 .
	defb 00fh,00fh,007h,007h,003h,003h,001h,000h	; 7e03  ........
	defb 0ffh,0ffh,0ffh,0fch,0bch,007h,000h,002h	; 7e0b  ........
	defb 083h,080h,080h,080h,0c0h,0c2h,0e0h,0e0h	; 7e13  ........
	defb 03ch,00eh,002h,072h,019h,001h,000h,002h	; 7e1b  <..r....
	defb 007h,003h,083h,0c3h,0c3h,0c3h,0e1h,0e0h	; 7e23  ........
	defb 0e0h,0e0h,0c0h,0c0h,0c0h,080h,000h,000h	; 7e2b  ........
	defb 0f0h,0f0h,0fch,0ffh,0e3h,0e0h,0c0h,0c0h	; 7e33  ........
	defb 00ch,008h,009h,08bh,0fah,078h,030h,060h	; 7e3b  .....x0`
	defb 000h,000h,000h,000h,006h,00ch,019h,01bh	; 7e43  ........
	defb 03fh,00fh,000h,000h,000h,000h,000h,000h	; 7e4b  ?.......
	defb 0feh,0f8h,000h,000h,000h,000h,000h,000h	; 7e53  ........
	defb 03fh,00fh,000h,000h,000h,000h,000h,000h	; 7e5b  ?.......
	defb 0fch,0f8h,000h,000h,000h,000h,000h,000h	; 7e63  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7e6b  ........
	defb 007h,003h,003h,003h,003h,003h,003h,007h	; 7e73  ........
	defb 0c0h,0f0h,0e0h,0e1h,0c1h,083h,0e3h,0f3h	; 7e7b  ........
	defb 0e0h,040h,0c0h,0c0h,0c8h,098h,090h,080h	; 7e83  .@......
	defb 000h,000h,000h,000h,000h,020h,030h,030h	; 7e8b  ..... 00
	defb 019h,018h,004h,002h,000h,000h,000h,000h	; 7e93  ........
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h	; 7e9b  ........
	defb 0ffh,0ffh,000h,000h,000h,001h,001h,001h	; 7ea3  ........
	defb 0ffh,0fch,078h,070h,0e0h,0c0h,0c0h,0c0h	; 7eab  ..xp....
	defb 09fh,01fh,033h,023h,005h,00dh,009h,001h	; 7eb3  ..3#....
	defb 0ffh,08fh,087h,0c7h,0e7h,0c3h,067h,03fh	; 7ebb  ......g?
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h	; 7ec3  ........
	defb 018h,01ch,01ch,00eh,006h,006h,003h,001h	; 7ecb  ........
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h	; 7ed3  ........
	defb 0e0h,070h,070h,038h,018h,01ch,00ch,00ch	; 7edb  .pp8....
	defb 003h,003h,003h,007h,007h,01fh,03fh,03fh	; 7ee3  ......??
	defb 032h,01eh,09eh,003h,001h,0c0h,070h,011h	; 7eeb  2.....p.
	defb 01eh,03ch,030h,0e1h,0c1h,000h,066h,0cch	; 7ef3  .<0...f.
	defb 0c0h,0e0h,0f0h,0b0h,038h,01ch,02eh,06fh	; 7efb  ....8..o
	defb 0e0h,0e0h,070h,030h,038h,01ch,01ch,00ch	; 7f03  ..p08...
	defb 080h,0c0h,0c0h,0e0h,0c0h,0e0h,0f8h,0f8h	; 7f0b  ........
	defb 006h,003h,003h,003h,003h,003h,001h,001h	; 7f13  ........
	defb 0dch,018h,00fh,007h,00ch,00ch,007h,003h	; 7f1b  ........
	defb 000h,000h,000h,000h,000h,000h,0e1h,083h	; 7f23  ........
	defb 01ch,018h,038h,030h,070h,0e0h,0c1h,0c1h	; 7f2b  ..80p...
	defb 000h,040h,060h,030h,030h,018h,018h,08ch	; 7f33  .@`00...
	defb 000h,000h,001h,081h,0c3h,0c6h,0fch,0f8h	; 7f3b  ........
	defb 0f8h,0f8h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 7f43  ........
	defb 07fh,03ch,000h,000h,000h,000h,000h,000h	; 7f4b  .<......
	defb 000h,000h,000h,001h,003h,003h,003h,003h	; 7f53  ........
	defb 001h,001h,001h,001h,001h,001h,003h,003h	; 7f5b  ........
	defb 08fh,087h,083h,083h,081h,081h,080h,000h	; 7f63  ........
	defb 08eh,00eh,00eh,00eh,087h,087h,087h,007h	; 7f6b  ........
	defb 000h,000h,000h,000h,080h,0ffh,0ffh,080h	; 7f73  ........
	defb 000h,000h,000h,000h,007h,0fch,0e0h,000h	; 7f7b  ........
	defb 001h,001h,000h,001h,003h,007h,007h,007h	; 7f83  ........
	defb 007h,006h,004h,000h,000h,000h,000h,000h	; 7f8b  ........
	defb 003h,003h,003h,003h,003h,003h,003h,003h	; 7f93  ........
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; 7f9b  ........
	defb 000h,000h,000h,000h,000h,000h,003h,003h	; 7fa3  ........
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh	; 7fab  ........
	defb 000h,000h,000h,000h,000h,000h,0c0h,0c0h	; 7fb3  ........
	defb 007h,01fh,03fh,07fh,07fh,0ffh,0ffh,0ffh	; 7fbb  ..?.....
	defb 0c0h,0f0h,0f8h,0fch,0fch,0feh,0feh,0feh	; 7fc3  ........
	defb 0ffh,0ffh,0ffh,07fh,07fh,03fh,01fh,007h	; 7fcb  .....?..
	defb 0feh,0feh,0feh,0fch,0fch,0f8h,0f0h,0c0h	; 7fd3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7fdb  ........

; ----------------------------------------------------------------------
; DATOS dibujos_titulo: 44 letras: el titulo del juego y la linea de debajo
;   0x7fe3..0x8143  (352 bytes)
DATA_dibujos_titulo:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fe3  ........
	defb 09ch,09ch,09ch,09ch,09ch,09ch,080h,080h	; 7feb  ........
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,000h,000h	; 7ff3  ........
	defb 01eh,00fh,007h,003h,001h,000h,000h,000h	; 7ffb  ........
	defb 000h,000h,080h,0c0h,0e0h,0f0h,078h,000h	; 8003  ......x.
	defb 000h,000h,001h,001h,003h,003h,007h,007h	; 800b  ........
	defb 000h,0e0h,0c0h,0c0h,080h,080h,0f0h,0f8h	; 8013  ........
	defb 00eh,00eh,01ch,01ch,038h,038h,070h,070h	; 801b  ....88pp
	defb 038h,038h,038h,070h,073h,07fh,07eh,03ch	; 8023  888ps.~<
	defb 0feh,0feh,0fch,0fch,0f8h,0f0h,0c0h,000h	; 802b  ........
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 8033  ????????
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; 803b  ........
	defb 000h,000h,001h,003h,007h,00fh,01eh,01eh	; 8043  ........
	defb 078h,0f0h,0e0h,0c0h,080h,000h,000h,000h	; 804b  x.......
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 8053  ........
	defb 000h,000h,000h,0f0h,0f0h,0f0h,0f0h,0f0h	; 805b  ........
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh	; 8063  ........
	defb 0f0h,0f0h,0f0h,000h,000h,000h,000h,000h	; 806b  ........
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	; 8073  ........
	defb 000h,000h,000h,000h,000h,0e4h,08ah,0eah	; 807b  ........
	defb 000h,000h,000h,000h,000h,0eeh,084h,0e4h	; 8083  ........
	defb 000h,000h,000h,000h,000h,0a9h,0aah,0aah	; 808b  ........
	defb 000h,000h,000h,000h,000h,03bh,0aah,0bbh	; 8093  .....;..
	defb 001h,006h,009h,010h,010h,0a0h,021h,0a0h	; 809b  ......!.
	defb 0f0h,04ch,0f2h,0e1h,0e1h,0e0h,050h,000h	; 80a3  .L....P.
	defb 000h,000h,000h,000h,000h,09ah,0a2h,0a2h	; 80ab  ........
	defb 000h,000h,000h,000h,000h,0ceh,0a8h,0aeh	; 80b3  ........
	defb 000h,000h,000h,000h,000h,051h,0aah,0aah	; 80bb  .....Q..
	defb 000h,000h,000h,000h,000h,03ah,092h,092h	; 80c3  .....:..
	defb 000h,000h,000h,000h,000h,060h,080h,080h	; 80cb  .....`..
	defb 02ah,0e4h,000h,000h,000h,000h,000h,000h	; 80d3  *.......
	defb 084h,084h,000h,000h,000h,000h,000h,000h	; 80db  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 80e3  ........
	defb 0abh,052h,000h,000h,000h,000h,000h,000h	; 80eb  .R......
	defb 0b2h,0abh,000h,000h,000h,000h,000h,000h	; 80f3  ........
	defb 020h,0a1h,021h,010h,010h,009h,006h,001h	; 80fb   .!.....
	defb 040h,0f0h,010h,0e1h,0e1h,0f2h,00ch,0f0h	; 8103  @.......
	defb 0a2h,09ah,080h,000h,000h,000h,000h,000h	; 810b  ........
	defb 0a8h,0aeh,000h,000h,000h,000h,000h,000h	; 8113  ........
	defb 0abh,0aah,000h,000h,000h,000h,000h,000h	; 811b  ........
	defb 092h,092h,000h,000h,000h,000h,000h,000h	; 8123  ........
	defb 080h,060h,000h,000h,000h,000h,000h,000h	; 812b  .`......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8133  ........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 813b  ........

; ----------------------------------------------------------------------
; DATOS ret_de_mas: Un "ret" suelto al que no llega nadie
;   0x8143..0x8144  (1 bytes)
DATA_ret_de_mas:
	defb 0f3h	; 8143

; ======================================================================
; CODIGO 0x8144..0x8231  (237 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== DIBUJOS A LA VRAM =====
; ----------------------------------------------------------------------
prepara_vdp:
	ld a,(0e000h)		;8144   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	set 2,a		;8147
	ld (0e000h),a		;8149   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	call sonido_a_cero		;814c   ; calla
	call 0013eh		;814f   ; BIOS RDVDP - Reads VDP status register
	ld hl,08231h		;8152   ; los ocho registros
	ld c,000h		;8155
	ld b,008h		;8157
prepara_vdp_registro:
	push bc			;8159
	ld b,(hl)			;815a
	call 00047h		;815b   ; BIOS WRTVDP - Writes data in the VDP-register
	pop bc			;815e
	inc c			;815f
	inc hl			;8160
	djnz prepara_vdp_registro		;8161
dibujos_de_juego:
	ld hl,07103h		;8163   ; 159 letras, 11 mas de las que hay: las que sobran salen de los colores y no se pintan nunca
	ld bc,004f8h		;8166
	ld de,00000h		;8169   ; en los tres tercios
	push hl			;816c
	push bc			;816d
	call ram_a_vram		;816e   ; a la VRAM
	pop bc			;8171
	pop hl			;8172
	ld de,00800h		;8173
	push hl			;8176
	push bc			;8177
	call ram_a_vram		;8178   ; a la VRAM
	pop bc			;817b
	pop hl			;817c
	ld de,01000h		;817d
	call ram_a_vram		;8180   ; a la VRAM
	ld hl,075a3h		;8183   ; y sus colores, con el mismo descuido
	ld de,02000h		;8186
	ld bc,004f8h		;8189
	push hl			;818c
	push bc			;818d
	call ram_a_vram		;818e   ; a la VRAM
	pop bc			;8191
	pop hl			;8192
	ld de,02800h		;8193
	push hl			;8196
	push bc			;8197
	call ram_a_vram		;8198   ; a la VRAM
	pop bc			;819b
	pop hl			;819c
	ld de,03000h		;819d
	call ram_a_vram		;81a0   ; a la VRAM
	ld hl,06c03h		;81a3   ; los sprites
	exx			;81a6
	ld hl,0824fh		;81a7   ; el numero de cada uno
carga_sprite:
	ld a,(hl)			;81aa
	inc a			;81ab
	or a			;81ac
	jp z,carga_acaba		;81ad   ; FF: ya estan
	dec a			;81b0
	ex af,af'			;81b1
	inc hl			;81b2
	ld a,(hl)			;81b3
	inc hl			;81b4
	push hl			;81b5
	or a			;81b6   ; no lleva espejo
	jr z,carga_sprite_ya		;81b7
	call carga_espejo		;81b9   ; el que mira al otro lado
carga_sprite_ya:
	ex af,af'			;81bc
	call sitio_del_sprite		;81bd
	push de			;81c0
	exx			;81c1
	pop de			;81c2
	ld bc,00020h		;81c3
	push hl			;81c6
	call ram_a_vram		;81c7   ; a la VRAM
	pop hl			;81ca
	ld de,00020h		;81cb   ; el dibujo siguiente
	add hl,de			;81ce
	exx			;81cf
	pop hl			;81d0
	jr carga_sprite		;81d1
carga_acaba:
	call borra_variables		;81d3   ; todas las fichas libres
	ld a,(0e000h)		;81d6   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	res 2,a		;81d9
	ld (0e000h),a		;81db   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	ret			;81de
carga_espejo:		; El dibujo dado la vuelta: cada byte del reves y las dos mitades cambiadas
	exx			;81df
	push hl			;81e0
	exx			;81e1
	pop de			;81e2
	push af			;81e3
	ld hl,0e001h		;81e4   ; en la zona de las fichas, que ahora esta libre
	ld b,020h		;81e7
espejo_byte:
	ld a,(de)			;81e9   ; ocho veces: sale por un lado y entra por el otro
	rla			;81ea
	rr c		;81eb
	rla			;81ed
	rr c		;81ee
	rla			;81f0
	rr c		;81f1
	rla			;81f3
	rr c		;81f4
	rla			;81f6
	rr c		;81f7
	rla			;81f9
	rr c		;81fa
	rla			;81fc
	rr c		;81fd
	rla			;81ff
	rr c		;8200
	ld (hl),c			;8202
	inc hl			;8203
	inc de			;8204
	djnz espejo_byte		;8205
	pop af			;8207
	call sitio_del_sprite		;8208
	ld hl,0e011h		;820b   ; primero la mitad derecha
	push de			;820e
	ld bc,00010h		;820f
	call ram_a_vram		;8212   ; a la VRAM
	pop de			;8215
	ld hl,00010h		;8216
	add hl,de			;8219
	ex de,hl			;821a
	ld hl,0e001h		;821b   ; y luego la izquierda
	ld bc,00010h		;821e
	call ram_a_vram		;8221   ; a la VRAM
	ret			;8224
sitio_del_sprite:		; DE = 1800 + 8 * A
	ld h,000h		;8225   ; A: el numero de sprite
	ld l,a			;8227
	add hl,hl			;8228   ; por ocho
	add hl,hl			;8229
	add hl,hl			;822a
	ld de,01800h		;822b   ; la tabla de dibujos de sprites
	add hl,de			;822e
	ex de,hl			;822f   ; DE, listo para ram_a_vram
	ret			;8230

; ----------------------------------------------------------------------
; DATOS registros_vdp: SCREEN 2, sprites de 16 x 16, nombres en 3800,
;   atributos en 3B00, dibujos de sprites en 1800. La pantalla, apagada
;   0x8231..0x8239  (8 bytes)
DATA_registros_vdp:
	defb 002h,082h,00eh,0ffh,003h,076h,003h,001h	; 8231  .....v..

; ----------------------------------------------------------------------
; DATOS texto_loading: "LOADING GODZILLAND NOW": el juego con su primer
;   nombre. Ninguna instruccion lo lee
;   0x8239..0x824f  (22 bytes)
DATA_texto_loading:
	defb 04ch,04fh,041h,044h,049h,04eh,047h,020h,047h,04fh,044h,05ah,049h,04ch,04ch,041h,04eh,044h,020h,04eh,04fh,057h	; 8239  LOADING GODZILLAND NOW

; ----------------------------------------------------------------------
; DATOS numeros_sprites: Para cada dibujo: su numero en la VRAM y el del que
;   va en espejo (0, no lleva). FF acaba
;   0x824f..0x82a0  (81 bytes)
DATA_numeros_sprites:
	defb 000h,008h,004h,00ch,010h,014h,018h,000h	; 824f  ........
	defb 01ch,000h,020h,024h,028h,02ch,030h,038h	; 8257  .. $(,08
	defb 034h,03ch,040h,044h,048h,000h,04ch,000h	; 825f  4<@DH.L.
	defb 050h,068h,054h,06ch,058h,070h,05ch,074h	; 8267  PhTlXp\t
	defb 060h,078h,064h,07ch,080h,000h,084h,000h	; 826f  `xd|....
	defb 088h,090h,08ch,094h,098h,0a0h,09ch,0a4h	; 8277  ........
	defb 0a8h,0b0h,0ach,0b4h,0b8h,000h,0bch,000h	; 827f  ........
	defb 0c0h,000h,0c4h,000h,0c8h,000h,0cch,000h	; 8287  ........
	defb 0d0h,000h,0d4h,000h,0d8h,000h,0dch,000h	; 828f  ........
	defb 0e0h,000h,0e4h,000h,0e8h,000h,0ech,000h	; 8297  ........
	defb 0ffh	; 829f

; ======================================================================
; CODIGO 0x82a0..0x836c  (204 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL EDITOR =====
; ----------------------------------------------------------------------
lee_mando_con_repeticion:		; Para los menus: E35A, lo recien apretado, que se repite si se deja puesto. Aqui 1 es apretado
	call sin_interrupcion		;82a0   ; que la interrupcion no toque el VDP mientras tanto
	ld a,007h		;82a3   ; el puerto de los mandos del PSG, de lectura
	call 00096h		;82a5   ; BIOS RDPSG - Reads value from PSG-register
	and 03fh		;82a8
	or 080h		;82aa
	ld e,a			;82ac
	ld a,007h		;82ad
	call 00093h		;82af   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00fh		;82b2   ; el puerto 1
	ld e,08fh		;82b4
	call 00093h		;82b6   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00eh		;82b9
	call 00096h		;82bb   ; BIOS RDPSG - Reads value from PSG-register
	ld l,a			;82be
	ld a,00fh		;82bf   ; y el 2
	ld e,0cfh		;82c1
	call 00093h		;82c3   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00eh		;82c6
	call 00096h		;82c8   ; BIOS RDPSG - Reads value from PSG-register
	and l			;82cb
	ld l,a			;82cc
	ld a,008h		;82cd   ; la fila de los cursores
	call 00141h		;82cf   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 5,a		;82d2
	jr nz,repite_abajo		;82d4
	res 0,l		;82d6
repite_abajo:
	bit 6,a		;82d8
	jr nz,repite_izquierda		;82da
	res 1,l		;82dc
repite_izquierda:
	bit 4,a		;82de
	jr nz,repite_derecha		;82e0
	res 2,l		;82e2
repite_derecha:
	bit 7,a		;82e4
	jr nz,repite_boton		;82e6
	res 3,l		;82e8
repite_boton:
	bit 0,a		;82ea
	jr nz,repite_junta		;82ec   ; la barra es el boton
	res 4,l		;82ee
repite_junta:
	ld a,l			;82f0
	cpl			;82f1   ; del reves: 1, apretado
	and 03fh		;82f2
	bit 0,a		;82f4   ; arriba y abajo a la vez no valen
	jr z,repite_junta_2		;82f6
	bit 1,a		;82f8
	jr z,repite_junta_2		;82fa
	xor 003h		;82fc
repite_junta_2:
	bit 2,a		;82fe   ; ni izquierda y derecha
	jr z,repite_direccion		;8300
	bit 3,a		;8302
	jr z,repite_direccion		;8304
	xor 00ch		;8306
repite_direccion:
	ld c,a			;8308
	and 00fh		;8309
	ld e,a			;830b
	ld d,000h		;830c
	ld hl,0836ch		;830e   ; las cuatro direcciones en un numero de 0 a 8, que aqui no usa nadie
	add hl,de			;8311
	ld a,(hl)			;8312
	ld (0e358h),a		;8313   ; la direccion del menu, que nadie usa
	ld a,(0e35bh)		;8316   ; 0, sin repeticion
	or a			;8319
	jp z,repite_guarda		;831a
	push ix		;831d
	ld hl,0e35dh		;831f   ; lo que lleva apretado
	ld ix,0837ch		;8322   ; los tiempos lentos
	dec a			;8326
	jr z,repite_cuenta		;8327
	ld ix,0837eh		;8329   ; los rapidos
repite_cuenta:
	ld a,(0e359h)		;832d   ; lo apretado la vez anterior
	cp c			;8330   ; lo mismo que antes?
	jp z,repite_igual		;8331
	ld (hl),000h		;8334   ; no: a contar desde cero
	jp repite_saca		;8336
repite_igual:
	inc (hl)			;8339
	ld a,(hl)			;833a
	cp (ix+000h)		;833b
	jp nz,repite_segunda		;833e
repite_suelta:
	xor a			;8341   ; como si se acabara de apretar
	ld (0e359h),a		;8342   ; lo apretado la vez anterior, a cero
	jp repite_saca		;8345
repite_segunda:
	cp (ix+001h)		;8348
	jp c,repite_saca		;834b
	ld a,(ix+000h)		;834e
	ld (hl),a			;8351
	jp repite_suelta		;8352
repite_saca:
	pop ix		;8355
repite_guarda:
	ld a,(0e359h)		;8357   ; lo apretado la vez anterior
	cpl			;835a   ; lo que antes no estaba apretado y ahora si
	and c			;835b
	ld (0e35ah),a		;835c   ; lo recien apretado
	and 030h		;835f
	ld (0e35ch),a		;8361   ; los botones recien apretados, que nadie usa
	ld a,c			;8364
	ld (0e359h),a		;8365   ; lo apretado la vez anterior
	call con_interrupcion		;8368   ; ya puede entrar la interrupcion
	ret			;836b

; ----------------------------------------------------------------------
; DATOS direcciones_menu: Direccion de 0 a 8 para cada combinacion de los
;   cuatro cursores
;   0x836c..0x837c  (16 bytes)
DATA_direcciones_menu:
	defb 004h,005h,003h,004h	; 836c
	defb 001h,002h,000h,001h	; 8370
	defb 007h,008h,006h,007h	; 8374
	defb 004h,005h,003h,004h	; 8378

; ----------------------------------------------------------------------
; DATOS tiempos_repeticion: Cuanto tarda en repetirse y cada cuanto: 30 y 35,
;   y 25 y 26 vueltas
;   0x837c..0x8380  (4 bytes)
DATA_tiempos_repeticion:
	defb 01eh,023h	; 837c
	defb 019h,01ah	; 837e

; ======================================================================
; CODIGO 0x8380..0x847e  (254 bytes)
; ======================================================================


editor:		; El menu del editor: ocho opciones. No sale de aqui hasta EXIT
	ld ix,0e001h		;8380   ; la ficha de Gojira
	bit 7,(ix+004h)		;8384   ; el estado
	jr nz,editor_vuelta		;8388   ; ya estaba pintado
	call apaga_pantalla		;838a   ; a oscuras mientras se pinta
	call borra_pantalla		;838d   ; pantalla en blanco
	ld b,00ah		;8390   ; diez textos: las ocho opciones, "EDITOR" y el adorno
	ld hl,08c95h		;8392
	call pinta_textos		;8395
	xor a			;8398
	ld (ix+002h),0fch		;8399   ; la mano
	ld (0e32dh),a		;839d   ; la opcion del menu
	ld (ix+003h),a		;83a0   ; el color
	ld (0e319h),a		;83a3   ; la casilla que se pone, por cuatro
	ld (0e35dh),a		;83a6   ; lo que lleva apretado
	inc a			;83a9
	ld (0e365h),a		;83aa   ; las escenas, en la VRAM
	ld (0e32eh),a		;83ad   ; modo de editor
	ld (0e31fh),a		;83b0   ; una marca que nadie mira
	ld (ix+005h),a		;83b3   ; el tipo
	ld (0e35bh),a		;83b6   ; con que ritmo se repiten las teclas
	ld (0e34eh),a		;83b9   ; el objeto de la escena
	ld (0e32eh),a		;83bc   ; se esta probando una escena
	ld (ix+000h),031h		;83bf   ; la altura de la primera opcion
	ld (ix+001h),040h		;83c3   ; su X
	set 7,(ix+004h)		;83c7
	call pinta_vidas		;83cb   ; el numero de la escena
	ld a,0d0h		;83ce
	ld hl,03b00h		;83d0
	call escribe_vram		;83d3
	ld hl,08c55h		;83d6   ; el dibujo de la mano
	ld de,01fe0h		;83d9
	ld bc,00020h		;83dc
	call ram_a_vram		;83df   ; a la VRAM
	call enciende_pantalla		;83e2   ; ya se puede ver
editor_vuelta:
	call lee_mando_con_repeticion		;83e5
	call lee_mando		;83e8   ; mando y teclas
	ld a,(0e35ah)		;83eb   ; lo recien apretado
	bit 0,a		;83ee   ; arriba
	call nz,editor_sube		;83f0
	bit 1,a		;83f3   ; abajo
	call nz,editor_baja		;83f5
	ld a,(0e32dh)		;83f8   ; la opcion del menu
	dec a			;83fb
	jr nz,editor_boton		;83fc   ; solo en la segunda opcion, SCENE SELECT
	ld hl,0e30ah		;83fe   ; la escena
	ld a,(0e35ah)		;8401   ; lo recien apretado
	bit 3,a		;8404   ; derecha e izquierda cambian la escena
	jr z,editor_escena_mas		;8406
	dec (hl)			;8408
editor_escena_mas:
	bit 2,a		;8409
	jr z,editor_escena_pinta		;840b
	inc (hl)			;840d
editor_escena_pinta:
	call pinta_vidas		;840e   ; al marcador
editor_boton:
	ld a,(0e300h)		;8411   ; el mando
	and 030h		;8414
	cp 030h		;8416
	jr nz,editor_elegida		;8418   ; elegida
	ld a,(ix+003h)		;841a   ; la mano cambia de color
	inc a			;841d
	and 00fh		;841e
	ld (ix+003h),a		;8420   ; el color
	call espera_cuadro		;8423   ; un cuadro
	jr editor_vuelta		;8426
editor_sube:
	ld a,(0e32dh)		;8428   ; la opcion del menu
	or a			;842b
	jp z,editor_sube_vuelta		;842c
	dec a			;842f
	jr editor_mueve		;8430
editor_sube_vuelta:
	ld a,007h		;8432   ; de la primera a la ultima
editor_mueve:
	ld (0e32dh),a		;8434   ; la opcion del menu
	inc a			;8437
	ld b,a			;8438
	ld a,020h		;8439   ; 48 puntos, y 16 por opcion
	ld c,010h		;843b
editor_mueve_16:
	add a,c			;843d
	djnz editor_mueve_16		;843e
	ld (ix+000h),a		;8440   ; su Y
	ret			;8443
editor_baja:
	ld a,(0e32dh)		;8444   ; la opcion del menu
	cp 007h		;8447
	jp nc,editor_baja_vuelta		;8449
	inc a			;844c
	jr editor_mueve		;844d
editor_baja_vuelta:
	xor a			;844f
	jr editor_mueve		;8450
editor_elegida:
	ld a,(ix+003h)		;8452   ; el color
	inc a			;8455
	and 00fh		;8456
	ld (ix+003h),a		;8458   ; el color
	call espera_cuadro		;845b   ; un cuadro
	call lee_mando		;845e   ; mando y teclas
	ld a,(0e300h)		;8461   ; el mando
	and 030h		;8464
	cp 030h		;8466
	jr nz,editor_elegida		;8468   ; hasta soltar el boton
	ld a,(0e32dh)		;846a   ; la opcion del menu
	ld hl,0847eh		;846d   ; una rutina por opcion
	add a,a			;8470
	ld d,000h		;8471
	ld e,a			;8473
	add hl,de			;8474
	ld e,(hl)			;8475
	inc hl			;8476
	ld d,(hl)			;8477
	ex de,hl			;8478
	ld de,editor		;8479   ; y vuelta al menu
	push de			;847c
	jp (hl)			;847d

; ----------------------------------------------------------------------
; DATOS tabla_editor: SCREEN EDIT, SCENE SELECT, SCENE SAVE, SCENE LOAD, SCENE
;   VERIFY, SCENE COPY, TEST PLAY y EXIT
;   0x847e..0x848e  (16 bytes)
DATA_tabla_editor:
	defw 089bah,089b9h,08687h,084ddh	; 847e  -> edita_escena selecciona_escena graba_escenas carga_escenas
	defw 0885fh,0858eh,0848eh,084cdh	; 8486  -> compara_escenas copia_escena prueba_escena sal_del_editor

; ======================================================================
; CODIGO 0x848e..0x8796  (776 bytes)
; ======================================================================


prueba_escena:		; TEST PLAY: una partida de una sola escena
	call apaga_pantalla		;848e   ; a oscuras mientras se pinta
	call esconde_sprites		;8491   ; ningun sprite a la vista
	xor a			;8494
	ld (0e32eh),a		;8495   ; se esta probando una escena, a cero
	call borra_pantalla		;8498   ; pantalla en blanco
	call pantalla_de_juego		;849b
	call prepara_escena		;849e
	ld a,001h		;84a1   ; modo de prueba
	ld (0e32eh),a		;84a3   ; se esta probando una escena
	ld a,003h		;84a6   ; tres vidas, que no se gastan
	ld (0e30fh),a		;84a8   ; las vidas
	ld a,(0e30ah)		;84ab   ; la escena elegida, a salvo
	push af			;84ae
	ld a,(0e000h)		;84af   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	res 0,a		;84b2   ; con sonido
	ld (0e000h),a		;84b4   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	call vuelta		;84b7   ; el mismo bucle de la partida
	ld a,(0e000h)		;84ba   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	set 0,a		;84bd   ; callado otra vez
	ld (0e000h),a		;84bf   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	pop af			;84c2
	ld (0e30ah),a		;84c3   ; la escena
	call borra_variables		;84c6   ; todas las fichas libres
	call esconde_sprites		;84c9   ; ningun sprite a la vista
	ret			;84cc
sal_del_editor:
	call apaga_pantalla		;84cd   ; a oscuras mientras se pinta
	call esconde_sprites		;84d0   ; ningun sprite a la vista
	pop de			;84d3   ; fuera la vuelta al menu del editor
	xor a			;84d4
	ld (0e32eh),a		;84d5   ; se esta probando una escena, a cero
	res 7,(ix+004h)		;84d8
	ret			;84dc
carga_escenas:		; SCENE LOAD: las cincuenta de golpe, del casete
	call apaga_pantalla		;84dd   ; a oscuras mientras se pinta
	ld a,(0e000h)		;84e0   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	set 2,a		;84e3   ; los sprites, quietos: la rutina del casete no se puede interrumpir
	ld (0e000h),a		;84e5   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	call borra_pantalla		;84e8   ; pantalla en blanco
	ld hl,08cabh		;84eb
	ld b,001h		;84ee
	call pinta_textos		;84f0
	ld a,(0e30ah)		;84f3   ; la escena
	push af			;84f6
	xor a			;84f7
	ld (0e30ah),a		;84f8   ; la escena, a cero
	ld hl,087b4h		;84fb   ; "LOADING   SCENE"
	ld de,03a27h		;84fe
	ld bc,0000fh		;8501
	call ram_a_vram		;8504   ; a la VRAM
	call esconde_sprites		;8507   ; ningun sprite a la vista
	call enciende_pantalla		;850a   ; ya se puede ver
	ld hl,(0e302h)		;850d   ; marcador y record, a la pila: su sitio hace falta
	ld bc,(0e304h)		;8510   ; los puntos, el byte alto
	ld de,(0e306h)		;8514   ; el record, el byte de en medio
	push hl			;8518
	push bc			;8519
	push de			;851a
	ld hl,(0e305h)		;851b   ; el record
	ld bc,(0e307h)		;851e   ; el record, el byte alto
	ld de,(0e309h)		;8522   ; lo que hay detras del record
	push hl			;8526
	push bc			;8527
	push de			;8528
	di			;8529
	call 000e1h		;852a   ; BIOS TAPION - Reads the header block after turning the cassette motor on | espera el tono del principio
	jp c,error_al_cargar		;852d   ; ha fallado
	ld e,006h		;8530
	call espera_e		;8532
	call pinta_now		;8535   ; "NOW"
	di			;8538
	call 000e1h		;8539   ; BIOS TAPION - Reads the header block after turning the cassette motor on | el segundo tono, el de los datos
	jp c,error_al_cargar		;853c
	ld hl,0e021h		;853f   ; detras de la ficha de Gojira
	ld bc,00fa0h		;8542   ; 4000 bytes: cincuenta escenas
carga_byte:
	exx			;8545
	call 000e4h		;8546   ; BIOS TAPIN - Reads data from the tape
	exx			;8549
	jp c,error_al_cargar		;854a
	ld (hl),a			;854d
	inc hl			;854e
	dec bc			;854f
	ld a,c			;8550
	or b			;8551
	jr nz,carga_byte		;8552
	call escenas_a_vram		;8554   ; de la RAM a la VRAM
carga_acabada:		; Tambien se llega aqui desde los errores: su direccion se mete en la pila
	pop de			;8557
	pop bc			;8558
	pop hl			;8559
	ld (0e305h),hl		;855a   ; el record
	ld (0e307h),bc		;855d   ; el record, el byte alto
	ld (0e309h),de		;8561   ; lo que hay detras del record
	pop de			;8565
	pop bc			;8566
	pop hl			;8567
	ld (0e302h),hl		;8568   ; los puntos
	ld (0e304h),bc		;856b   ; los puntos, el byte alto
	ld (0e306h),de		;856f   ; el record, el byte de en medio
	call 000e7h		;8573   ; BIOS TAPIOF - Stops reading from the tape | para el motor
	xor a			;8576
	call 000f3h		;8577   ; BIOS STMOTR - Sets the cassette motor action
	pop af			;857a
	ld (0e30ah),a		;857b   ; la escena
	call borra_mensaje		;857e   ; fuera el mensaje
	res 7,(ix+004h)		;8581
	ld a,(0e000h)		;8585   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	res 2,a		;8588
	ld (0e000h),a		;858a   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	ret			;858d
copia_escena:		; SCENE COPY: se elige una, luego otra, y la primera pisa a la segunda
	call apaga_pantalla		;858e   ; a oscuras mientras se pinta
	ld hl,08cadh		;8591   ; "SCENE COPY"
	exx			;8594
	xor a			;8595
	ld (ix+002h),0fch		;8596   ; el dibujo
	ld (ix+003h),a		;859a   ; el color
	ld (ix+006h),a		;859d   ; lo que tiene que hacer
	ld (0e32fh),a		;85a0   ; la unidad del numero elegido
	ld (0e330h),a		;85a3   ; su decena, por diez
	ld a,(0e30ah)		;85a6   ; la escena
	push af			;85a9
	ld (ix+000h),020h		;85aa   ; su Y
	ld (ix+001h),010h		;85ae   ; su X
	ld hl,03809h		;85b2
	call edita_muestra		;85b5
	ld hl,08c75h		;85b8   ; el recuadro que marca el numero
	ld de,01fe0h		;85bb
	ld bc,00020h		;85be
	call ram_a_vram		;85c1   ; a la VRAM
	call borra_pantalla		;85c4   ; pantalla en blanco
	exx			;85c7
	ld b,001h		;85c8
	call pinta_textos		;85ca
	ld hl,03882h		;85cd   ; fila 4, columna 2
	ld a,001h		;85d0   ; del 1 al 50
	ld b,005h		;85d2   ; cinco filas de diez
copia_fila:
	push bc			;85d4
	ld b,00ah		;85d5
copia_numero:
	push bc			;85d7
	push af			;85d8
	call numero_de_dos		;85d9   ; el numero, en dos cifras
	pop af			;85dc
	inc hl			;85dd   ; deja una letra de hueco
	inc hl			;85de   ; el numero siguiente
	inc a			;85df
	pop bc			;85e0
	djnz copia_numero		;85e1
	ld de,00022h		;85e3   ; a la fila de numeros siguiente
	add hl,de			;85e6
	pop bc			;85e7
	djnz copia_fila		;85e8
	call enciende_pantalla		;85ea   ; ya se puede ver
copia_elige:
	call elige_numero		;85ed   ; a esperar un numero
	bit 7,(ix+004h)		;85f0   ; ESC
	jr nz,copia_de		;85f4
	pop af			;85f6
	ld (0e30ah),a		;85f7   ; la escena
	ret			;85fa
copia_de:
	ld a,(0e32fh)		;85fb   ; la decena y la unidad
	ld b,a			;85fe
	ld a,(0e330h)		;85ff   ; su decena, por diez
	add a,b			;8602
	ld (0e30ah),a		;8603   ; la escena
	push af			;8606
	call pinta_escena_elegida		;8607
	ld hl,087c3h		;860a   ; "COPY FROM SCENE"
	ld de,03a27h		;860d
	ld bc,0000fh		;8610
	call ram_a_vram		;8613   ; a la VRAM
	ld a,0d0h		;8616
	ld hl,03b00h		;8618
	call escribe_vram		;861b
copia_espera:
	call lee_mando		;861e   ; mando y teclas
	ld a,(0e300h)		;8621   ; el mando
	and 030h		;8624
	cp 030h		;8626
	jr nz,copia_espera		;8628
	call elige_numero		;862a   ; la de destino
	bit 7,(ix+004h)		;862d   ; el estado
	jr nz,copia_a		;8631
	pop af			;8633
	pop af			;8634
	ld (0e30ah),a		;8635   ; la escena
	ret			;8638
copia_a:
	ld a,(0e32fh)		;8639   ; la unidad del numero elegido
	ld b,a			;863c
	ld a,(0e330h)		;863d   ; su decena, por diez
	add a,b			;8640
	ld b,a			;8641
	pop af			;8642
	ld (0e30ah),a		;8643   ; la escena
	push bc			;8646
	call datos_de_escena		;8647   ; los 80 bytes de la primera
	ex de,hl			;864a
	ld de,0e021h		;864b   ; la ficha del golpe; en el editor, el almacen de escenas
	ld bc,00050h		;864e
	call vram_a_ram		;8651   ; de la VRAM a la RAM
	pop bc			;8654
	ld a,b			;8655
	ld (0e30ah),a		;8656   ; la escena
	call datos_de_escena		;8659   ; encima de la segunda
	ld hl,0e021h		;865c   ; la ficha del golpe; en el editor, el almacen de escenas
	ld bc,00050h		;865f
	call ram_a_vram		;8662   ; a la VRAM
	ld hl,0e021h		;8665   ; prepara un borrado que luego no hace: falta el "ldir"
	ld de,0e022h		;8668   ; el segundo byte del almacen
	ld (hl),000h		;866b
	ld bc,0009fh		;866d
	ld a,0d0h		;8670
	call esconde_sprites		;8672   ; ningun sprite a la vista
copia_suelta:
	call lee_mando		;8675   ; mando y teclas
	ld a,(0e300h)		;8678   ; el mando
	and 030h		;867b
	cp 030h		;867d
	jr nz,copia_suelta		;867f
	call borra_mensaje		;8681   ; fuera el mensaje
	jp copia_elige		;8684
graba_escenas:		; SCENE SAVE: las cincuenta, en el casete
	call apaga_pantalla		;8687   ; a oscuras mientras se pinta
	ld a,(0e000h)		;868a   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	set 2,a		;868d
	ld (0e000h),a		;868f   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	call borra_pantalla		;8692   ; pantalla en blanco
	ld hl,08ca9h		;8695
	ld b,001h		;8698
	call pinta_textos		;869a
	ld a,(0e30ah)		;869d   ; la escena
	push af			;86a0
	xor a			;86a1
	ld (0e30ah),a		;86a2   ; la escena, a cero
	ld hl,08796h		;86a5   ; "SAVING    SCENE"
	ld de,03a27h		;86a8
	ld bc,0000fh		;86ab
	call ram_a_vram		;86ae   ; a la VRAM
	call esconde_sprites		;86b1   ; ningun sprite a la vista
	call enciende_pantalla		;86b4   ; ya se puede ver
	di			;86b7
	ld a,001h		;86b8   ; arranca el motor
	call 000f3h		;86ba   ; BIOS STMOTR - Sets the cassette motor action
	ld e,00ch		;86bd   ; y le da unos segundos
	call espera_e		;86bf
	ld hl,(0e302h)		;86c2   ; marcador y record, a la pila
	ld bc,(0e304h)		;86c5   ; los puntos, el byte alto
	ld de,(0e306h)		;86c9   ; el record, el byte de en medio
	push hl			;86cd
	push bc			;86ce
	push de			;86cf
	ld hl,(0e305h)		;86d0   ; el record
	ld bc,(0e307h)		;86d3   ; el record, el byte alto
	ld de,(0e309h)		;86d7   ; lo que hay detras del record
	push hl			;86db
	push bc			;86dc
	push de			;86dd
	call escenas_a_ram		;86de   ; las cincuenta, a la RAM
	di			;86e1
	xor a			;86e2   ; tono largo
	call 000eah		;86e3   ; BIOS TAPOON - Turns on the cassette motor and writes the header
	jp c,error_al_grabar		;86e6
	ld e,001h		;86e9
	call espera_e		;86eb
	call pinta_now		;86ee
	di			;86f1
	xor a			;86f2   ; y otro delante de los datos
	call 000eah		;86f3   ; BIOS TAPOON - Turns on the cassette motor and writes the header
	jp c,error_al_grabar		;86f6
	ld hl,0e021h		;86f9   ; la ficha del golpe; en el editor, el almacen de escenas
	ld bc,00fa0h		;86fc   ; 4000 bytes
graba_byte:
	ld a,(hl)			;86ff
	inc hl			;8700
	exx			;8701
	call 000edh		;8702   ; BIOS TAPOUT - Writes data on the tape
	exx			;8705
	jp c,error_al_grabar		;8706
	dec bc			;8709
	ld a,b			;870a
	or c			;870b
	jr nz,graba_byte		;870c
graba_acaba:		; Aqui vuelve tambien si falla
	call 000f0h		;870e   ; BIOS TAPOOF - Stops writing on the tape
	xor a			;8711
	call 000f3h		;8712   ; BIOS STMOTR - Sets the cassette motor action
	ld hl,0e021h		;8715   ; limpia la RAM usada
	ld de,0e022h		;8718   ; el segundo byte del almacen
	ld (hl),000h		;871b
	ld bc,00fa0h		;871d   ; un byte de mas: el primero de la pila de abajo
	ldir		;8720
	call borra_mensaje		;8722   ; fuera el mensaje
	pop de			;8725
	pop bc			;8726
	pop hl			;8727
	ld (0e305h),hl		;8728   ; el record
	ld (0e307h),bc		;872b   ; el record, el byte alto
	ld (0e309h),de		;872f   ; lo que hay detras del record
	pop de			;8733
	pop bc			;8734
	pop hl			;8735
	ld (0e302h),hl		;8736   ; los puntos
	ld (0e304h),bc		;8739   ; los puntos, el byte alto
	ld (0e306h),de		;873d   ; el record, el byte de en medio
	pop af			;8741
	ld (0e30ah),a		;8742   ; la escena
	res 7,(ix+004h)		;8745
	ld a,(0e000h)		;8749   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	res 2,a		;874c
	ld (0e000h),a		;874e   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	ret			;8751
error_al_cargar:		; El aviso se escribe desde la cuarta letra de "LOADING": "LOA" y "D ERR " dan LOAD ERR
	ld hl,carga_acabada		;8752   ; por donde seguir despues
	push hl			;8755
	ld hl,087e1h		;8756
	jr error_pinta		;8759
error_al_comparar:		; "VER" de "VERIFYING" e "IFYERR": VERIFYERR
	ld hl,carga_acabada		;875b
	push hl			;875e
	ld hl,087d5h		;875f
	jr error_pinta		;8762
error_al_grabar:		; "SAV" de "SAVING" y "E ERR ": SAVE ERR
	ld hl,graba_acaba		;8764
	push hl			;8767
	ld hl,087dbh		;8768
error_pinta:
	ld de,03a2ah		;876b   ; tres letras mas alla de donde empieza el rotulo
	ld bc,00006h		;876e
	call ram_a_vram		;8771   ; a la VRAM
	ld e,004h		;8774   ; unos segundos para leerlo
	call espera_e		;8776
	xor a			;8779
	call 000f3h		;877a   ; BIOS STMOTR - Sets the cassette motor action
borra_mensaje:
	ld hl,03a20h		;877d   ; fila 17
	ld bc,00020h		;8780
	ld a,020h		;8783
	call rellena_vram		;8785
	ret			;8788
pinta_now:
	ld hl,087d2h		;8789
	ld de,03a37h		;878c
	ld bc,00003h		;878f
	call ram_a_vram		;8792   ; a la VRAM
	ret			;8795

; ----------------------------------------------------------------------
; DATOS textos_casete: "SAVING SCENE", "VERIFYING SCENE", "LOADING SCENE" y
;   "COPY FROM SCENE", de quince letras
;   0x8796..0x87d2  (60 bytes)
DATA_textos_casete:
	defb 053h,041h,056h,049h,04eh,047h,020h,020h,020h,020h,053h,043h,045h,04eh,045h	; 8796  SAVING    SCENE
	defb 056h,045h,052h,049h,046h,059h,049h,04eh,047h,020h,053h,043h,045h,04eh,045h	; 87a5  VERIFYING SCENE
	defb 04ch,04fh,041h,044h,049h,04eh,047h,020h,020h,020h,053h,043h,045h,04eh,045h	; 87b4  LOADING   SCENE
	defb 043h,04fh,050h,059h,020h,046h,052h,04fh,04dh,020h,053h,043h,045h,04eh,045h	; 87c3  COPY FROM SCENE

; ----------------------------------------------------------------------
; DATOS texto_now: "NOW"
;   0x87d2..0x87d5  (3 bytes)
DATA_texto_now:
	defb 04eh,04fh,057h	; 87d2

; ----------------------------------------------------------------------
; DATOS textos_error: "IFYERR", "E ERR " y "D ERR ": los finales de VERIFYERR,
;   SAVE ERR y LOAD ERR
;   0x87d5..0x87e7  (18 bytes)
DATA_textos_error:
	defb 049h,046h,059h,045h,052h,052h	; 87d5
	defb 045h,020h,045h,052h,052h,020h	; 87db
	defb 044h,020h,045h,052h,052h,020h	; 87e1

; ======================================================================
; CODIGO 0x87e7..0x8c35  (1102 bytes)
; ======================================================================


escenas_a_ram:		; Las cincuenta del editor, de la VRAM a la RAM
	ld b,032h		;87e7   ; cincuenta
	ld de,0e021h		;87e9   ; la ficha del golpe; en el editor, el almacen de escenas
	xor a			;87ec
escenas_a_ram_una:
	push bc			;87ed
	push af			;87ee
	push de			;87ef   ; los registros, a salvo del BIOS
	call datos_en_vram		;87f0   ; donde esta en la VRAM
	ex de,hl			;87f3
	pop de			;87f4
	push de			;87f5
	ld bc,00050h		;87f6   ; 80 bytes
	call vram_a_ram		;87f9   ; de la VRAM a la RAM
	pop de			;87fc
	ld hl,00050h		;87fd
	add hl,de			;8800   ; 80 bytes mas alla
	ex de,hl			;8801
	pop af			;8802
	inc a			;8803
	pop bc			;8804
	djnz escenas_a_ram_una		;8805
	ret			;8807
escenas_a_vram:		; Y de vuelta. Luego borra la RAM
	ld b,032h		;8808
	ld hl,0e021h		;880a   ; la ficha del golpe; en el editor, el almacen de escenas
	xor a			;880d
escenas_a_vram_una:
	push bc			;880e
	push af			;880f
	push hl			;8810
	call datos_en_vram		;8811   ; donde va en la VRAM
	pop hl			;8814
	push hl			;8815
	ld bc,00050h		;8816
	call ram_a_vram		;8819   ; a la VRAM
	pop hl			;881c
	ld de,00050h		;881d
	add hl,de			;8820
	pop af			;8821
	inc a			;8822
	pop bc			;8823
	djnz escenas_a_vram_una		;8824
	ld hl,0e021h		;8826   ; la ficha del golpe; en el editor, el almacen de escenas
	ld de,0e022h		;8829   ; el segundo byte del almacen
	ld (hl),000h		;882c
	ld bc,00fa0h		;882e
	ldir		;8831
	ret			;8833
trae_escena_copia:		; La escena marcada en la pantalla de copiar, a la RAM. Nadie la llama
	ld a,(0e330h)		;8834   ; su decena, por diez
	ld b,a			;8837
	ld a,(0e32fh)		;8838   ; la unidad del numero elegido
	add a,b			;883b
	ld (0e30ah),a		;883c   ; la escena
	call datos_de_escena		;883f
	ex de,hl			;8842
	ld de,0e021h		;8843   ; la ficha del golpe; en el editor, el almacen de escenas
	ld bc,00050h		;8846
	call vram_a_ram		;8849   ; de la VRAM a la RAM
pinta_escena_elegida:
	ld a,(0e30ah)		;884c   ; la escena
	ld hl,03a37h		;884f   ; fila 17, columna 23
	inc a			;8852
	call numero_de_dos		;8853
	ld hl,03b00h		;8856
	ld a,0d0h		;8859
	call escribe_vram		;885b
	ret			;885e
compara_escenas:		; SCENE VERIFY: lo del casete contra lo que hay
	call apaga_pantalla		;885f   ; a oscuras mientras se pinta
	ld a,(0e000h)		;8862   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	set 2,a		;8865
	ld (0e000h),a		;8867   ; el estado general: 0 en el editor, 1 sin pausa, 2 la interrupcion no toca nada, 6 pantalla encendida
	call borra_pantalla		;886a   ; pantalla en blanco
	ld hl,08cafh		;886d
	ld b,001h		;8870
	call pinta_textos		;8872
	ld a,(0e30ah)		;8875   ; la escena
	push af			;8878
	ld hl,087a5h		;8879   ; "VERIFYING SCENE"
	ld de,03a27h		;887c
	ld bc,0000fh		;887f
	call ram_a_vram		;8882   ; a la VRAM
	call esconde_sprites		;8885   ; ningun sprite a la vista
	call enciende_pantalla		;8888   ; ya se puede ver
	ld hl,(0e302h)		;888b   ; los puntos
	ld bc,(0e304h)		;888e   ; los puntos, el byte alto
	ld de,(0e306h)		;8892   ; el record, el byte de en medio
	push hl			;8896
	push bc			;8897
	push de			;8898
	ld hl,(0e305h)		;8899   ; el record
	ld bc,(0e307h)		;889c   ; el record, el byte alto
	ld de,(0e309h)		;88a0   ; lo que hay detras del record
	push hl			;88a4
	push bc			;88a5
	push de			;88a6
	di			;88a7
	call 000e1h		;88a8   ; BIOS TAPION - Reads the header block after turning the cassette motor on
	jp c,error_al_comparar		;88ab
	ld e,006h		;88ae
	call espera_e		;88b0
	call pinta_now		;88b3
	di			;88b6
	call 000e1h		;88b7   ; BIOS TAPION - Reads the header block after turning the cassette motor on
	jp c,error_al_comparar		;88ba
	ld hl,0e021h		;88bd   ; la ficha del golpe; en el editor, el almacen de escenas
	ld bc,00fa0h		;88c0
compara_byte_cinta:
	exx			;88c3
	call 000e4h		;88c4   ; BIOS TAPIN - Reads data from the tape
	exx			;88c7
	jp c,error_al_comparar		;88c8
	ld (hl),a			;88cb
	inc hl			;88cc
	dec bc			;88cd
	ld a,c			;88ce
	or b			;88cf
	jr nz,compara_byte_cinta		;88d0
	call 000e7h		;88d2   ; BIOS TAPIOF - Stops reading from the tape
	xor a			;88d5
	call 000f3h		;88d6   ; BIOS STMOTR - Sets the cassette motor action
	ld b,031h		;88d9   ; 49: la cincuenta no se compara
	ld de,0e021h		;88db   ; la ficha del golpe; en el editor, el almacen de escenas
	xor a			;88de
compara_una:
	push bc			;88df   ; la escena que toca
	push af			;88e0
	push de			;88e1
	call datos_en_vram		;88e2   ; donde esta en la VRAM
	ex de,hl			;88e5
	pop de			;88e6
	push de			;88e7
	ld b,050h		;88e8   ; ochenta bytes
compara_byte:
	push de			;88ea
	push hl			;88eb
	call lee_vram		;88ec   ; el byte de la VRAM
	pop hl			;88ef
	pop de			;88f0
	ld c,a			;88f1
	ld a,(de)			;88f2   ; y el del casete
	inc de			;88f3
	inc hl			;88f4
	cp c			;88f5
	jp nz,compara_mal		;88f6   ; distinto
	djnz compara_byte		;88f9   ; el siguiente
	pop de			;88fb
	ld hl,00050h		;88fc
	add hl,de			;88ff   ; la escena siguiente
	ex de,hl			;8900
	pop af			;8901
	inc a			;8902
	pop bc			;8903
	djnz compara_una		;8904   ; quedan mas
	jp carga_acabada		;8906   ; todas iguales
compara_mal:
	pop bc			;8909   ; limpia la pila
	pop de			;890a
	pop af			;890b
	jp error_al_comparar		;890c
elige_numero:		; Mueve el recuadro por los cincuenta numeros, hasta un boton o ESC
	call lee_mando_con_repeticion		;890f
	call lee_mando		;8912   ; mando y teclas
	ld a,(0e35ah)		;8915   ; lo recien apretado
	bit 2,a		;8918
	jr nz,elige_izquierda		;891a
	bit 3,a		;891c
	jr nz,elige_derecha		;891e
	bit 0,a		;8920
	jp nz,elige_arriba		;8922
	bit 1,a		;8925
	jp nz,elige_abajo		;8927
elige_numero_sigue:
	ld a,(0e300h)		;892a   ; el mando
	bit 4,a		;892d
	ret z			;892f   ; boton A
	bit 5,a		;8930
	ret z			;8932   ; boton B
	ld a,(ix+003h)		;8933   ; el recuadro cambia de color
	inc a			;8936
	and 00fh		;8937
	ld (ix+003h),a		;8939   ; el color
	call espera_cuadro		;893c   ; un cuadro
	call mira_esc_editor		;893f   ; ESC
	bit 7,(ix+004h)		;8942   ; el estado
	ret z			;8946
	jr elige_numero		;8947
elige_izquierda:
	ld a,(0e32fh)		;8949   ; la unidad del numero elegido
	or a			;894c
	jr z,elige_fila_anterior		;894d
	dec a			;894f
	ld (0e32fh),a		;8950   ; la unidad del numero elegido
	ld a,(ix+001h)		;8953   ; su X
	sub 018h		;8956   ; 24 puntos entre numero y numero
elige_x:
	ld (ix+001h),a		;8958   ; su X
elige_nada:
	jr elige_numero_sigue		;895b
elige_fila_anterior:
	ld a,(0e330h)		;895d   ; su decena, por diez
	or a			;8960
	jr z,elige_nada		;8961
	ld a,009h		;8963   ; al ultimo de la fila de arriba
	ld (0e32fh),a		;8965   ; la unidad del numero elegido
	ld (ix+001h),0e8h		;8968   ; su X
	jr elige_arriba		;896c
elige_derecha:
	ld a,(0e32fh)		;896e   ; la unidad del numero elegido
	cp 009h		;8971
	jr nc,elige_fila_siguiente		;8973
	inc a			;8975
	ld (0e32fh),a		;8976   ; la unidad del numero elegido
	ld a,(ix+001h)		;8979   ; su X
	add a,018h		;897c
	jr elige_x		;897e
elige_fila_siguiente:
	ld a,(0e330h)		;8980   ; su decena, por diez
	cp 028h		;8983
	jr nc,elige_nada		;8985
	xor a			;8987
	ld (0e32fh),a		;8988   ; la unidad del numero elegido, a cero
	ld (ix+001h),010h		;898b   ; su X
	jr elige_abajo		;898f
elige_arriba:
	ld a,(0e330h)		;8991   ; su decena, por diez
	or a			;8994
	jr z,elige_nada		;8995
	sub 00ah		;8997   ; diez menos
	ld (0e330h),a		;8999   ; su decena, por diez
	ld a,(ix+000h)		;899c   ; su Y
	sub 010h		;899f
elige_y:
	ld (ix+000h),a		;89a1   ; su Y
	jr elige_nada		;89a4
elige_abajo:
	ld a,(0e330h)		;89a6   ; su decena, por diez
	cp 028h		;89a9   ; la quinta fila es la ultima
	jr nc,elige_nada		;89ab
	add a,00ah		;89ad
	ld (0e330h),a		;89af   ; su decena, por diez
	ld a,(ix+000h)		;89b2   ; su Y
	add a,010h		;89b5
	jr elige_y		;89b7
selecciona_escena:		; SCENE SELECT: nada, ya se elige con los cursores desde el menu
	ret			;89b9
edita_escena:		; SCREEN EDIT
	ld ix,0e001h		;89ba   ; la ficha de Gojira
	call apaga_pantalla		;89be   ; a oscuras mientras se pinta
	xor a			;89c1
	ld hl,0e318h		;89c2   ; el cursor, en la primera casilla
	ld (hl),a			;89c5
	inc hl			;89c6
	ld (hl),a			;89c7
	ld (ix+002h),0fch		;89c8   ; el recuadro del cursor
	ld (ix+003h),a		;89cc   ; el color
	ld (ix+006h),a		;89cf   ; lo que tiene que hacer
	ld a,0d0h		;89d2
	ld hl,03b00h		;89d4
	call escribe_vram		;89d7
	ld hl,03809h		;89da   ; la casilla que se va a poner, arriba
	call edita_muestra		;89dd
	ld hl,08c35h		;89e0
	ld de,01fe0h		;89e3
	ld bc,00020h		;89e6
	call ram_a_vram		;89e9   ; a la VRAM
	call borra_campo		;89ec
	call monta_escena		;89ef   ; la escena, con todo a la vista
	ld a,(0e34eh)		;89f2   ; el objeto de la escena
	or a			;89f5   ; trae un objeto
	jr nz,edita_objeto		;89f6
	ld a,001h		;89f8   ; si no, el reloj
	ld (0e34eh),a		;89fa   ; el objeto de la escena
edita_objeto:
	call dibujo_del_objeto		;89fd
	call enciende_pantalla		;8a00   ; ya se puede ver
edita_vuelta:
	call lee_mando_con_repeticion		;8a03
	call lee_mando		;8a06   ; mando y teclas
	ld a,(ix+003h)		;8a09   ; el recuadro cambia de color
	inc a			;8a0c
	and 00fh		;8a0d
	ld (ix+003h),a		;8a0f   ; el color
	call mira_esc_editor		;8a12
	bit 7,(ix+004h)		;8a15   ; ESC: se acabo
	jr nz,edita_teclas		;8a19
	call guarda_escena		;8a1b   ; y se guarda
	ret			;8a1e
edita_teclas:
	ld a,(0e300h)		;8a1f   ; el mando
	bit 5,a		;8a22   ; boton B: elegir la casilla
	jp z,edita_elige		;8a24
	bit 4,a		;8a27   ; boton A: ponerla
	call z,edita_pon		;8a29
	ld a,007h		;8a2c
	call 00141h		;8a2e   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 3,a		;8a31   ; TAB: borrar
	call z,edita_borra		;8a33
	call edita_cursor		;8a36   ; el cursor
	call cursor_en_puntos		;8a39
	ld (ix+000h),h		;8a3c   ; su Y
	ld (ix+001h),l		;8a3f   ; su X
edita_espera:
	call espera_cuadro		;8a42   ; un cuadro
	jr edita_vuelta		;8a45
edita_pon:
	call cursor_en_pantalla		;8a47
	ld a,(0e319h)		;8a4a   ; la casilla que se pone, por cuatro
	jp pinta_casilla		;8a4d
edita_borra:
	call cursor_en_pantalla		;8a50
	xor a			;8a53   ; vacio
	jp pinta_casilla		;8a54
edita_muestra:
	ld a,(0e319h)		;8a57   ; la casilla que se pone, por cuatro
	jp pinta_casilla		;8a5a
edita_elige:
	ld (ix+000h),000h		;8a5d   ; el recuadro, arriba, sobre la muestra
	ld (ix+001h),048h		;8a61   ; su X
	ld a,(0e35ah)		;8a65   ; lo recien apretado
	bit 2,a		;8a68   ; izquierda: la casilla siguiente
	jr nz,edita_siguiente		;8a6a
	bit 3,a		;8a6c   ; derecha: la anterior
	jr nz,edita_anterior		;8a6e
	ld a,(0e319h)		;8a70   ; la casilla que se pone, por cuatro
	cp 034h		;8a73   ; la D es la roca con objeto
	jp nz,edita_espera		;8a75
	ld a,(0e35ah)		;8a78   ; lo recien apretado
	bit 1,a		;8a7b   ; y entonces arriba y abajo cambian el objeto
	jr nz,edita_objeto_mas		;8a7d
	bit 0,a		;8a7f
	jr nz,edita_objeto_menos		;8a81
	jp edita_espera		;8a83
edita_siguiente:
	ld a,(0e319h)		;8a86   ; la casilla que se pone, por cuatro
	cp 034h		;8a89
	jr z,edita_a_la_primera		;8a8b
	add a,004h		;8a8d
	jr edita_cambia		;8a8f
edita_anterior:
	ld a,(0e319h)		;8a91   ; la casilla que se pone, por cuatro
	or a			;8a94
	jr z,edita_a_la_ultima		;8a95
	sub 004h		;8a97
edita_cambia:
	ld (0e319h),a		;8a99   ; la casilla que se pone, por cuatro
	ld hl,03809h		;8a9c
	call edita_muestra		;8a9f
	jp edita_espera		;8aa2
edita_a_la_ultima:
	ld a,034h		;8aa5
	jr edita_cambia		;8aa7
edita_a_la_primera:
	xor a			;8aa9
	jr edita_cambia		;8aaa
edita_objeto_mas:
	ld a,(0e34eh)		;8aac   ; el objeto de la escena
	cp 006h		;8aaf   ; seis objetos
	jr z,edita_objeto_uno		;8ab1
	inc a			;8ab3
	jr edita_objeto_pon		;8ab4
edita_objeto_uno:
	ld a,001h		;8ab6
edita_objeto_pon:
	ld (0e34eh),a		;8ab8   ; el objeto de la escena
	call dibujo_del_objeto		;8abb
	jp edita_espera		;8abe
edita_objeto_menos:
	ld a,(0e34eh)		;8ac1   ; el objeto de la escena
	cp 001h		;8ac4
	jr z,edita_objeto_seis		;8ac6
	dec a			;8ac8
	jr edita_objeto_pon		;8ac9
edita_objeto_seis:
	ld a,006h		;8acb
	jr edita_objeto_pon		;8acd
dibujo_del_objeto:		; Los dibujos del objeto E34E, en las letras 94 a 97
	ld a,(0e34eh)		;8acf   ; el objeto de la escena
	dec a			;8ad2
	sla a		;8ad3   ; 32 bytes cada uno
	sla a		;8ad5
	sla a		;8ad7
	sla a		;8ad9
	sla a		;8adb
	ld b,000h		;8add
	ld c,a			;8adf
	ld hl,07a43h		;8ae0
	add hl,bc			;8ae3
	jp objeto_a_letras		;8ae4
edita_cursor:
	ld a,(0e35ah)		;8ae7   ; lo recien apretado
	bit 2,a		;8aea
	jr nz,cursor_izquierda		;8aec
	bit 3,a		;8aee
	jr nz,cursor_derecha		;8af0
	bit 1,a		;8af2
	jr nz,cursor_abajo		;8af4
	bit 0,a		;8af6
	jr nz,cursor_arriba		;8af8
	ret			;8afa
cursor_izquierda:
	ld a,(0e318h)		;8afb   ; la casilla del cursor: fila y columna
	ld c,a			;8afe
	and 00fh		;8aff   ; la columna, en la mitad baja
	or a			;8b01
	jr z,cursor_izquierda_vuelta		;8b02
	dec a			;8b04
	jr cursor_columna		;8b05
cursor_izquierda_vuelta:
	ld a,00eh		;8b07   ; quince columnas
cursor_columna:
	ld b,a			;8b09
	ld a,0f0h		;8b0a
	and c			;8b0c
	or b			;8b0d
cursor_guarda:
	ld (0e318h),a		;8b0e   ; la casilla del cursor: fila y columna
	ret			;8b11
cursor_derecha:
	ld a,(0e318h)		;8b12   ; la casilla del cursor: fila y columna
	ld c,a			;8b15
	and 00fh		;8b16
	cp 00eh		;8b18
	jr nc,cursor_derecha_vuelta		;8b1a
	inc a			;8b1c
	jr cursor_columna		;8b1d
cursor_derecha_vuelta:
	xor a			;8b1f
	jr cursor_columna		;8b20
cursor_arriba:
	ld a,(0e318h)		;8b22   ; la casilla del cursor: fila y columna
	ld c,a			;8b25
	and 0f0h		;8b26   ; la fila, en la alta
	or a			;8b28
	jr z,cursor_arriba_vuelta		;8b29
	sub 010h		;8b2b
	jr cursor_fila		;8b2d
cursor_arriba_vuelta:
	ld a,090h		;8b2f   ; diez filas
cursor_fila:
	ld b,a			;8b31
	ld a,00fh		;8b32
	and c			;8b34
	or b			;8b35
	jr cursor_guarda		;8b36
cursor_abajo:
	ld a,(0e318h)		;8b38   ; la casilla del cursor: fila y columna
	ld c,a			;8b3b
	and 0f0h		;8b3c
	cp 090h		;8b3e
	jr nc,cursor_abajo_vuelta		;8b40
	add a,010h		;8b42
	jr cursor_fila		;8b44
cursor_abajo_vuelta:
	xor a			;8b46
	jr cursor_fila		;8b47
cursor_en_pantalla:		; HL = la direccion en la pantalla de la casilla del cursor
	ld a,(0e318h)		;8b49   ; la casilla del cursor: fila y columna
	ld c,a			;8b4c
	and 0f0h		;8b4d
	srl a		;8b4f
	srl a		;8b51
	srl a		;8b53
	srl a		;8b55
	ld d,000h		;8b57
	ld e,a			;8b59
	ld hl,03821h		;8b5a   ; una casilla antes de la primera fila
	inc a			;8b5d
	ld b,a			;8b5e
	ld de,00040h		;8b5f   ; dos filas de letras por casilla
cursor_en_pantalla_fila:
	add hl,de			;8b62   ; una fila mas
	djnz cursor_en_pantalla_fila		;8b63
	ld a,00fh		;8b65
	and c			;8b67
	sla a		;8b68   ; y dos columnas
	ld e,a			;8b6a   ; la columna
	add hl,de			;8b6b
	ret			;8b6c
cursor_en_puntos:		; H = Y, L = X
	ld a,(0e318h)		;8b6d   ; la casilla del cursor: fila y columna
	ld c,a			;8b70
	and 0f0h		;8b71
	add a,018h		;8b73   ; 24 puntos hasta la primera fila
	ld h,a			;8b75
	ld a,00fh		;8b76
	and c			;8b78
	sla a		;8b79   ; por dieciseis
	sla a		;8b7b
	sla a		;8b7d
	sla a		;8b7f
	add a,008h		;8b81   ; y ocho hasta la primera columna
	ld l,a			;8b83
	ret			;8b84
guarda_escena:		; Lee la pantalla y la vuelve a meter en 80 bytes
	call datos_de_escena		;8b85
	ex af,af'			;8b88
	ld a,001h		;8b89
	ex af,af'			;8b8b
	ld hl,03861h		;8b8c   ; la primera casilla
	ld b,00ah		;8b8f
guarda_fila:
	push bc			;8b91
	ld b,007h		;8b92
guarda_pareja:
	push bc			;8b94
	call lee_vram		;8b95   ; la letra de arriba a la izquierda de la casilla
	inc hl			;8b98
	inc hl			;8b99
	sub 060h		;8b9a   ; la letra, menos 60, entre cuatro: el numero de la casilla
	sla a		;8b9c
	sla a		;8b9e
	and 0f0h		;8ba0   ; en la mitad alta
	ld c,a			;8ba2
	call lee_vram		;8ba3
	sub 060h		;8ba6
	inc hl			;8ba8
	inc hl			;8ba9
	srl a		;8baa
	srl a		;8bac
	and 00fh		;8bae   ; y la siguiente en la baja
	or c			;8bb0
	ex de,hl			;8bb1
	call escribe_vram		;8bb2   ; el byte con las dos, a la VRAM
	inc hl			;8bb5
	ex de,hl			;8bb6
	pop bc			;8bb7
	djnz guarda_pareja		;8bb8
	call lee_vram		;8bba   ; la columna quince
	ld bc,00024h		;8bbd   ; a la fila siguiente
	add hl,bc			;8bc0
	sub 060h		;8bc1
	sla a		;8bc3
	sla a		;8bc5
	and 0f0h		;8bc7
	ex af,af'			;8bc9
	or a			;8bca
	jr z,guarda_ultima		;8bcb   ; solo en la primera fila
	xor a			;8bcd
	ex af,af'			;8bce
	ld b,a			;8bcf
	ld a,(0e34eh)		;8bd0   ; el objeto, en la casilla que sobra
	and 00fh		;8bd3
	or b			;8bd5
	jr guarda_ultima_ya		;8bd6
guarda_ultima:
	ex af,af'			;8bd8
guarda_ultima_ya:
	ex de,hl			;8bd9
	call escribe_vram		;8bda   ; a la VRAM
	inc hl			;8bdd
	ex de,hl			;8bde
	pop bc			;8bdf   ; la fila siguiente
	djnz guarda_fila		;8be0   ; diez
	ret			;8be2
mira_esc_editor:		; ESC apaga la ficha 0, y con eso acaba quien la este usando
	ld a,007h		;8be3
	call 00141h		;8be5   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 2,a		;8be8
	ret nz			;8bea
	res 7,(ix+004h)		;8beb
	ret			;8bef
objeto_a_letras:		; Lleva a los tres tercios los cuatro dibujos de HL y sus colores
	push hl			;8bf0
	ld de,004a0h		;8bf1   ; la letra 94
	ld bc,00020h		;8bf4
	call ram_a_vram		;8bf7   ; a la VRAM
	pop hl			;8bfa
	push hl			;8bfb
	ld de,00ca0h		;8bfc
	ld bc,00020h		;8bff
	call ram_a_vram		;8c02   ; a la VRAM
	pop hl			;8c05
	push hl			;8c06
	ld de,014a0h		;8c07
	ld bc,00020h		;8c0a
	call ram_a_vram		;8c0d   ; a la VRAM
	pop hl			;8c10
	ld bc,000c0h		;8c11   ; los colores estan 192 bytes mas alla
	add hl,bc			;8c14
	push hl			;8c15
	ld de,024a0h		;8c16
	ld bc,00020h		;8c19
	call ram_a_vram		;8c1c   ; a la VRAM
	pop hl			;8c1f
	push hl			;8c20
	ld de,02ca0h		;8c21
	ld bc,00020h		;8c24
	call ram_a_vram		;8c27   ; a la VRAM
	pop hl			;8c2a
	ld de,034a0h		;8c2b
	ld bc,00020h		;8c2e
	call ram_a_vram		;8c31   ; a la VRAM
	ret			;8c34

; ----------------------------------------------------------------------
; DATOS marcas_editor: Tres sprites: el recuadro del editor, la mano de los
;   menus y el recuadro de la pantalla de copiar
;   0x8c35..0x8c95  (96 bytes)
DATA_marcas_editor:
	defb 0ffh,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0ffh	; 8c35  ................
	defb 0ffh,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,0ffh	; 8c45  ................
	defb 007h,00fh,0eeh,0eeh,0efh,0ech,0ach,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; 8c55  ................
	defb 0c0h,0dfh,0efh,070h,010h,0a0h,060h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; 8c65  ...p..`.........
	defb 0ffh,080h,080h,080h,080h,080h,080h,080h,0ffh,000h,000h,000h,000h,000h,000h,000h	; 8c75  ................
	defb 0ffh,001h,001h,001h,001h,001h,001h,001h,0ffh,000h,000h,000h,000h,000h,000h,000h	; 8c85  ................

; ----------------------------------------------------------------------
; DATOS tabla_textos_editor: Diez para el menu; detras, los titulos de grabar,
;   cargar, copiar y comparar
;   0x8c95..0x8cb1  (28 bytes)
DATA_tabla_textos_editor:
	defw 08ce7h,08cf5h,08d04h,08d11h	; 8c95
	defw 08d46h,08d4dh,08d55h,08d2dh	; 8c9d
	defw 08d1eh,08d3ah,08cb1h,08cbeh	; 8ca5  -> 0x8d1e 0x8d3a DATA_textos_editor 0x8cbe
	defw 08ccbh,08cd8h	; 8cad

; ----------------------------------------------------------------------
; DATOS textos_editor: Cuantas letras, donde van y las letras. "PARTS" y
;   "SCENE" son los rotulos de la primera fila
;   0x8cb1..0x8d5d  (172 bytes)
DATA_textos_editor:
	defb 00ah,0a5h,038h,053h,043h,045h,04eh,045h,020h,053h,041h,056h,045h	; 8cb1  ..8SCENE SAVE
	defb 00ah,0a5h,038h,053h,043h,045h,04eh,045h,020h,04ch,04fh,041h,044h	; 8cbe  ..8SCENE LOAD
	defb 00ah,023h,038h,053h,043h,045h,04eh,045h,020h,043h,04fh,050h,059h	; 8ccb  .#8SCENE COPY
	defb 00ch,0a5h,038h,053h,043h,045h,04eh,045h,020h,056h,045h,052h,049h,046h,059h	; 8cd8  ..8SCENE VERIFY
	defb 00bh,0cbh,038h,053h,043h,052h,045h,045h,04eh,020h,045h,044h,049h,054h	; 8ce7  ..8SCREEN EDIT
	defb 00ch,00bh,039h,053h,043h,045h,04eh,045h,020h,053h,045h,04ch,045h,043h,054h	; 8cf5  ..9SCENE SELECT
	defb 00ah,04bh,039h,053h,043h,045h,04eh,045h,020h,053h,041h,056h,045h	; 8d04  .K9SCENE SAVE
	defb 00ah,08bh,039h,053h,043h,045h,04eh,045h,020h,04ch,04fh,041h,044h	; 8d11  ..9SCENE LOAD
	defb 00ch,0cbh,039h,053h,043h,045h,04eh,045h,020h,056h,045h,052h,049h,046h,059h	; 8d1e  ..9SCENE VERIFY
	defb 00ah,00bh,03ah,053h,043h,045h,04eh,045h,020h,043h,04fh,050h,059h	; 8d2d  ..:SCENE COPY
	defb 009h,04bh,03ah,054h,045h,053h,054h,020h,050h,04ch,041h,059h	; 8d3a  .K:TEST PLAY
	defb 004h,08bh,03ah,045h,058h,049h,054h	; 8d46
	defb 005h,023h,038h,050h,041h,052h,054h,053h	; 8d4d  .#8PARTS
	defb 005h,02eh,038h,053h,043h,045h,04eh,045h	; 8d55  ..8SCENE

; ----------------------------------------------------------------------
; DATOS nombres_escenas: Los 49 nombres, uno detras de otro. La ultima letra
;   de cada uno lleva el bit 7
;   0x8d5d..0x8e92  (309 bytes)
DATA_nombres_escenas:
	defb 04ah,041h,04eh,055h,0d3h,054h,048h,041h,04eh,04bh,0d3h,04ch,055h,04eh,04ch,055h	; 8d5d  JANU.THANK.LUNLU
	defb 0ceh,044h,04fh,04dh,049h,04eh,0cfh,053h,054h,04fh,050h,050h,045h,0d2h,048h,045h	; 8d6d  .DOMIN.STOPPE.HE
	defb 04ch,050h,0a1h,047h,041h,054h,045h,04bh,045h,045h,050h,045h,0d2h,05ah,04fh,04eh	; 8d7d  LP.GATEKEEPE.ZON
	defb 0c5h,050h,049h,0d4h,04fh,046h,046h,020h,04ch,049h,04dh,049h,054h,0d3h,049h,04eh	; 8d8d  .PI.OFF LIMIT.IN
	defb 053h,048h,041h,04ch,04ch,041h,0c8h,048h,041h,052h,04dh,041h,047h,045h,044h,04fh	; 8d9d  SHALLA.HARMAGEDO
	defb 0ceh,04dh,045h,054h,045h,04fh,0d2h,046h,041h,0d2h,049h,048h,053h,049h,04eh,020h	; 8dad  .METEO.FA.IHSIN 
	defb 049h,049h,043h,053h,0c1h,050h,055h,05ah,05ah,04ch,0c5h,050h,045h,052h,046h,04fh	; 8dbd  IICS.PUZZL.PERFO
	defb 052h,04dh,041h,04eh,043h,0c5h,044h,052h,041h,047h,04fh,0ceh,050h,049h,052h,041h	; 8dcd  RMANC.DRAGO.PIRA
	defb 04eh,048h,0c1h,042h,041h,04ch,04ch,041h,053h,0d4h,04fh,056h,045h,052h,04ch,04fh	; 8ddd  NH.BALLAS.OVERLO
	defb 041h,0c4h,046h,04ch,04fh,057h,045h,0d2h,042h,041h,042h,045h,0cch,04ah,045h,04dh	; 8ded  A.FLOWE.BABE.JEM
	defb 049h,04eh,0c9h,04dh,04fh,0cfh,042h,04fh,0d8h,048h,045h,049h,047h,048h,054h,0d3h	; 8dfd  IN.MO.BO.HEIGHT.
	defb 052h,041h,04bh,04bh,0cfh,04fh,050h,054h,049h,04fh,0ceh,044h,04fh,057h,0ceh,043h	; 8e0d  RAKK.OPTIO.DOW.C
	defb 048h,045h,043h,04bh,045h,0d2h,048h,045h,044h,04fh,052h,0c1h,043h,04fh,052h,0c5h	; 8e1d  HECKE.HEDOR.COR.
	defb 044h,052h,04fh,0d0h,04bh,049h,04ch,04ch,045h,0d2h,050h,052h,04fh,047h,052h,041h	; 8e2d  DRO.KILLE.PROGRA
	defb 04dh,04dh,045h,0d2h,050h,041h,0c3h,044h,045h,053h,054h,052h,04fh,059h,045h,0d2h	; 8e3d  MME.PA.DESTROYE.
	defb 04fh,044h,045h,04fh,0ceh,046h,049h,052h,045h,0a1h,053h,04eh,041h,04bh,0c5h,04bh	; 8e4d  ODEO.FIRE.SNAK.K
	defb 04fh,041h,04ch,041h,054h,041h,04bh,055h,041h,0ceh,04eh,041h,052h,055h,054h,0cfh	; 8e5d  OALATAKUA.NARUT.
	defb 058h,02dh,057h,049h,04eh,0c7h,040h,054h,04fh,048h,0cfh,048h,045h,04ch,0cch,02dh	; 8e6d  X-WIN.@TOH.HEL.-
	defb 020h,026h,020h,0bdh,051h,055h,045h,020h,053h,045h,052h,0c1h,045h,041h,053h,059h	; 8e7d   & .QUE SER.EASY
	defb 020h,057h,049h,05ah,0d9h	; 8e8d

; ======================================================================
; CODIGO 0x8e92..0x8fa6  (276 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL SONIDO =====
; Cinco voces de 35 bytes desde E20E para los tres canales. Cada voz: +0 marcas (0 tono, 1 ruido, 5 calla los demas canales, 6 no se puede cortar), +1 mas marcas, +2 volumen, +3 curva de volumen, +4 vibrato, +5 transporte, +6 cuadros por paso, +7 canal, +8 y +9 por donde va, +A pasos dados, +B lo que dura la nota, +C la nota, +D cuadros que faltan, +E y +F su periodo, +10 y +11 el que suena, +15 el volumen que suena, +16 a +18 el volumen que cambia solo, +19 el corte, +1A el barrido, +1B y +1C la nota a la que se desliza, +1D que sonido es, +1E y +1F el ruido
; En las partituras: por debajo de 80 una nota (0, silencio), que repite la duracion de antes; de E0 en adelante, una duracion (tabla 0x9500); DF y un numero, una duracion suelta; de 80 a 99, una orden
; ----------------------------------------------------------------------
musica:		; Un cuadro de sonido
	ld hl,0e202h		;8e92   ; los avisos del motor
	bit 0,(hl)		;8e95   ; bit 0: hay que callar
	res 0,(hl)		;8e97
	jp nz,cierra_mezclador		;8e99
	bit 1,(hl)		;8e9c   ; bit 1: en pausa
	ret nz			;8e9e
	ld a,0b8h		;8e9f   ; tono en los tres canales, sin ruido
	ld (0e20ah),a		;8ea1   ; el mezclador, para el chip
	sub a			;8ea4   ; y sin volumen, mientras no diga nadie otra cosa
	ld (0e20bh),a		;8ea5   ; los volumenes, para el chip
	ld (0e20ch),a		;8ea8   ; el volumen del canal B
	ld (0e20dh),a		;8eab   ; el volumen del canal C
	ld ix,0e20eh		;8eae   ; la primera voz
	ld b,005h		;8eb2   ; cinco voces
musica_voz:
	ld a,(ix+000h)		;8eb4   ; las marcas
	ld d,a			;8eb7   ; D: las marcas
	ld e,(ix+001h)		;8eb8   ; E: las otras marcas
	and a			;8ebb
	jp z,musica_otra_voz		;8ebc   ; libre
	exx			;8ebf
	dec (ix+00dh)		;8ec0   ; sigue en el mismo paso
	jr nz,musica_suena		;8ec3
	ld a,(ix+006h)		;8ec5   ; cuadros por paso
	ld (ix+00dh),a		;8ec8   ; cuadros que faltan
	inc (ix+00ah)		;8ecb   ; los pasos dados
	ld a,(ix+00ah)		;8ece
	cp (ix+00bh)		;8ed1   ; se acabo la nota?
	call z,siguiente_nota		;8ed4   ; la siguiente
musica_suena:
	call curva_de_volumen		;8ed7   ; el volumen, segun su curva
	call periodo_que_suena		;8eda   ; el periodo
	call vibrato		;8edd   ; el vibrato
	exx			;8ee0
	bit 1,d		;8ee1   ; lleva ruido?
	exx			;8ee3
	call nz,ruido		;8ee4
	exx			;8ee7
	bit 7,e		;8ee8   ; el periodo se va barriendo?
	exx			;8eea
	call nz,barre		;8eeb
musica_apunta:
	call apunta_voz		;8eee   ; deja lo suyo listo para el chip
	exx			;8ef1
	bit 5,e		;8ef2   ; el volumen cambia solo?
	jp z,musica_corte		;8ef4
	ld a,(ix+016h)		;8ef7   ; un contador que da la vuelta a su velocidad
	add a,(ix+017h)		;8efa   ; el contador de ese ritmo
	ld (ix+017h),a		;8efd
	jr nc,musica_corte		;8f00
	ld a,(ix+002h)		;8f02   ; el volumen
	cp (ix+018h)		;8f05   ; ha llegado
	jp nz,musica_volumen_mueve		;8f08
	set 1,e		;8f0b
	jp musica_corte		;8f0d
musica_volumen_mueve:
	res 1,e		;8f10
	ld a,(ix+002h)		;8f12   ; el volumen
	inc a			;8f15
	bit 4,e		;8f16   ; sube o baja
	jr z,musica_volumen_pon		;8f18
	sub 002h		;8f1a
musica_volumen_pon:
	ld (ix+002h),a		;8f1c   ; el volumen
musica_corte:
	bit 2,e		;8f1f   ; notas cortadas antes de tiempo?
	jr z,musica_otra_voz		;8f21
	ld a,(ix+00ah)		;8f23   ; los pasos dados
	add a,(ix+019h)		;8f26   ; el corte
	cp (ix+00bh)		;8f29   ; lo que dura la nota
	jr c,musica_otra_voz		;8f2c
	sub a			;8f2e   ; periodo cero: silencio
	ld (ix+00eh),a		;8f2f   ; el periodo
	ld (ix+00fh),a		;8f32   ; el periodo, la parte alta
musica_otra_voz:
	ld (ix+001h),e		;8f35   ; las otras marcas
	ld de,00023h		;8f38   ; 35 bytes por voz
	add ix,de		;8f3b
	dec b			;8f3d
	jp nz,musica_voz		;8f3e
	ld hl,0e203h		;8f41   ; los once registros
	sub a			;8f44
musica_al_chip:
	ld e,(hl)			;8f45
	call 00093h		;8f46   ; BIOS WRTPSG - Writes data to PSG-register | al PSG
	inc hl			;8f49
	inc a			;8f4a   ; del 0 al 10
	cp 00bh		;8f4b
	jp nz,musica_al_chip		;8f4d
	ret			;8f50
barre:		; El periodo sube o baja una fraccion de si mismo en cada cuadro
	ld a,(ix+01ah)		;8f51   ; el barrido
	and a			;8f54
	ret z			;8f55
	ld c,(ix+00eh)		;8f56   ; el periodo
	ld b,(ix+00fh)		;8f59   ; el periodo, la parte alta
	ld h,b			;8f5c
	ld l,c			;8f5d
barre_divide:
	srl b		;8f5e   ; entre dos, tantas veces como diga la orden
	rr c		;8f60
	dec a			;8f62
	jp nz,barre_divide		;8f63
	exx			;8f66
	bit 6,e		;8f67   ; hacia el agudo o hacia el grave
	exx			;8f69
	jr nz,barre_agudo		;8f6a
	add hl,bc			;8f6c
	ld a,h			;8f6d   ; el periodo tiene doce bits
	cp 010h		;8f6e
	jr c,barre_pon		;8f70
	jp barre_se_acaba		;8f72
barre_agudo:
	and a			;8f75
	sbc hl,bc		;8f76
	jr nc,barre_pon		;8f78
barre_se_acaba:
	ld hl,00000h		;8f7a
barre_pon:
	ld (ix+00eh),l		;8f7d   ; el periodo
	ld (ix+00fh),h		;8f80   ; el periodo, la parte alta
	ret			;8f83
siguiente_nota:
	ld e,(ix+008h)		;8f84   ; por donde va
	ld d,(ix+009h)		;8f87   ; por donde va, la parte alta
	dec de			;8f8a
lee_partitura:		; Se vuelve aqui despues de cada orden: 0x8F9A mete esta direccion en la pila
	inc de			;8f8b
	ld a,(de)			;8f8c
	bit 7,a		;8f8d
	jp z,nota		;8f8f   ; menos de 80: una nota
	cp 0dfh		;8f92
	jp nc,repite_nota		;8f94   ; DF o mas: una duracion
	inc de			;8f97
	res 7,a		;8f98   ; el numero de la orden
	ld hl,lee_partitura		;8f9a
	push hl			;8f9d
	ld bc,08fa6h		;8f9e
	call palabra_de_tabla		;8fa1
	ld a,(de)			;8fa4   ; su primer parametro
	jp (hl)			;8fa5

; ----------------------------------------------------------------------
; DATOS tabla_ordenes: Las 26 ordenes, de la 80 a la 99
;   0x8fa6..0x8fda  (52 bytes)
DATA_tabla_ordenes:
	defw 08fdah,08fe1h,08febh,08ff4h	; 8fa6  -> orden_salta orden_repite orden_acaba orden_vibrato
	defw 08ffch,09002h,09008h,09056h	; 8fae  -> orden_desliza orden_no_desliza orden_paso orden_volumen_pon
	defw 08ff8h,0900ch,09042h,09309h	; 8fb6  -> orden_curva orden_transporta orden_volumen_mas suena
	defw 09006h,09017h,0901eh,09025h	; 8fbe  -> orden_nada orden_pon orden_curva_ruido orden_ruido
	defw 09039h,0905ah,09066h,0906eh	; 8fc6  -> orden_marcas orden_copia_de_ram orden_escribe orden_corte
	defw 0907eh,090a4h,090c0h,090c9h	; 8fce  -> orden_volumen_solo orden_barre orden_salta_volumen orden_salta_ram
	defw 090d7h,08fefh	; 8fd6  -> orden_suma_con_tope orden_corta

; ======================================================================
; CODIGO 0x8fda..0x92ea  (784 bytes)
; ======================================================================


orden_salta:		; 80: sigue en otra direccion
	ld l,a			;8fda   ; la parte baja de la direccion
	inc de			;8fdb
	ld a,(de)			;8fdc   ; y la alta
	ld h,a			;8fdd
	ex de,hl			;8fde
	dec de			;8fdf   ; en 0x8F8B se suma uno
	ret			;8fe0
orden_repite:		; 81: resta uno a un byte de la voz y salta mientras no llegue a cero
	call byte_de_la_voz		;8fe1   ; ese byte de la voz
	inc de			;8fe4
	ld a,(de)			;8fe5
	dec (hl)			;8fe6
	jr nz,orden_salta		;8fe7
	inc de			;8fe9
	ret			;8fea
orden_acaba:		; 82: la voz queda libre
	ld (ix+000h),000h		;8feb   ; las marcas
orden_corta:		; 99: deja de leer. La usa el tictac, que ya ha pedido otra musica en su lugar
	pop hl			;8fef   ; fuera las dos vueltas
	pop hl			;8ff0
	jp musica_apunta		;8ff1
orden_vibrato:		; 83. No la usa ninguna partitura
	ld (ix+004h),a		;8ff4   ; el vibrato
	ret			;8ff7
orden_curva:		; 88. No la usa ninguna partitura
	ld (ix+003h),a		;8ff8   ; la curva de volumen
	ret			;8ffb
orden_desliza:		; 84: detras de cada nota va la nota a la que se desliza. No la usa ninguna
	set 3,(ix+001h)		;8ffc
	dec de			;9000
	ret			;9001
orden_no_desliza:		; 85. No la usa ninguna
	res 3,(ix+001h)		;9002
orden_nada:		; 8C. No la usa ninguna
	dec de			;9006
	ret			;9007
orden_paso:		; 86: cuadros por paso. No la usa ninguna
	ld (ix+006h),a		;9008   ; cuadros por paso
	ret			;900b
orden_transporta:		; 89: suma semitonos; con 0, ninguno
	and a			;900c
	jp z,orden_transporta_pon		;900d
	add a,(ix+005h)		;9010   ; el transporte
orden_transporta_pon:
	ld (ix+005h),a		;9013
	ret			;9016
orden_pon:		; 8D: pone un byte de la voz; asi se preparan las repeticiones
	call byte_de_la_voz		;9017   ; ese byte de la voz
	inc de			;901a
	ld a,(de)			;901b
	ld (hl),a			;901c
	ret			;901d
orden_curva_ruido:		; 8E: el ruido va por una curva
	ld (ix+01eh),a		;901e   ; la curva del ruido
	and a			;9021
	jr z,orden_ruido_pon		;9022
	ret			;9024
orden_ruido:		; 8F. No la usa ninguna
	and a			;9025
	jr z,orden_ruido_pon		;9026
	add a,(ix+01fh)		;9028   ; el ruido
	and 01fh		;902b   ; el periodo del ruido tiene cinco bits
orden_ruido_pon:
	ld (ix+01fh),a		;902d   ; el ruido
	ret			;9030
byte_de_la_voz:		; HL = IX + A
	ld c,a			;9031
	ld b,000h		;9032   ; A, a 16 bits
	push ix		;9034   ; HL = la voz
	pop hl			;9036
	add hl,bc			;9037
	ret			;9038
orden_marcas:		; 90: las dos marcas de la voz
	ld (ix+000h),a		;9039   ; las marcas
	inc de			;903c
	ld a,(de)			;903d
	ld (ix+001h),a		;903e   ; las otras marcas
	ret			;9041
orden_volumen_mas:		; 8A: sube o baja el volumen
	ld b,(ix+002h)		;9042   ; el volumen
	bit 7,a		;9045
	jr z,orden_volumen_sube		;9047
	add a,b			;9049
	jr c,orden_volumen_pon		;904a   ; no baja de cero
	sub a			;904c
	jr orden_volumen_pon		;904d
orden_volumen_sube:
	add a,b			;904f
	cp 010h		;9050
	jr c,orden_volumen_pon		;9052
	ld a,00fh		;9054   ; ni pasa de quince
orden_volumen_pon:		; 87. No la usa ninguna
	ld (ix+002h),a		;9056   ; el volumen
	ret			;9059
orden_copia_de_ram:		; 91: copia un byte de la memoria en la voz. No la usa ninguna
	call byte_de_la_voz		;905a   ; ese byte de la voz
	inc de			;905d
	ld a,(de)			;905e
	ld c,a			;905f
	inc de			;9060
	ld a,(de)			;9061
	ld b,a			;9062
	ld a,(bc)			;9063
	ld (hl),a			;9064
	ret			;9065
orden_escribe:		; 92: escribe en la memoria. La musica del final avisa asi de que ha dado una vuelta
	ex de,hl			;9066
	inc hl			;9067   ; la direccion viene detras del valor
	ld e,(hl)			;9068
	inc hl			;9069
	ld d,(hl)			;906a
	ex de,hl			;906b
	ld (hl),a			;906c   ; escrito
	ret			;906d
orden_corte:		; 93. No la usa ninguna
	and a			;906e
	jr nz,orden_corte_pon		;906f
	res 2,(ix+001h)		;9071
	ret			;9075
orden_corte_pon:
	ld (ix+019h),a		;9076   ; el corte
	set 2,(ix+001h)		;9079
	ret			;907d
orden_volumen_solo:		; 94: el volumen va solo hasta el que se diga
	ld b,(ix+001h)		;907e   ; las otras marcas
	res 4,b		;9081
	res 1,b		;9083
	bit 7,a		;9085   ; el bit 7: hacia abajo
	jr z,orden_volumen_solo_a		;9087
	set 4,b		;9089
orden_volumen_solo_a:
	and 00fh		;908b
	ld (ix+018h),a		;908d   ; hasta que volumen
	inc de			;9090
	ld a,(de)			;9091
	ld (ix+016h),a		;9092   ; a que ritmo cambia el volumen
	ld (ix+017h),000h		;9095   ; el contador de ese ritmo
	set 5,b		;9099
	and a			;909b   ; a velocidad cero, no se mueve
	jr nz,orden_volumen_solo_pon		;909c
	res 5,b		;909e
orden_volumen_solo_pon:
	ld (ix+001h),b		;90a0   ; las otras marcas
	ret			;90a3
orden_barre:		; 95: el periodo se barre
	ld b,(ix+001h)		;90a4   ; las otras marcas
	res 6,b		;90a7   ; el bit 7: hacia el agudo
	bit 7,a		;90a9
	jr z,orden_barre_cuanto		;90ab
	set 6,b		;90ad
orden_barre_cuanto:
	set 7,b		;90af
	and 07fh		;90b1
	jr z,orden_barre_no		;90b3
	ld (ix+01ah),a		;90b5   ; cuanto
	jr orden_barre_pon		;90b8
orden_barre_no:
	res 7,b		;90ba
orden_barre_pon:
	ld (ix+001h),b		;90bc   ; las otras marcas
	ret			;90bf
orden_salta_volumen:		; 96: salta cuando el volumen ha llegado
	bit 1,(ix+001h)		;90c0   ; las otras marcas
	jp nz,orden_salta		;90c4
	inc de			;90c7
	ret			;90c8
orden_salta_ram:		; 97: salta si estan encendidos unos bits de la memoria. Con ella el tictac dura lo que el reloj
	ex de,hl			;90c9   ; A son los bits; detras, la direccion que hay que mirar
	inc hl			;90ca
	ld e,(hl)			;90cb
	inc hl			;90cc
	ld d,(hl)			;90cd
	inc hl			;90ce
	ex de,hl			;90cf
	and (hl)			;90d0   ; los bits que interesan
	ld a,(de)			;90d1   ; a donde saltar
	jp nz,orden_salta		;90d2
	inc de			;90d5   ; no estan: sigue adelante
	ret			;90d6
orden_suma_con_tope:		; 98: suma a un byte de la voz, con un limite. No la usa ninguna
	call byte_de_la_voz		;90d7   ; ese byte de la voz
	inc de			;90da
	ld a,(de)			;90db   ; lo que se suma
	add a,(hl)			;90dc
	inc de			;90dd   ; el limite
	ex de,hl			;90de
	bit 7,(hl)		;90df   ; sumando o restando?
	jr nz,suma_negativa		;90e1
	jr c,suma_tope		;90e3
	cp (hl)			;90e5
	jr z,suma_ya		;90e6
	jr c,suma_ya		;90e8
suma_tope:
	ld a,(hl)			;90ea
suma_ya:
	ex de,hl			;90eb
	ld (hl),a			;90ec
	ret			;90ed
suma_negativa:
	jr nc,suma_tope		;90ee
	cp (hl)			;90f0
	jr nc,suma_ya		;90f1
	jr suma_tope		;90f3
repite_nota:		; Una duracion sola: la nota de antes
	push af			;90f5
	ld a,(ix+00ch)		;90f6   ; la nota de antes
	call periodo_de_nota		;90f9
	ld (ix+00fh),b		;90fc   ; el periodo, la parte alta
	ld (ix+00eh),c		;90ff   ; el periodo
	pop af			;9102
	jp nota_duracion_nueva		;9103
nota:
	ld (ix+00ch),a		;9106   ; para poder repetirla
	call periodo_siguiente		;9109   ; su periodo
	ld (ix+00fh),b		;910c   ; el periodo, la parte alta
	ld (ix+00eh),c		;910f   ; el periodo
	bit 3,(ix+001h)		;9112   ; se desliza a otra?
	jp z,nota_duracion		;9116
	ld a,(de)			;9119   ; a esta
	call periodo_siguiente		;911a
	ld (ix+01ch),b		;911d   ; la nota a la que va, la parte alta
	ld (ix+01bh),c		;9120   ; la nota a la que va
nota_duracion:
	ld a,(de)			;9123
	cp 0dfh		;9124   ; no trae duracion
	jp nc,nota_duracion_nueva		;9126
	ld a,(ix+014h)		;9129   ; la de la nota anterior
	jp nota_empieza		;912c
nota_duracion_nueva:
	sub 0dfh		;912f   ; DF: la duracion es el byte siguiente
	jr nz,nota_duracion_tabla		;9131
	inc de			;9133
	ld a,(de)			;9134
	jp nota_duracion_ya		;9135
nota_duracion_tabla:
	dec a			;9138
	ld bc,09500h		;9139   ; las duraciones de siempre
	call palabra_en		;913c
nota_duracion_ya:
	inc de			;913f
nota_empieza:
	ld (ix+009h),d		;9140   ; por donde seguir
	ld (ix+008h),e		;9143   ; por donde va
	ld (ix+00bh),a		;9146   ; lo que dura la nota
	ld d,a			;9149
	ld (ix+014h),a		;914a   ; la duracion de la nota anterior
	ld a,(ix+006h)		;914d   ; cuadros por paso
	ld (ix+00dh),a		;9150   ; cuadros que faltan
	sub a			;9153   ; todas las curvas, desde el principio
	ld (ix+00ah),a		;9154   ; los pasos dados
	ld (ix+012h),a		;9157   ; por donde va la curva
	ld (ix+013h),a		;915a   ; por donde va el vibrato
	ld (ix+020h),a		;915d   ; por donde va la curva del ruido
	exx			;9160
	ld d,(ix+000h)		;9161   ; marcas nuevas
	ld e,(ix+001h)		;9164   ; las otras marcas
	exx			;9167
	ret			;9168
periodo_siguiente:
	inc de			;9169
periodo_de_nota:		; BC = el periodo de la nota A, con el transporte
	and a			;916a
	ld bc,00000h		;916b
	ret z			;916e   ; silencio
	add a,(ix+005h)		;916f   ; el transporte
	dec a			;9172
	ld bc,093ddh		;9173
	call palabra_de_tabla		;9176
	ld c,l			;9179
	ld b,h			;917a
	ret			;917b
curva_de_volumen:
	ld a,(ix+003h)		;917c   ; la curva de volumen
	ld e,a			;917f
	and 07fh		;9180
	jp z,curva_ninguna		;9182   ; sin curva: el volumen tal cual
	add a,a			;9185
	ld hl,0954fh		;9186   ; las diez curvas
	ld c,a			;9189
	ld b,000h		;918a
	add hl,bc			;918c
	ld c,(hl)			;918d
	inc hl			;918e
	ld b,(hl)			;918f
	ld d,(ix+012h)		;9190   ; por donde va la curva
	call lee_curva		;9193   ; el valor que toca
	inc d			;9196
	ld (ix+012h),d		;9197   ; por donde va la curva
	cpl			;919a   ; lo que le falta para quince se le quita al volumen
	add a,010h		;919b
	ld b,a			;919d
	ld a,(ix+002h)		;919e   ; el volumen
	sub b			;91a1
	jr nc,curva_pon		;91a2
	sub a			;91a4
curva_pon:
	ld (ix+015h),a		;91a5   ; el volumen que suena
	ret			;91a8
curva_ninguna:
	ld a,(ix+002h)		;91a9   ; el volumen
	jp curva_pon		;91ac
lee_curva:		; A = el valor D de la curva BC. 80, se queda en el ultimo; 81 y N, vuelve N atras; 82, desde el principio
	ld l,d			;91af
	ld h,000h		;91b0
	add hl,bc			;91b2   ; el valor de este cuadro
	ld a,(hl)			;91b3
	bit 7,a		;91b4   ; un valor corriente
	ret z			;91b6
	cp 080h		;91b7
	jp nz,lee_curva_atras		;91b9
	dec d			;91bc   ; no pasa de ahi
	dec hl			;91bd
	ld a,(hl)			;91be
	ret			;91bf
lee_curva_atras:
	cp 081h		;91c0
	jp nz,lee_curva_principio		;91c2
	inc hl			;91c5   ; cuantos atras
	ld a,d			;91c6
	sub (hl)			;91c7
	ld d,a			;91c8
	ld l,d			;91c9
	ld h,000h		;91ca
	add hl,bc			;91cc   ; y desde ahi
	ld a,(hl)			;91cd
	ret			;91ce
lee_curva_principio:
	cp 082h		;91cf
	ret nz			;91d1
	ld d,000h		;91d2   ; a cero
	ld a,(bc)			;91d4
	ret			;91d5
vibrato:
	ld a,(ix+004h)		;91d6   ; el vibrato
	ld e,a			;91d9
	and 07fh		;91da
	ret z			;91dc   ; no lleva
	add a,a			;91dd
	ld hl,0951eh		;91de
	ld c,a			;91e1
	ld b,000h		;91e2
	add hl,bc			;91e4
	ld c,(hl)			;91e5
	inc hl			;91e6
	ld b,(hl)			;91e7
	ld d,(ix+013h)		;91e8   ; por donde va el vibrato
	call lee_curva		;91eb
	inc d			;91ee   ; el cuadro siguiente
	ld (ix+013h),d		;91ef   ; por donde va el vibrato
	bit 7,e		;91f2   ; del reves
	jp z,vibrato_signo		;91f4
	cpl			;91f7
	inc a			;91f8
vibrato_signo:
	cp 080h		;91f9   ; a 16 bits
	ld b,000h		;91fb
	ld c,a			;91fd
	jp c,vibrato_pon		;91fe
	dec b			;9201
vibrato_pon:
	ld l,(ix+010h)		;9202   ; el periodo que suena
	ld h,(ix+011h)		;9205   ; el que suena, la parte alta
	ld a,l			;9208
	or h			;9209
	ret z			;920a   ; en silencio no tiembla
	and a			;920b
	sbc hl,bc		;920c
	ld (ix+010h),l		;920e   ; el periodo que suena
	ld (ix+011h),h		;9211   ; el que suena, la parte alta
	ret			;9214
periodo_que_suena:
	ld e,(ix+00eh)		;9215   ; el periodo
	ld d,(ix+00fh)		;9218   ; el periodo, la parte alta
	exx			;921b
	bit 3,e		;921c   ; se desliza?
	exx			;921e
	jr nz,desliza		;921f
	ld (ix+010h),e		;9221   ; el periodo que suena
	ld (ix+011h),d		;9224   ; el que suena, la parte alta
	ret			;9227
desliza:		; Del periodo de una nota al de la otra, repartido en lo que dura
	ld l,(ix+01bh)		;9228   ; la nota a la que va
	ld h,(ix+01ch)		;922b   ; la nota a la que va, la parte alta
	ld b,000h		;922e
	and a			;9230
	sbc hl,de		;9231   ; lo que va de una a otra
	jr nc,desliza_reparte		;9233
	inc b			;9235   ; hacia el agudo
	ld a,l			;9236
	cpl			;9237
	ld l,a			;9238
	ld a,h			;9239
	cpl			;923a
	ld h,a			;923b
	inc hl			;923c
desliza_reparte:
	ld a,(ix+00ah)		;923d   ; los pasos dados
	call multiplica		;9240   ; por los pasos dados
	ld a,(ix+00bh)		;9243   ; lo que dura la nota
	call divide		;9246   ; entre los que dura
	ex de,hl			;9249
	ld l,(ix+00eh)		;924a   ; el periodo
	ld h,(ix+00fh)		;924d   ; el periodo, la parte alta
	rrc b		;9250   ; B impar: habia que restar
	jr nz,desliza_resta		;9252
	add hl,de			;9254
	jp desliza_pon		;9255
desliza_resta:
	and a			;9258
	sbc hl,de		;9259
desliza_pon:
	ld (ix+010h),l		;925b   ; el periodo que suena
	ld (ix+011h),h		;925e   ; el que suena, la parte alta
	ret			;9261
ruido:
	ld a,(ix+01eh)		;9262   ; la curva del ruido
	ld e,a			;9265
	and 07fh		;9266
	jr z,ruido_ya		;9268   ; sin curva
	ld bc,0951eh		;926a
	call palabra_de_tabla		;926d
	ld b,h			;9270
	ld c,l			;9271
	ld d,(ix+020h)		;9272   ; por donde va la curva del ruido
	call lee_curva		;9275
	inc d			;9278   ; el cuadro siguiente de la curva
	ld (ix+020h),d		;9279   ; por donde va la curva del ruido
ruido_ya:
	bit 7,e		;927c   ; mezclado con el periodo del tono
	jr z,ruido_pon		;927e
	ld d,a			;9280
	ld a,(ix+010h)		;9281   ; el periodo que suena
	rrca			;9284
	rrca			;9285
	and 01fh		;9286
	add a,d			;9288
ruido_pon:
	ld (ix+01fh),a		;9289   ; el ruido
	ret			;928c
apunta_voz:		; Lo deja para el chip; las voces van en orden y la ultima gana
	ld a,(ix+000h)		;928d   ; las marcas
	ld b,a			;9290
	bit 5,b		;9291   ; esta voz calla las demas
	jp z,apunta_voz_ya		;9293
	ld a,0b8h		;9296
	ld (0e20ah),a		;9298   ; el mezclador, para el chip
	sub a			;929b
	ld (0e20bh),a		;929c   ; los volumenes, para el chip
	ld (0e20ch),a		;929f   ; el volumen del canal B
	ld (0e20dh),a		;92a2   ; el volumen del canal C
apunta_voz_ya:
	ld a,b			;92a5
	and 003h		;92a6
	ret z			;92a8   ; ni tono ni ruido
	ld e,(ix+010h)		;92a9   ; el periodo que suena
	ld d,(ix+011h)		;92ac   ; el que suena, la parte alta
	ld a,e			;92af   ; sin periodo no suena
	or d			;92b0
	jr nz,apunta_voz_tono		;92b1
	ld (ix+015h),a		;92b3   ; el volumen que suena
apunta_voz_tono:
	bit 0,b		;92b6
	jr nz,apunta_voz_canal		;92b8
	ld de,00000h		;92ba   ; solo ruido: el tono, a cero
apunta_voz_canal:
	ld a,(ix+007h)		;92bd   ; el canal
	ld c,a			;92c0
	bit 1,b		;92c1   ; lleva ruido
	ld b,000h		;92c3
	jr z,apunta_voz_volumen		;92c5
	ld a,(ix+01fh)		;92c7   ; el ruido
	ld (0e209h),a		;92ca   ; el ruido, para el chip
	ld hl,092eah		;92cd   ; abre el ruido en su canal
	add hl,bc			;92d0
	ld a,(0e20ah)		;92d1   ; el mezclador, para el chip
	and (hl)			;92d4
	ld (0e20ah),a		;92d5   ; el mezclador, para el chip
apunta_voz_volumen:
	ld hl,0e20bh		;92d8   ; los tres volumenes
	add hl,bc			;92db
	ld a,(ix+015h)		;92dc   ; el volumen que suena
	ld (hl),a			;92df
	sla c		;92e0
	ld hl,0e203h		;92e2   ; y los tres tonos, de dos bytes
	add hl,bc			;92e5
	ld (hl),e			;92e6   ; el periodo, primero la parte baja
	inc hl			;92e7
	ld (hl),d			;92e8
	ret			;92e9

; ----------------------------------------------------------------------
; DATOS abre_ruido: El bit del mezclador que abre el ruido de cada canal
;   0x92ea..0x92ed  (3 bytes)
DATA_abre_ruido:
	defb 0f7h,0efh,0dfh	; 92ea

; ======================================================================
; CODIGO 0x92ed..0x93dd  (240 bytes)
; ======================================================================


sonido_a_cero:
	sub a			;92ed
	ld (0e202h),a		;92ee   ; los avisos del motor de sonido
calla_todo:		; Las cinco voces libres y el chip sin canales
	ld ix,0e20eh		;92f1   ; la primera voz
	ld de,00023h		;92f5   ; 35 bytes por voz
	ld b,005h		;92f8
	sub a			;92fa
calla_voz:
	ld (ix+000h),a		;92fb   ; las marcas
	add ix,de		;92fe
	djnz calla_voz		;9300
cierra_mezclador:
	ld a,007h		;9302
	ld e,0bfh		;9304   ; ni tono ni ruido en ningun canal
	jp 00093h		;9306   ; BIOS WRTPSG - Writes data to PSG-register
suena:		; A: 1 a 11, un sonido; E0 a E3, ordenes; 0, silencio
	push bc			;9309
	push hl			;930a
	push de			;930b
	push ix		;930c
	and a			;930e   ; 0
	jr z,suena_nada		;930f
	cp 0e0h		;9311   ; una orden
	jr nc,suena_orden		;9313
	di			;9315   ; que no lo pille a medias la interrupcion
	call empieza_sonido		;9316
	ei			;9319
suena_vuelve:
	pop ix		;931a
	pop de			;931c
	pop hl			;931d
	pop bc			;931e
	ret			;931f
suena_nada:
	call sonido_a_cero		;9320
	jr suena_vuelve		;9323   ; y vuelve
suena_orden:
	ld hl,suena_vuelve		;9325   ; la vuelta, a mano
	push hl			;9328
	ld bc,094cdh		;9329
	sub 0e0h		;932c
	call palabra_de_tabla		;932e
	jp (hl)			;9331
empieza_sonido:		; Reparte las voces del sonido A
	ld d,a			;9332
	and a			;9333
	ret z			;9334
	ld bc,094dch		;9335   ; la tabla de sonidos
	call palabra_de_tabla		;9338
	ld c,d			;933b
	ld b,(hl)			;933c   ; cuantas voces lleva
	inc hl			;933d
empieza_voz:
	ld a,(hl)			;933e   ; que voz
	inc hl			;933f
	push hl			;9340
	ld d,a			;9341   ; por 35
	add a,a			;9342
	add a,a			;9343
	add a,a			;9344
	add a,a			;9345
	add a,d			;9346
	add a,a			;9347
	add a,d			;9348
	ld e,a			;9349
	ld d,000h		;934a
	ld hl,0e20eh		;934c   ; la primera voz
	add hl,de			;934f
	push hl			;9350
	pop ix		;9351
	ex de,hl			;9353
	pop hl			;9354
	ld a,(hl)			;9355   ; su primer byte
	and a			;9356   ; empieza por cero: solo la calla
	jr z,empieza_voz_calla		;9357
	ld a,(de)			;9359
	bit 6,a		;935a   ; el que suena no se deja cortar: y deja sin empezar tambien las voces que faltan
	ret nz			;935c
	ld (ix+01dh),c		;935d   ; para saber que esta sonando
	ld c,00ah		;9360   ; diez bytes de golpe
empieza_voz_byte:
	ld a,(hl)			;9362
	inc hl			;9363
	ld (de),a			;9364
	inc de			;9365
	dec c			;9366
	jp nz,empieza_voz_byte		;9367
	sub a			;936a
	ld (ix+00ah),a		;936b   ; los pasos dados
	inc a			;936e
	ld (ix+00dh),a		;936f   ; que lea la partitura ya
	ld (ix+00bh),a		;9372   ; lo que dura la nota
	ld (ix+014h),006h		;9375   ; seis pasos si la primera nota no dice cuanto dura
	jp empieza_voz_otra		;9379
empieza_voz_calla:
	ld (de),a			;937c
	inc hl			;937d
empieza_voz_otra:
	djnz empieza_voz		;937e
	ret			;9380
palabra_de_tabla:		; HL = la palabra A de la tabla BC
	add a,a			;9381
palabra_en:		; Lo mismo, con A ya en bytes
	ld h,000h		;9382   ; A, a 16 bits
	ld l,a			;9384
	add hl,bc			;9385
	ld a,(hl)			;9386   ; la parte baja
	inc hl			;9387
	ld h,(hl)			;9388   ; la alta
	ld l,a			;9389
	ret			;938a
divide:		; HL = HL entre A
	push bc			;938b
	push de			;938c
	ex de,hl			;938d
	ld c,a			;938e
	sub a			;938f
	ld h,a			;9390
	ld l,a			;9391
	ld b,010h		;9392   ; dieciseis bits
divide_bit:
	sla e		;9394   ; un bit mas del numero
	rl d		;9396
	rla			;9398   ; al resto
	cp c			;9399   ; no cabe
	jp c,divide_no		;939a
	sub c			;939d   ; se le quita
	set 0,l		;939e   ; y un 1 en el resultado
divide_no:
	dec b			;93a0
	jp z,divide_acaba		;93a1
	sla l		;93a4   ; hueco para el bit siguiente
	rl h		;93a6
	jp divide_bit		;93a8
divide_acaba:
	pop de			;93ab
	pop bc			;93ac
	ret			;93ad
multiplica:		; HL = HL por A, bit a bit
	push de			;93ae
	ex de,hl			;93af
	ld hl,00000h		;93b0
	add hl,hl			;93b3   ; lo que se lleva, el doble
	rlca			;93b4   ; sale el bit de mas arriba
	jr nc,multiplica_6		;93b5
	add hl,de			;93b7   ; si el bit era 1, se suma
multiplica_6:
	add hl,hl			;93b8
	rlca			;93b9
	jr nc,multiplica_5		;93ba
	add hl,de			;93bc
multiplica_5:
	add hl,hl			;93bd
	rlca			;93be
	jr nc,multiplica_4		;93bf
	add hl,de			;93c1
multiplica_4:
	add hl,hl			;93c2
	rlca			;93c3
	jr nc,multiplica_3		;93c4
	add hl,de			;93c6
multiplica_3:
	add hl,hl			;93c7
	rlca			;93c8
	jr nc,multiplica_2		;93c9
	add hl,de			;93cb
multiplica_2:
	add hl,hl			;93cc
	rlca			;93cd
	jr nc,multiplica_1		;93ce
	add hl,de			;93d0
multiplica_1:
	add hl,hl			;93d1
	rlca			;93d2
	jr nc,multiplica_0		;93d3
	add hl,de			;93d5
multiplica_0:
	add hl,hl			;93d6
	rlca			;93d7
	jr nc,multiplica_acaba		;93d8
	add hl,de			;93da
multiplica_acaba:
	pop de			;93db
	ret			;93dc

; ----------------------------------------------------------------------
; DATOS periodos: 120 notas: diez octavas de doce semitonos
;   0x93dd..0x94cd  (240 bytes)
DATA_periodos:
	defw 00ffch,00f1ch,00e40h,00d74h,00cb4h,00bfch,00b50h,00aach,00a14h,00984h,008fch,00878h	; 93dd
	defw 007feh,0078eh,00720h,006bah,0065ah,005feh,005a8h,00556h,0050ah,004c2h,0047eh,0043ch	; 93f5
	defw 003ffh,003c7h,00390h,0035dh,0032dh,002ffh,002d4h,002abh,00285h,00261h,0023fh,0021eh	; 940d
	defw 001ffh,001e3h,001c8h,001aeh,00196h,0017fh,0016ah,00155h,00142h,00130h,0011fh,0010fh	; 9425
	defw 000ffh,000f1h,000e4h,000d7h,000cbh,000bfh,000b5h,000aah,000a1h,00098h,0008fh,00087h	; 943d
	defw 0007fh,00078h,00072h,0006bh,00065h,0005fh,0005ah,00055h,00050h,0004ch,00047h,00043h	; 9455
	defw 0003fh,0003ch,00039h,00035h,00032h,0002fh,0002dh,0002ah,00028h,00026h,00023h,00021h	; 946d
	defw 0001fh,0001eh,0001ch,0001ah,00019h,00017h,00016h,00015h,00014h,00013h,00011h,00010h	; 9485
	defw 0000fh,0000fh,0000eh,0000dh,0000ch,0000bh,0000bh,0000ah,0000ah,00009h,00008h,00008h	; 949d
	defw 00007h,00007h,00007h,00006h,00006h,00005h,00005h,00005h,00005h,00004h,00004h,00004h	; 94b5

; ----------------------------------------------------------------------
; DATOS tabla_ordenes_motor: E0 calla, E1 para, E2 sigue y E3 cierra el
;   mezclador
;   0x94cd..0x94d5  (8 bytes)
DATA_tabla_ordenes_motor:
	defw 092f1h,094d5h,094dbh,09302h	; 94cd  -> calla_todo motor_para motor_sigue cierra_mezclador

; ======================================================================
; CODIGO 0x94d5..0x94de  (9 bytes)
; ======================================================================


motor_para:
	ld a,003h		;94d5   ; callar y quedarse en pausa
motor_avisa:
	ld (0e202h),a		;94d7   ; los avisos del motor de sonido
	ret			;94da
motor_sigue:
	sub a			;94db
	jr motor_avisa		;94dc

; ----------------------------------------------------------------------
; DATOS tabla_sonidos: Los diecisiete sonidos, del 1 al 11. El 7 y el 10 no
;   los pide nadie
;   0x94de..0x9500  (34 bytes)
DATA_tabla_sonidos:
	defw 095e0h,096b4h,096f0h,097c1h	; 94de  -> DATA_sonido_01 DATA_sonido_02 DATA_sonido_03 DATA_sonido_04
	defw 0983bh,09897h,098dbh,098f2h	; 94e6  -> DATA_sonido_05 DATA_sonido_06 DATA_sonido_07 DATA_sonido_08
	defw 09906h,09915h,09926h,09937h	; 94ee  -> DATA_sonido_09 DATA_sonido_0a DATA_sonido_0b DATA_sonido_0c
	defw 09955h,0996bh,0997ch,0998dh	; 94f6  -> DATA_sonido_0d DATA_sonido_0e DATA_sonido_0f DATA_sonido_10
	defw 099a3h	; 94fe  -> DATA_sonido_11

; ----------------------------------------------------------------------
; DATOS duraciones: En pasos: 1, 2, 3, 4, 6, 8, 12, 16, 24, 32, 48, 64, 96,
;   128, 192, 0, 18, 36 y ceros
;   0x9500..0x9520  (32 bytes)
DATA_duraciones:
	defb 001h,002h,003h,004h,006h,008h,00ch,010h,018h,020h,030h,040h,060h,080h,0c0h,000h	; 9500  ......... 0@`...
	defb 012h,024h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9510  .$..............

; ----------------------------------------------------------------------
; DATOS tabla_vibratos: Siete ondas, para el vibrato y para el ruido
;   0x9520..0x952e  (14 bytes)
DATA_tabla_vibratos:
	defw 0952eh,09533h,09538h,0953dh,09542h,09547h,0954ch	; 9520

; ----------------------------------------------------------------------
; DATOS vibratos: Cinco bytes cada una: 0, sube, 0, baja y 82, vuelta a
;   empezar
;   0x952e..0x9551  (35 bytes)
DATA_vibratos:
	defb 0ffh,000h,001h,000h,082h	; 952e
	defb 0feh,000h,002h,000h,082h	; 9533
	defb 0fdh,000h,003h,000h,082h	; 9538
	defb 0fch,000h,004h,000h,082h	; 953d
	defb 0fah,000h,006h,000h,082h	; 9542
	defb 0f6h,000h,00ah,000h,082h	; 9547
	defb 0f0h,000h,010h,000h,082h	; 954c

; ----------------------------------------------------------------------
; DATOS tabla_curvas: Diez curvas de volumen
;   0x9551..0x9565  (20 bytes)
DATA_tabla_curvas:
	defw 09565h,0956dh,09575h,0957dh,09585h	; 9551
	defw 09597h,095a5h,095a8h,095b5h,095cfh	; 955b

; ----------------------------------------------------------------------
; DATOS curvas: Un volumen por cuadro; 80, quedarse en el ultimo
;   0x9565..0x95e0  (123 bytes)
DATA_curvas:
	defb 00fh,00eh,00dh,00ch,00bh,00ah,009h,080h	; 9565  ........
	defb 00fh,00dh,00ah,007h,004h,002h,000h,080h	; 956d  ........
	defb 00dh,00eh,00fh,00eh,00ch,00ah,008h,080h	; 9575  ........
	defb 00fh,00dh,00bh,00ah,00ah,00ah,008h,080h	; 957d  ........
	defb 00fh,00ch,008h,00eh,00bh,007h,00dh,00ah,006h,00bh,007h,002h,009h,006h,000h,006h,000h,080h	; 9585  ..................
	defb 006h,00ch,00eh,00fh,00fh,00fh,00fh,00fh,00dh,00bh,008h,004h,000h,080h	; 9597  ..............
	defb 00fh,000h,080h	; 95a5
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00eh,00ch,00ah,008h,000h,080h	; 95a8  .............
	defb 007h,009h,00ch,00fh,00fh,00fh,00fh,00fh,00eh,00eh,00eh,00eh,00dh,00dh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh,00ah,00ah,009h,080h	; 95b5  ..........................
	defb 008h,00ch,00fh,00dh,00fh,00bh,00dh,009h,00bh,007h,009h,005h,007h,003h,005h,000h,080h	; 95cf  .................

; ----------------------------------------------------------------------
; DATOS sonido_01: La musica del final
;   0x95e0..0x96b4  (212 bytes)
DATA_sonido_01:
	defb 003h,002h,021h,000h,00fh,001h,000h,0f4h,002h,000h,002h,096h,003h,001h,000h,00fh	; 95e0  ..!.............
	defb 009h,000h,000h,002h,001h,061h,096h,004h,001h,000h,00fh,009h,000h,000h,002h,002h	; 95f0  .....a..........
	defb 08fh,096h,02ch,0e4h,029h,0e2h,02ah,02ch,0e4h,02eh,02ch,02ah,029h,025h,02ah,027h	; 9600  ..,.).*,..,*)%*'
	defb 0e2h,029h,02ah,0e4h,02ch,02ah,029h,027h,0e6h,02eh,0e4h,02ah,0e2h,02ch,02eh,0e4h	; 9610  .)*.,*)'...*.,..
	defb 030h,02eh,02ch,02ah,0e6h,02ch,0e4h,02eh,02ch,02eh,02ch,02eh,030h,02ch,031h,02eh	; 9620  0.,*.,..,.,.0,1.
	defb 0e2h,030h,031h,0e4h,033h,031h,030h,02eh,0e6h,030h,0e4h,02ch,0e2h,02eh,030h,0e4h	; 9630  .01.310..0.,..0.
	defb 031h,030h,02eh,02ch,0e6h,033h,0e4h,02fh,0e2h,031h,033h,0e4h,035h,033h,031h,02eh	; 9640  10.,.3./.13.531.
	defb 0e6h,031h,0e4h,033h,031h,033h,031h,02fh,02eh,02ah,092h,001h,0beh,0e2h,080h,002h	; 9650  .1.3131/.*......
	defb 096h,019h,0e4h,0f1h,000h,0e4h,017h,0e4h,0f1h,000h,0e4h,01eh,0e4h,0e8h,000h,0e4h	; 9660  ................
	defb 01eh,01eh,01dh,0eah,022h,0e4h,0e8h,000h,0e4h,022h,022h,020h,0e4h,0f1h,000h,0e4h	; 9670  ...."...."" ....
	defb 023h,0e4h,0e8h,000h,0e4h,023h,023h,025h,0e4h,0f1h,000h,0e4h,080h,061h,096h,02ch	; 9680  #....##%.....a.,
	defb 0e8h,0e4h,02ah,029h,0e6h,02ah,0eah,02eh,0e8h,0e4h,030h,031h,0e6h,030h,0eah,031h	; 9690  ..*).*....01.0.1
	defb 0e8h,0e4h,033h,035h,0e6h,033h,0e8h,030h,033h,0e8h,0e4h,035h,036h,0e6h,035h,0e8h	; 96a0  ..35.3.03..56.5.
	defb 031h,080h,08fh,096h	; 96b0

; ----------------------------------------------------------------------
; DATOS sonido_02: El principio de cada vida; al acabar pide el 3
;   0x96b4..0x96f0  (60 bytes)
DATA_sonido_02:
	defb 002h,003h,061h,000h,00fh,001h,000h,0f4h,002h,000h,0cbh,096h,004h,041h,000h,00fh	; 96b4  ..a..........A..
	defb 001h,000h,00ch,002h,001h,0e1h,096h,025h,0e4h,0e2h,02ah,02ch,0e4h,02eh,02fh,02eh	; 96c4  .......%..*,../.
	defb 02ch,02ah,02ch,031h,02fh,029h,02ah,0e8h,000h,0e8h,08bh,003h,082h,02ah,0e4h,0e2h	; 96d4  ,*,1/)*......*..
	defb 0e2h,0f1h,000h,0e4h,02ah,02eh,031h,036h,0e8h,000h,0e8h,082h	; 96e4  ....*.16....

; ----------------------------------------------------------------------
; DATOS sonido_03: La musica de la partida, sin fin
;   0x96f0..0x97c1  (209 bytes)
DATA_sonido_03:
	defb 002h,000h,001h,000h,00ch,003h,000h,018h,002h,000h,007h,097h,001h,001h,000h,00ch	; 96f0  ................
	defb 006h,000h,000h,002h,001h,052h,097h,025h,0e4h,0e2h,027h,029h,0e4h,025h,020h,0e4h	; 9700  .....R.%..').% .
	defb 0e2h,022h,024h,0e4h,020h,025h,0e4h,0e2h,027h,029h,0e4h,025h,02eh,02ch,02ah,029h	; 9710  ."$. %..').%.,*)
	defb 025h,0e4h,0e2h,027h,029h,0e4h,025h,020h,0e4h,0e2h,022h,024h,0e4h,020h,025h,024h	; 9720  %..').% .."$. %$
	defb 025h,027h,025h,0e8h,031h,0e4h,030h,02eh,030h,031h,0e6h,02ch,0e4h,02ch,030h,02eh	; 9730  %'%.1.0.01.,.,0.
	defb 02ch,02eh,030h,0e8h,033h,0e4h,031h,030h,031h,033h,0e6h,02eh,02ch,0e8h,000h,080h	; 9740  ,.0.3.1013..,...
	defb 007h,097h,019h,0e4h,025h,0e2h,0e2h,019h,0e4h,025h,0e2h,0e2h,014h,0e4h,020h,0e2h	; 9750  ....%....%.... .
	defb 0e2h,014h,0e4h,020h,0e2h,0e2h,019h,0e4h,025h,0e2h,0e2h,019h,0e4h,025h,0e2h,0e2h	; 9760  ... ....%....%..
	defb 01eh,0e4h,02ah,0e2h,0e2h,01eh,0e4h,02ah,0e2h,0e2h,019h,0e4h,025h,0e2h,0e2h,019h	; 9770  ..*....*....%...
	defb 0e4h,025h,0e2h,0e2h,014h,0e4h,020h,0e2h,0e2h,014h,0e4h,020h,0e2h,0e2h,08dh,021h	; 9780  .%.... .... ...!
	defb 008h,019h,0e4h,025h,0e2h,0e2h,081h,021h,091h,097h,08dh,021h,004h,018h,0e4h,024h	; 9790  ...%...!...!...$
	defb 0e2h,0e2h,081h,021h,09dh,097h,08dh,021h,004h,01bh,0e4h,027h,0e2h,0e2h,081h,021h	; 97a0  ...!...!...'...!
	defb 0a9h,097h,08dh,021h,004h,014h,0e4h,020h,0e2h,0e2h,081h,021h,0b5h,097h,080h,052h	; 97b0  ...!... ...!...R
	defb 097h	; 97c0

; ----------------------------------------------------------------------
; DATOS sonido_04: Al salir por una puerta
;   0x97c1..0x983b  (122 bytes)
DATA_sonido_04:
	defb 002h,003h,001h,000h,00fh,003h,000h,00ch,002h,000h,0d8h,097h,004h,001h,000h,00dh	; 97c1  ................
	defb 009h,000h,000h,002h,001h,000h,098h,02eh,0e4h,032h,035h,02eh,032h,035h,02eh,032h	; 97d1  .........25.25.2
	defb 02ch,030h,033h,02ch,030h,033h,02ch,030h,02ah,02eh,031h,02ah,02eh,031h,02ah,02eh	; 97e1  ,03,03,0*.1*.1*.
	defb 02ch,030h,033h,02ch,030h,033h,02ch,030h,035h,032h,035h,039h,03ah,0e8h,082h,016h	; 97f1  ,03,03,05259:...
	defb 0e2h,022h,022h,016h,01dh,0e4h,016h,022h,016h,01dh,016h,014h,0e2h,020h,020h,014h	; 9801  .""....".....  .
	defb 01bh,0e4h,014h,020h,014h,01bh,014h,012h,0e2h,01eh,01eh,012h,019h,0e4h,012h,01eh	; 9811  ... ............
	defb 012h,019h,012h,014h,0e2h,020h,020h,014h,01bh,0e4h,014h,020h,014h,01bh,014h,016h	; 9821  .....  .... ....
	defb 0e2h,022h,022h,016h,01dh,0e4h,016h,022h,0e8h,082h	; 9831  .""...."..

; ----------------------------------------------------------------------
; DATOS sonido_05: La del grande, sin fin
;   0x983b..0x9897  (92 bytes)
DATA_sonido_05:
	defb 002h,000h,001h,000h,00ch,003h,000h,0fch,002h,000h,052h,098h,001h,001h,000h,00ch	; 983b  ..........R.....
	defb 00ah,000h,0fch,002h,001h,074h,098h,094h,086h,010h,02ah,02bh,02ah,02bh,02eh,02ah	; 984b  .....t....*+*+.*
	defb 02dh,02bh,096h,063h,098h,080h,055h,098h,094h,00ch,008h,02ah,02bh,02ah,02bh,02eh	; 985b  -+.c..U....*+*+.
	defb 02ah,02dh,02bh,096h,052h,098h,080h,066h,098h,094h,086h,010h,025h,0e4h,028h,025h	; 986b  *-+.R..f....%.(%
	defb 028h,025h,028h,025h,028h,096h,086h,098h,080h,077h,098h,094h,00ch,008h,025h,028h	; 987b  (%(%(....w....%(
	defb 025h,028h,025h,028h,025h,028h,096h,074h,098h,080h,089h,098h	; 988b  %(%(%(.t....

; ----------------------------------------------------------------------
; DATOS sonido_06: GAME OVER
;   0x9897..0x98db  (68 bytes)
DATA_sonido_06:
	defb 002h,003h,001h,000h,00fh,009h,000h,00ch,002h,000h,0aeh,098h,004h,001h,000h,00fh	; 9897  ................
	defb 009h,000h,00ch,002h,001h,0c5h,098h,025h,0e6h,020h,0e4h,022h,023h,0f0h,000h,0e4h	; 98a7  .......%. ."#...
	defb 025h,025h,020h,022h,023h,0f0h,000h,0e4h,027h,0e6h,029h,02ah,0e8h,082h,019h,0e4h	; 98b7  %% "#...'.)*....
	defb 0e4h,0e4h,0e4h,0f0h,000h,0e4h,017h,0e4h,0e4h,0e4h,0e4h,0f0h,000h,0e4h,017h,0e6h	; 98c7  ................
	defb 019h,01eh,0e8h,082h	; 98d7

; ----------------------------------------------------------------------
; DATOS sonido_07: Un golpe de ruido. No lo pide nadie
;   0x98db..0x98f2  (23 bytes)
DATA_sonido_07:
	defb 001h,004h,002h,000h,00fh,006h,000h,000h,002h,002h,0e7h,098h,08eh,080h,095h,005h	; 98db  ................
	defb 020h,0e2h,095h,054h,025h,0e3h,082h	; 98eb

; ----------------------------------------------------------------------
; DATOS sonido_08: Tocado, o un enemigo lanzado
;   0x98f2..0x9906  (20 bytes)
DATA_sonido_08:
	defb 001h,003h,001h,000h,00fh,000h,005h,000h,002h,002h,0feh,098h,094h,080h,040h,095h	; 98f2  ..............@.
	defb 007h,03ah,0eah,082h	; 9902

; ----------------------------------------------------------------------
; DATOS sonido_09: Una roca que se mueve
;   0x9906..0x9915  (15 bytes)
DATA_sonido_09:
	defb 001h,002h,001h,000h,00fh,005h,000h,000h,002h,000h,012h,099h,00ah,0e6h,082h	; 9906  ...............

; ----------------------------------------------------------------------
; DATOS sonido_0a: El golpe
;   0x9915..0x9926  (17 bytes)
DATA_sonido_0a:
	defb 001h,004h,003h,000h,00fh,001h,000h,000h,002h,002h,021h,099h,08eh,080h,048h,0e3h	; 9915  ..........!...H.
	defb 082h	; 9925

; ----------------------------------------------------------------------
; DATOS sonido_0b: Los pasos
;   0x9926..0x9937  (17 bytes)
DATA_sonido_0b:
	defb 001h,002h,041h,000h,00bh,002h,007h,000h,001h,002h,032h,099h,031h,0e3h,036h,0e2h	; 9926  ..A.......2.1.6.
	defb 082h	; 9936

; ----------------------------------------------------------------------
; DATOS sonido_0c: Aparecen las puertas
;   0x9937..0x9955  (30 bytes)
DATA_sonido_0c:
	defb 001h,002h,041h,000h,00fh,006h,004h,000h,001h,002h,043h,099h,08dh,021h,00ah,022h	; 9937  ..A.......C..!."
	defb 0e2h,089h,001h,022h,0e2h,089h,001h,08ah,0ffh,081h,021h,046h,099h,082h	; 9947  ..."......!F..

; ----------------------------------------------------------------------
; DATOS sonido_0d: Un estallido
;   0x9955..0x996b  (22 bytes)
DATA_sonido_0d:
	defb 001h,003h,002h,000h,00fh,000h,000h,000h,001h,000h,061h,099h,08eh,080h,094h,080h	; 9955  ..........a.....
	defb 028h,019h,0e2h,01bh,0ebh,082h	; 9965

; ----------------------------------------------------------------------
; DATOS sonido_0e: Una roca que se rompe
;   0x996b..0x997c  (17 bytes)
DATA_sonido_0e:
	defb 001h,002h,003h,000h,00fh,005h,000h,000h,002h,002h,077h,099h,08eh,080h,011h,0e6h	; 996b  ..........w.....
	defb 082h	; 997b

; ----------------------------------------------------------------------
; DATOS sonido_0f: Sale un objeto
;   0x997c..0x998d  (17 bytes)
DATA_sonido_0f:
	defb 001h,003h,001h,000h,00fh,001h,000h,000h,002h,002h,088h,099h,025h,0e2h,02ch,035h	; 997c  ............%.,5
	defb 082h	; 998c

; ----------------------------------------------------------------------
; DATOS sonido_10: Ruido largo que se apaga. No lo pide nadie
;   0x998d..0x99a3  (22 bytes)
DATA_sonido_10:
	defb 001h,004h,002h,000h,00fh,001h,006h,000h,002h,002h,099h,099h,08eh,080h,095h,084h	; 998d  ................
	defb 094h,080h,010h,03ch,0e8h,082h	; 999d

; ----------------------------------------------------------------------
; DATOS sonido_11: El tictac del reloj; al acabar pide el 3. Lleva un segundo
;   tictac mas rapido que no llega a durar, porque el juego apaga las dos
;   marcas a la vez
;   0x99a3..0x99c9  (38 bytes)
DATA_sonido_11:
	defb 002h,000h,000h,001h,063h,000h,00fh,007h,000h,000h,001h,000h,0b1h,099h,08eh,080h	; 99a3  ....c...........
	defb 061h,0e8h,097h,002h,0bfh,0e2h,0b3h,099h,061h,0e6h,097h,004h,0bfh,0e2h,0bbh,099h	; 99b3  a.......a.......
	defb 090h,003h,000h,08bh,003h,099h	; 99c3

; ----------------------------------------------------------------------
; DATOS relleno: Bytes FF y 00 en grupos de 25, con uno suelto entre medias.
;   No los lee nadie
;   0x99c9..0xb000  (5687 bytes)
DATA_relleno:
	defb 0ffh,0ffh,024h,0ffh,0ffh,0ffh,075h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99c9  ..$...u..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,078h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99e2  ......x..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,07bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h	; 99fb  ......{..................
	defb 000h,000h,000h,000h,000h,000h,07eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a14  ......~..................
	defb 000h,000h,000h,000h,000h,000h,081h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a2d  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,084h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a46  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,087h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a5f  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,08ah,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a78  .........................
	defb 000h,000h,000h,000h,000h,000h,08dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a91  .........................
	defb 000h,000h,000h,000h,000h,000h,090h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh	; 9aaa  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,093h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ac3  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,096h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9adc  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,099h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9af5  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f6h,09ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b0e  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,09fh,0ffh,0ffh,0ffh,0ffh,0ffh,0deh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b27  .........................
	defb 000h,000h,000h,000h,000h,000h,0a2h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b40  .........................
	defb 000h,000h,000h,000h,000h,000h,0a5h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b59  .........................
	defb 000h,000h,000h,000h,000h,000h,0a8h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b72  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0abh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b8b  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0aeh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ba4  .........................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0b1h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9bbd  .........................
	defb 000h,000h,000h,000h,000h,000h,0b4h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9bd6  .........................
	defb 000h,000h,000h,000h,000h,000h,0b7h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bef  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bah,0ffh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c08  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f6h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c21  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c3a  .........................
	defb 000h,000h,000h,000h,000h,000h,0c3h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c53  .........................
	defb 000h,000h,000h,000h,000h,000h,0c6h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c6c  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c85  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh	; 9c9e  .....................?...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cfh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9cb7  .........................
	defb 000h,000h,000h,000h,000h,000h,0d2h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9cd0  .........................
	defb 000h,000h,000h,000h,000h,000h,0d5h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ce9  .........................
	defb 000h,000h,000h,000h,000h,000h,0d8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h	; 9d02  .........................
	defb 000h,000h,000h,000h,000h,000h,0dbh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,049h	; 9d1b  ........................I
	defb 000h,000h,000h,000h,000h,000h,0deh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d34  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e1h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d4d  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e4h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d66  .........................
	defb 0ffh,000h,000h,000h,000h,000h,0e7h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,096h,000h,000h,000h,000h	; 9d7f  .........................
	defb 000h,000h,000h,000h,000h,000h,0eah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d98  .........................
	defb 000h,000h,0c4h,000h,000h,000h,0edh,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9db1  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9dca  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9de3  .........................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0f6h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,000h	; 9dfc  .........................
	defb 000h,000h,000h,000h,000h,000h,0f9h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e15  .........................
	defb 000h,000h,000h,000h,000h,049h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e2e  .....I...................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e47  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,002h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e60  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,005h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e79  .........................
	defb 000h,084h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e92  .........................
	defb 000h,000h,000h,000h,000h,000h,00bh,000h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 9eab  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,00eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ec4  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,011h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9edd  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,014h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ef6  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0b7h,0ffh,017h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f0f  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,01ah,0ffh,0ffh,0ffh,0ffh,0b6h,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; 9f28  .........................
	defb 000h,000h,000h,000h,000h,000h,01dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f41  .........................
	defb 000h,000h,000h,000h,000h,000h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f5a  ...... ..................
	defb 000h,000h,000h,000h,000h,000h,023h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f73  ......#..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,026h,0bdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f8c  ......&..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,029h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fa5  ......)..................
	defb 0ffh,0ffh,000h,000h,000h,000h,02ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9fbe  ......,..................
	defb 000h,000h,000h,000h,000h,000h,02fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9fd7  ....../..................
	defb 000h,000h,000h,000h,000h,000h,032h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ff0  ......2..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,035h,0ffh,0ffh,0ffh,0b7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a009  ......5..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,038h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0beh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a022  ......8..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,03bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a03b  ......;..................
	defb 000h,000h,000h,000h,000h,000h,03eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a054  ......>..................
	defb 000h,000h,000h,000h,000h,000h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a06d  ......A..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,044h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a086  ......D..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,047h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a09f  ......G..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,04ah,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a0b8  ......J..................
	defb 000h,000h,000h,000h,000h,000h,04dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a0d1  ......M..................
	defb 000h,000h,000h,000h,000h,000h,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a0ea  ......P..................
	defb 000h,000h,000h,000h,000h,000h,053h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h	; a103  ......S..................
	defb 000h,000h,000h,000h,000h,000h,056h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,061h,000h	; a11c  ......V................a.
	defb 000h,000h,000h,000h,000h,000h,059h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a135  ......Y..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,05ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a14e  ......\..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a167  ......_..................
	defb 000h,000h,000h,000h,000h,000h,062h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0d6h,000h,000h,000h,000h,000h	; a180  ......b..................
	defb 000h,000h,000h,000h,000h,000h,065h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a199  ......e..................
	defb 000h,0c6h,000h,000h,000h,000h,068h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1b2  ......h..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,06bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1cb  ......k..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,06eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1e4  ......n..................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,071h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,000h,000h	; a1fd  ......q..................
	defb 000h,000h,000h,000h,000h,000h,074h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a216  ......t..................
	defb 000h,000h,000h,000h,009h,000h,077h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a22f  ......w..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07ah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a248  ......z..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a261  ......}..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a27a  .........................
	defb 080h,000h,000h,000h,000h,000h,083h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a293  .........................
	defb 000h,000h,000h,000h,000h,000h,086h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh	; a2ac  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,089h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2c5  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,08ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2de  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,08fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2f7  .........................
	defb 0ffh,0ffh,0ffh,0b7h,0ffh,0ffh,092h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a310  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,095h,0ffh,0ffh,0ffh,0b6h,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; a329  .........................
	defb 000h,000h,000h,000h,000h,000h,098h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a342  .........................
	defb 000h,000h,000h,000h,000h,000h,09bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a35b  .........................
	defb 000h,000h,000h,000h,000h,000h,09eh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a374  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a1h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a38d  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a4h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3a6  .........................
	defb 0ffh,000h,000h,000h,000h,000h,0a7h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3bf  .........................
	defb 000h,000h,000h,000h,000h,000h,0aah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3d8  .........................
	defb 000h,000h,000h,000h,000h,000h,0adh,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3f1  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0b0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a40a  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0b3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0beh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a423  .........................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0b6h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a43c  .........................
	defb 000h,000h,000h,000h,000h,000h,0b9h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a455  .........................
	defb 000h,000h,000h,000h,000h,000h,0bch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a46e  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a487  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c2h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4a0  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c5h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a4b9  .........................
	defb 000h,000h,000h,000h,000h,000h,0c8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a4d2  .........................
	defb 000h,000h,000h,000h,000h,000h,0cbh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a4eb  .........................
	defb 000h,000h,000h,000h,000h,000h,0ceh,000h,000h,000h,000h,000h,000h,000h,000h,048h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a504  ...............H.........
	defb 000h,000h,000h,000h,000h,000h,0d1h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,061h,000h,000h	; a51d  ......................a..
	defb 000h,000h,000h,000h,000h,000h,0d4h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a536  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a54f  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0dah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; a568  .........................
	defb 000h,000h,000h,000h,000h,000h,0ddh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,096h,000h,000h,000h,000h,000h,000h	; a581  .........................
	defb 000h,000h,000h,000h,000h,000h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a59a  .........................
	defb 0c6h,000h,000h,000h,002h,000h,0e3h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5b3  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e6h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5cc  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5e5  .........................
	defb 0ffh,0ffh,000h,000h,000h,000h,0ech,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h	; a5fe  .........................
	defb 000h,000h,000h,000h,000h,000h,0efh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a617  .........................
	defb 000h,000h,000h,009h,000h,000h,0f2h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a630  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a649  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a662  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,0fbh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h	; a67b  .........................
	defb 000h,000h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a694  .........................
	defb 000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6ad  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,004h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6c6  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6df  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,00ah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6f8  .........................
	defb 0ffh,0ffh,0b7h,0ffh,0ffh,0ffh,00dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a711  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,010h,0ffh,0ffh,0b7h,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; a72a  .........................
	defb 000h,000h,000h,000h,000h,000h,013h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a743  .........................
	defb 000h,000h,000h,000h,000h,000h,016h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a75c  .........................
	defb 000h,000h,000h,000h,000h,000h,019h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a775  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0edh,01ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a78e  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7a7  .........................
	defb 000h,000h,000h,000h,000h,000h,022h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a7c0  ......"..................
	defb 000h,000h,000h,000h,000h,000h,025h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a7d9  ......%..................
	defb 000h,000h,000h,000h,000h,000h,028h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7f2  ......(..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,02bh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a80b  ......+..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,02eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0deh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a824  .........................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,031h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a83d  ......1..................
	defb 000h,000h,000h,000h,000h,000h,034h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a856  ......4..................
	defb 000h,000h,000h,000h,000h,000h,037h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a86f  ......7..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03ah,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a888  ......:..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8a1  ......=..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8ba  ......@..................
	defb 000h,000h,000h,000h,000h,000h,043h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8d3  ......C..................
	defb 000h,000h,000h,000h,000h,000h,046h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8ec  ......F..................
	defb 000h,000h,000h,000h,000h,000h,049h,000h,000h,000h,000h,000h,000h,000h,048h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a905  ......I.......H..........
	defb 000h,000h,000h,000h,000h,000h,04ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,069h,000h,000h,000h	; a91e  ......L..............i...
	defb 008h,000h,000h,000h,000h,000h,04fh,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a937  ......O..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,052h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a950  ......R..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,055h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; a969  ......U..................
	defb 000h,000h,000h,000h,000h,000h,058h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,096h,000h,000h,000h,000h,000h,000h,000h	; a982  ......X..................
	defb 000h,000h,000h,000h,000h,000h,05bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,094h	; a99b  ......[..................
	defb 000h,000h,000h,000h,000h,000h,05eh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9b4  ......^..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,061h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9cd  ......a..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,064h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9e6  ......d..................
	defb 0ffh,000h,000h,000h,000h,000h,067h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h	; a9ff  ......g..................
	defb 000h,000h,000h,000h,000h,000h,06ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa18  ......j..................
	defb 000h,000h,008h,000h,000h,000h,06dh,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa31  ......m..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,070h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa4a  ......p..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,073h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa63  ......s..................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,076h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa7c  ......v..................
	defb 000h,000h,000h,000h,000h,000h,079h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa95  ......y..................
	defb 000h,000h,000h,000h,000h,040h,07ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaae  .....@|..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aac7  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,082h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aae0  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,085h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaf9  .........................
	defb 0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,088h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab12  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,08bh,0ffh,09eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; ab2b  .........................
	defb 000h,000h,000h,000h,000h,000h,08eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab44  .........................
	defb 000h,000h,000h,000h,000h,000h,091h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab5d  .........................
	defb 000h,000h,000h,000h,000h,000h,094h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab76  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0e9h,0ffh,097h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab8f  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,09ah,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; aba8  .........................
	defb 000h,000h,000h,000h,000h,000h,09dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abc1  .........................
	defb 000h,000h,000h,000h,000h,000h,0a0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abda  .........................
	defb 000h,000h,000h,000h,000h,000h,0a3h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abf3  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a6h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac0c  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac25  .........................
	defb 0ffh,0ffh,000h,000h,000h,000h,0ach,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac3e  .........................
	defb 000h,000h,000h,000h,000h,000h,0afh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac57  .........................
	defb 000h,000h,000h,000h,000h,000h,0b2h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac70  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0b5h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac89  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0b8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aca2  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,0bbh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acbb  .........................
	defb 000h,000h,000h,000h,000h,000h,0beh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acd4  .........................
	defb 000h,000h,000h,000h,000h,000h,0c1h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aced  .........................
	defb 000h,000h,000h,000h,000h,000h,0c4h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad06  .........................
	defb 000h,000h,000h,000h,000h,000h,0c7h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,049h,000h,000h,000h,008h	; ad1f  ....................I....
	defb 000h,000h,000h,000h,000h,000h,0cah,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad38  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad51  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; ad6a  .........................
	defb 000h,000h,000h,000h,000h,000h,0d3h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c4h,000h,000h,000h,000h,000h,000h,000h,000h	; ad83  .........................
	defb 000h,000h,000h,000h,000h,000h,0d6h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c4h,000h	; ad9c  .........................
	defb 000h,000h,000h,000h,000h,000h,0d9h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adb5  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0dch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adce  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ade7  .........................
	defb 000h,000h,000h,000h,000h,000h,0e2h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae00  .........................
	defb 000h,000h,000h,000h,000h,000h,0e5h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae19  .........................
	defb 000h,000h,000h,000h,000h,000h,0e8h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae32  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ebh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae4b  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0eeh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae64  .........................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0f1h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae7d  .........................
	defb 000h,000h,000h,000h,000h,000h,0f4h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae96  .........................
	defb 000h,000h,000h,000h,000h,000h,0f7h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aeaf  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aec8  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aee1  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aefa  .........................
	defb 0b7h,0ffh,0ffh,0ffh,0ffh,0ffh,003h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af13  .........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,006h,096h,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	; af2c  .........................
	defb 000h,000h,000h,000h,000h,000h,009h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af45  .........................
	defb 000h,000h,000h,000h,000h,000h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af5e  .........................
	defb 000h,000h,000h,000h,000h,000h,00fh,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af77  .........................
	defb 0ffh,0ffh,0ffh,02bh,0ffh,0ffh,012h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af90  ...+.....................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,015h,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; afa9  ..........?..............
	defb 000h,000h,000h,000h,000h,000h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afc2  .........................
	defb 000h,000h,000h,000h,000h,000h,01bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afdb  .........................
	defb 000h,000h,000h,000h,000h,000h,01eh,000h,000h,000h,000h,000h	; aff4  ............

; ----------------------------------------------------------------------
; DATOS escenas: 80 bytes por escena, diez filas de ocho. La cincuenta no
;   tiene puerta que lleve a ella
;   0xb000..0xbfa0  (4000 bytes)

; ----------------------------------------------------------------------
; ===== LAS CINCUENTA ESCENAS =====
; ----------------------------------------------------------------------
DATA_escenas:
	defb 000h,000h,000h,001h,0c0h,000h,000h,071h	; b000  .......q
	defb 052h,046h,066h,066h,066h,066h,066h,060h	; b008  RFfffff`
	defb 000h,040h,004h,000h,004h,000h,000h,000h	; b010  .@......
	defb 056h,046h,064h,066h,064h,066h,046h,060h	; b018  VFdfdfF`
	defb 000h,041h,004h,0b0h,004h,010h,040h,000h	; b020  .A....@.
	defb 060h,066h,064h,025h,064h,062h,046h,050h	; b028  `fd%dbFP
	defb 000h,000h,004h,000h,004h,000h,040h,000h	; b030  ......@.
	defb 064h,026h,064h,020h,064h,060h,065h,050h	; b038  d&d d`eP
	defb 074h,000h,004h,0d0h,004h,000h,000h,090h	; b040  t.......
	defb 062h,055h,056h,066h,066h,066h,066h,060h	; b048  bUVffff`
	defb 070h,000h,000h,0dch,010h,000h,000h,072h	; b050  p......r
	defb 033h,032h,022h,042h,046h,066h,033h,030h	; b058  32"BFf30
	defb 000h,000h,011h,042h,041h,010h,000h,000h	; b060  ...BA...
	defb 000h,000h,000h,042h,040h,000h,000h,000h	; b068  ...B@...
	defb 000h,002h,000h,042h,040h,002h,000h,000h	; b070  ...B@...
	defb 000h,000h,000h,042h,040h,000h,000h,000h	; b078  ...B@...
	defb 055h,064h,000h,042h,040h,004h,065h,050h	; b080  Ud.B@.eP
	defb 010h,004h,000h,042h,040h,004h,000h,010h	; b088  ...B@...
	defb 022h,022h,029h,042h,04bh,022h,022h,020h	; b090  "")BK"" 
	defb 066h,066h,066h,052h,056h,066h,066h,060h	; b098  fffRVff`
	defb 07ch,0b0h,000h,000h,000h,000h,000h,003h	; b0a0  |.......
	defb 022h,04dh,040h,000h,000h,000h,000h,000h	; b0a8  "M@.....
	defb 000h,022h,041h,000h,000h,000h,000h,000h	; b0b0  ."A.....
	defb 000h,000h,022h,041h,000h,000h,000h,000h	; b0b8  .."A....
	defb 000h,000h,000h,022h,041h,000h,000h,000h	; b0c0  ..."A...
	defb 000h,000h,000h,000h,022h,041h,000h,000h	; b0c8  ...."A..
	defb 000h,000h,000h,000h,000h,022h,041h,070h	; b0d0  ....."Ap
	defb 000h,000h,000h,000h,000h,000h,022h,030h	; b0d8  ......"0
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b0e0  ........
	defb 055h,055h,055h,055h,055h,055h,055h,050h	; b0e8  UUUUUUUP
	defb 042h,022h,022h,020h,000h,010h,001h,003h	; b0f0  B"" ....
	defb 044h,044h,044h,044h,020h,020h,002h,040h	; b0f8  DDDD  .@
	defb 042h,022h,022h,042h,001h,000h,010h,040h	; b100  B""B...@
	defb 044h,044h,044h,020h,002h,000h,022h,040h	; b108  DDD .."@
	defb 042h,0d4h,066h,000h,010h,000h,000h,040h	; b110  B.f....@
	defb 044h,016h,001h,000h,022h,002h,022h,040h	; b118  D..."."@
	defb 042h,010h,002h,060h,000h,000h,000h,040h	; b120  B..`...@
	defb 044h,060h,000h,000h,000h,022h,022h,040h	; b128  D`...""@
	defb 047h,069h,010h,00ch,000h,000h,00bh,040h	; b130  Gi.....@
	defb 022h,022h,022h,022h,022h,022h,022h,020h	; b138  """"""" 
	defb 000h,044h,044h,000h,0dch,001h,000h,001h	; b140  .DD.....
	defb 070h,044h,044h,000h,044h,000h,041h,000h	; b148  pDD.D.A.
	defb 044h,044h,044h,000h,044h,040h,044h,000h	; b150  DDD.D@D.
	defb 040h,004h,044h,000h,044h,040h,044h,040h	; b158  @.D.D@D@
	defb 040h,014h,044h,040h,000h,000h,044h,040h	; b160  @.D@..D@
	defb 040h,040h,000h,044h,040h,004h,044h,040h	; b168  @@.D@.D@
	defb 041h,000h,000h,000h,004h,044h,044h,040h	; b170  A....DD@
	defb 044h,004h,044h,044h,044h,044h,044h,040h	; b178  D.DDDDD@
	defb 044h,000h,000h,010h,000h,000h,014h,040h	; b180  D......@
	defb 044h,044h,044h,04bh,000h,044h,044h,040h	; b188  DDDK.DD@
	defb 000h,000h,000h,000h,000h,000h,000h,001h	; b190  ........
	defb 020h,000h,020h,002h,020h,001h,022h,010h	; b198   . . .".
	defb 020h,020h,020h,020h,002h,001h,000h,010h	; b1a0      ....
	defb 022h,002h,020h,022h,022h,001h,000h,010h	; b1a8  ". ""...
	defb 020h,000h,020h,020h,002h,001h,0d1h,010h	; b1b0   .  ....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b1b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b1c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b1c8  ........
	defb 007h,000h,000h,0b0h,000h,00ch,000h,0a0h	; b1d0  ........
	defb 022h,022h,022h,022h,022h,022h,022h,020h	; b1d8  """"""" 
	defb 060h,000h,000h,00ch,000h,000h,000h,061h	; b1e0  `......a
	defb 006h,014h,0d0h,014h,010h,014h,016h,000h	; b1e8  ........
	defb 000h,064h,060h,064h,060h,064h,060h,000h	; b1f0  .d`d`d`.
	defb 000h,064h,000h,004h,000h,004h,060h,000h	; b1f8  .d....`.
	defb 000h,006h,040h,040h,040h,046h,000h,000h	; b200  ..@@@F..
	defb 000h,000h,064h,000h,004h,060h,000h,000h	; b208  ..d..`..
	defb 000h,000h,064h,007h,004h,060h,000h,000h	; b210  ..d..`..
	defb 044h,044h,044h,044h,044h,044h,044h,040h	; b218  DDDDDDD@
	defb 000h,000h,004h,009h,004h,000h,000h,000h	; b220  ........
	defb 066h,066h,065h,055h,055h,066h,066h,060h	; b228  ffeUUff`
	defb 07ch,001h,000h,000h,000h,010h,000h,001h	; b230  |.......
	defb 066h,066h,066h,066h,066h,066h,066h,040h	; b238  fffffff@
	defb 000h,001h,000h,000h,000h,010h,00bh,040h	; b240  .......@
	defb 046h,066h,066h,066h,066h,066h,066h,060h	; b248  Fffffff`
	defb 040h,001h,000h,000h,000h,010h,000h,000h	; b250  @.......
	defb 046h,066h,066h,066h,066h,066h,066h,040h	; b258  Fffffff@
	defb 040h,00dh,000h,000h,000h,010h,008h,040h	; b260  @......@
	defb 006h,066h,066h,066h,066h,066h,066h,040h	; b268  .ffffff@
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b270  ........
	defb 055h,055h,055h,055h,055h,055h,055h,050h	; b278  UUUUUUUP
	defb 000h,010h,000h,000h,010h,000h,002h,021h	; b280  .......!
	defb 033h,023h,042h,034h,023h,032h,042h,020h	; b288  3#B4#2B 
	defb 070h,001h,040h,004h,01ch,000h,042h,020h	; b290  p.@...B 
	defb 023h,032h,043h,034h,023h,033h,042h,020h	; b298  #2C4#3B 
	defb 020h,0a0h,04dh,004h,000h,000h,042h,020h	; b2a0   .M...B 
	defb 022h,022h,042h,034h,033h,032h,022h,020h	; b2a8  ""B432" 
	defb 020h,002h,040h,004h,010h,002h,000h,020h	; b2b0   .@.... 
	defb 023h,032h,022h,024h,023h,022h,033h,020h	; b2b8  #2"$#"3 
	defb 020h,000h,000h,024h,000h,020h,000h,020h	; b2c0   ..$. . 
	defb 022h,022h,022h,022h,022h,022h,022h,020h	; b2c8  """"""" 
	defb 000h,000h,000h,0c4h,010h,000h,000h,003h	; b2d0  ........
	defb 000h,000h,004h,027h,024h,000h,000h,000h	; b2d8  ...'$...
	defb 000h,000h,014h,020h,024h,010h,000h,000h	; b2e0  ... $...
	defb 000h,000h,042h,000h,002h,040h,000h,000h	; b2e8  ..B..@..
	defb 000h,000h,042h,00dh,002h,040h,000h,000h	; b2f0  ..B..@..
	defb 000h,004h,020h,001h,000h,024h,000h,000h	; b2f8  .. ..$..
	defb 000h,014h,020h,001h,000h,024h,010h,000h	; b300  .. ..$..
	defb 000h,042h,000h,001h,000h,002h,040h,000h	; b308  .B....@.
	defb 000h,042h,080h,001h,000h,002h,040h,000h	; b310  .B....@.
	defb 004h,022h,022h,022h,022h,022h,024h,000h	; b318  ."""""$.
	defb 02ch,000h,010h,004h,044h,02dh,000h,001h	; b320  ,...D-..
	defb 024h,022h,024h,000h,004h,022h,022h,040h	; b328  $"$..""@
	defb 024h,000h,004h,022h,004h,000h,000h,040h	; b330  $.."...@
	defb 041h,066h,024h,040h,004h,014h,001h,000h	; b338  Af$@....
	defb 046h,000h,014h,022h,0b0h,022h,022h,020h	; b340  F.."."" 
	defb 046h,02ah,064h,044h,000h,002h,020h,000h	; b348  F*dD.. .
	defb 040h,000h,004h,024h,024h,000h,022h,040h	; b350  @..$$."@
	defb 024h,004h,004h,024h,010h,024h,000h,040h	; b358  $..$.$.@
	defb 010h,009h,004h,022h,012h,024h,022h,020h	; b360  ...".$" 
	defb 020h,042h,022h,022h,010h,004h,022h,020h	; b368   B"".." 
	defb 022h,022h,022h,021h,022h,022h,022h,021h	; b370  """!"""!
	defb 027h,022h,011h,010h,011h,011h,027h,020h	; b378  '"....' 
	defb 020h,022h,033h,033h,033h,033h,020h,020h	; b380   "3333  
	defb 020h,022h,033h,033h,033h,033h,020h,020h	; b388   "3333  
	defb 020h,022h,033h,033h,033h,033h,020h,020h	; b390   "3333  
	defb 020h,022h,033h,033h,033h,033h,020h,020h	; b398   "3333  
	defb 020h,022h,033h,033h,033h,033h,020h,020h	; b3a0   "3333  
	defb 020h,022h,033h,033h,033h,033h,020h,020h	; b3a8   "3333  
	defb 020h,000h,033h,033h,033h,033h,000h,020h	; b3b0   .3333. 
	defb 022h,024h,004h,001h,0c0h,00bh,022h,020h	; b3b8  "$...." 
	defb 061h,066h,016h,066h,016h,066h,016h,061h	; b3c0  af.f.f.a
	defb 060h,066h,016h,066h,006h,066h,006h,060h	; b3c8  `f.f.f.`
	defb 060h,066h,006h,066h,006h,066h,006h,060h	; b3d0  `f.f.f.`
	defb 060h,066h,006h,066h,002h,022h,002h,060h	; b3d8  `f.f.".`
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b3e0  ........
	defb 000h,000h,000h,004h,000h,000h,002h,000h	; b3e8  ........
	defb 000h,044h,0c4h,001h,004h,000h,066h,000h	; b3f0  .D....f.
	defb 036h,026h,066h,003h,066h,066h,066h,000h	; b3f8  6&f.fff.
	defb 000h,000h,000h,093h,060h,000h,000h,000h	; b400  ....`...
	defb 084h,066h,066h,066h,065h,055h,055h,050h	; b408  .fffeUUP
	defb 0c1h,000h,000h,000h,000h,000h,000h,001h	; b410  ........
	defb 042h,020h,000h,000h,000h,000h,000h,000h	; b418  B ......
	defb 041h,000h,000h,010h,000h,000h,000h,000h	; b420  A.......
	defb 041h,040h,000h,060h,000h,000h,000h,000h	; b428  A@.`....
	defb 041h,002h,060h,000h,000h,000h,000h,000h	; b430  A.`.....
	defb 041h,000h,000h,000h,000h,001h,000h,000h	; b438  A.......
	defb 041h,066h,066h,040h,000h,006h,000h,000h	; b440  Aff@....
	defb 041h,000h,000h,006h,062h,0a0h,000h,0d0h	; b448  A...b...
	defb 022h,022h,024h,000h,000h,000h,000h,020h	; b450  ""$.... 
	defb 000h,000h,002h,022h,022h,022h,022h,000h	; b458  ..."""".
	defb 060h,000h,06ch,011h,014h,020h,000h,061h	; b460  `.l.. .a
	defb 066h,006h,064h,014h,044h,006h,002h,000h	; b468  f.d.D...
	defb 060h,060h,064h,011h,01dh,000h,070h,000h	; b470  ``d...p.
	defb 060h,000h,064h,044h,041h,006h,002h,000h	; b478  `.dDA...
	defb 060h,000h,060h,066h,014h,060h,000h,060h	; b480  `.`f.`.`
	defb 000h,000h,000h,044h,044h,044h,044h,040h	; b488  ...DDDD@
	defb 000h,000h,000h,044h,040h,044h,044h,040h	; b490  ...D@DD@
	defb 004h,044h,044h,044h,040h,000h,040h,000h	; b498  .DDD@.@.
	defb 0b0h,000h,000h,000h,040h,000h,000h,000h	; b4a0  ....@...
	defb 055h,055h,055h,055h,055h,055h,055h,050h	; b4a8  UUUUUUUP
	defb 01ch,000h,002h,002h,022h,022h,022h,001h	; b4b0  ....""".
	defb 020h,066h,042h,020h,000h,001h,002h,020h	; b4b8   fB ... 
	defb 020h,020h,040h,000h,002h,066h,040h,000h	; b4c0    @..f@.
	defb 020h,026h,062h,040h,000h,001h,040h,000h	; b4c8   &b@..@.
	defb 020h,000h,000h,004h,000h,046h,066h,060h	; b4d0   ....Ff`
	defb 026h,066h,066h,000h,000h,040h,001h,000h	; b4d8  &ff..@..
	defb 040h,010h,000h,000h,040h,000h,046h,040h	; b4e0  @...@.F@
	defb 040h,060h,000h,066h,066h,066h,066h,040h	; b4e8  @`.ffff@
	defb 040h,000h,000h,000h,000h,000h,000h,040h	; b4f0  @......@
	defb 026h,0b0h,001h,034h,022h,022h,022h,020h	; b4f8  &..4""" 
	defb 000h,00dh,000h,010h,001h,000h,000h,004h	; b500  ........
	defb 000h,004h,000h,040h,004h,000h,041h,0c0h	; b508  ...@..A.
	defb 000h,002h,022h,022h,022h,022h,022h,020h	; b510  ..""""" 
	defb 000h,000h,000h,000h,010h,001h,001h,000h	; b518  ........
	defb 002h,020h,000h,004h,020h,004h,004h,000h	; b520  . .. ...
	defb 000h,000h,000h,004h,066h,066h,066h,030h	; b528  ....fff0
	defb 042h,066h,000h,004h,000h,000h,000h,030h	; b530  Bf.....0
	defb 000h,000h,000h,004h,000h,000h,001h,030h	; b538  .......0
	defb 066h,066h,069h,000h,000h,000h,001h,030h	; b540  ffi....0
	defb 000h,000h,006h,066h,066h,022h,025h,020h	; b548  ...ff"% 
	defb 022h,022h,022h,04dh,002h,022h,022h,025h	; b550  """M.""%
	defb 027h,020h,010h,042h,002h,001h,007h,020h	; b558  ' .B... 
	defb 02ch,024h,020h,042h,002h,046h,000h,020h	; b560  ,$ B.F. 
	defb 020h,024h,020h,042h,002h,046h,000h,020h	; b568   $ B.F. 
	defb 020h,024h,020h,042h,002h,046h,000h,020h	; b570   $ B.F. 
	defb 020h,024h,020h,042h,004h,046h,000h,020h	; b578   $ B.F. 
	defb 020h,024h,020h,042h,004h,046h,000h,020h	; b580   $ B.F. 
	defb 020h,024h,020h,042h,044h,046h,000h,020h	; b588   $ BDF. 
	defb 020h,004h,020h,042h,080h,000h,00bh,020h	; b590   . B... 
	defb 022h,022h,022h,022h,022h,022h,022h,020h	; b598  """"""" 
	defb 040h,010h,000h,010h,000h,010h,000h,041h	; b5a0  @......A
	defb 034h,044h,034h,044h,034h,044h,004h,0c0h	; b5a8  4D4D4D..
	defb 030h,010h,000h,000h,001h,000h,00dh,040h	; b5b0  0......@
	defb 034h,043h,044h,043h,044h,040h,044h,000h	; b5b8  4CDCD@D.
	defb 040h,000h,001h,000h,000h,001h,000h,040h	; b5c0  @......@
	defb 004h,034h,044h,044h,043h,044h,034h,000h	; b5c8  .4DDCD4.
	defb 040h,010h,040h,000h,040h,000h,000h,040h	; b5d0  @.@.@..@
	defb 044h,044h,004h,044h,004h,040h,044h,040h	; b5d8  DD.D.@D@
	defb 000h,000h,000h,00ah,000h,000h,000h,000h	; b5e0  ........
	defb 055h,055h,055h,055h,055h,055h,055h,050h	; b5e8  UUUUUUUP
	defb 010h,000h,000h,010h,010h,020h,000h,003h	; b5f0  ..... ..
	defb 064h,000h,000h,010h,010h,020h,042h,040h	; b5f8  d.... B@
	defb 000h,004h,010h,01ch,0d0h,022h,042h,040h	; b600  ....."B@
	defb 066h,066h,040h,062h,020h,002h,042h,040h	; b608  ff@b .B@
	defb 000h,000h,000h,002h,000h,022h,042h,040h	; b610  ....."B@
	defb 000h,000h,000h,002h,000h,000h,042h,040h	; b618  ......B@
	defb 000h,006h,062h,036h,032h,022h,022h,040h	; b620  ..b62""@
	defb 000h,000h,000h,000h,000h,000h,000h,040h	; b628  .......@
	defb 046h,066h,066h,036h,066h,066h,066h,060h	; b630  Fff6fff`
	defb 040h,000h,000h,000h,000h,00bh,000h,070h	; b638  @......p
	defb 001h,000h,001h,000h,000h,000h,000h,002h	; b640  ........
	defb 001h,000h,006h,000h,041h,000h,046h,040h	; b648  ....A.F@
	defb 001h,000h,010h,006h,066h,066h,046h,040h	; b650  ....ffF@
	defb 001h,000h,020h,000h,040h,040h,046h,040h	; b658  .. .@@F@
	defb 001h,000h,022h,024h,004h,004h,006h,040h	; b660  .."$...@
	defb 001h,000h,000h,004h,000h,000h,006h,040h	; b668  .......@
	defb 022h,023h,033h,033h,035h,055h,056h,040h	; b670  "#335UV@
	defb 0a0h,090h,000h,000h,000h,000h,000h,040h	; b678  .......@
	defb 046h,066h,066h,066h,066h,066h,066h,060h	; b680  Fffffff`
	defb 040h,000h,000h,000h,000h,000h,00ch,070h	; b688  @......p
	defb 000h,000h,000h,001h,0c0h,000h,000h,001h	; b690  ........
	defb 000h,000h,001h,006h,0d1h,040h,000h,000h	; b698  .....@..
	defb 000h,041h,006h,006h,006h,001h,040h,000h	; b6a0  .A....@.
	defb 000h,046h,006h,006h,006h,006h,040h,000h	; b6a8  .F....@.
	defb 000h,046h,006h,006h,006h,006h,040h,000h	; b6b0  .F....@.
	defb 000h,046h,006h,006h,006h,006h,040h,000h	; b6b8  .F....@.
	defb 000h,046h,006h,006h,006h,006h,040h,000h	; b6c0  .F....@.
	defb 020h,044h,034h,034h,034h,034h,040h,020h	; b6c8   D4444@ 
	defb 022h,004h,044h,034h,034h,044h,002h,020h	; b6d0  ".D44D. 
	defb 022h,02bh,044h,034h,034h,048h,022h,020h	; b6d8  "+D44H" 
	defb 02dh,000h,000h,090h,000h,000h,000h,002h	; b6e0  -.......
	defb 002h,000h,040h,040h,040h,041h,040h,000h	; b6e8  ..@@@A@.
	defb 000h,000h,040h,040h,040h,041h,040h,000h	; b6f0  ..@@@A@.
	defb 000h,000h,040h,040h,040h,041h,040h,000h	; b6f8  ..@@@A@.
	defb 000h,000h,040h,040h,040h,041h,040h,000h	; b700  ..@@@A@.
	defb 000h,000h,040h,040h,040h,041h,040h,000h	; b708  ..@@@A@.
	defb 000h,000h,040h,040h,040h,041h,040h,000h	; b710  ..@@@A@.
	defb 000h,000h,040h,040h,040h,041h,040h,000h	; b718  ..@@@A@.
	defb 000h,000h,040h,040h,040h,041h,040h,000h	; b720  ..@@@A@.
	defb 070h,000h,040h,040h,040h,041h,04ch,000h	; b728  p.@@@AL.
	defb 033h,033h,033h,033h,033h,033h,033h,074h	; b730  3333333t
	defb 030h,010h,033h,0c4h,033h,001h,001h,000h	; b738  0.3.3...
	defb 033h,044h,000h,040h,000h,044h,032h,000h	; b740  3D.@.D2.
	defb 023h,040h,013h,004h,041h,004h,000h,000h	; b748  #@..A...
	defb 023h,043h,060h,030h,006h,004h,031h,030h	; b750  #C`0..10
	defb 013h,043h,040h,0b4h,000h,034h,031h,030h	; b758  .C@..410
	defb 043h,042h,004h,040h,040h,034h,032h,030h	; b760  CB.@@420
	defb 043h,030h,040h,000h,040h,034h,034h,030h	; b768  C0@.@440
	defb 044h,044h,000h,000h,004h,043h,034h,030h	; b770  DD...C40
	defb 023h,055h,055h,055h,055h,044h,044h,030h	; b778  #UUUUDD0
	defb 000h,000h,000h,004h,000h,000h,000h,006h	; b780  ........
	defb 010h,064h,004h,004h,004h,004h,060h,010h	; b788  .d....`.
	defb 066h,064h,044h,04ch,044h,044h,066h,060h	; b790  fdDLDDf`
	defb 044h,044h,044h,044h,044h,044h,044h,040h	; b798  DDDDDDD@
	defb 000h,004h,000h,000h,000h,004h,000h,000h	; b7a0  ........
	defb 010h,064h,060h,016h,010h,064h,060h,010h	; b7a8  .d`..d`.
	defb 066h,064h,066h,066h,066h,064h,066h,060h	; b7b0  fdfffdf`
	defb 066h,004h,006h,066h,066h,004h,006h,060h	; b7b8  f..ff..`
	defb 061h,006h,00dh,066h,061h,006h,001h,060h	; b7c0  a..fa..`
	defb 062h,026h,066h,066h,066h,066h,066h,060h	; b7c8  b&fffff`
	defb 044h,044h,044h,044h,044h,044h,044h,041h	; b7d0  DDDDDDDA
	defb 066h,064h,064h,064h,064h,064h,066h,060h	; b7d8  fdddddf`
	defb 022h,014h,017h,014h,01ch,014h,012h,060h	; b7e0  "......`
	defb 066h,064h,066h,064h,062h,064h,026h,020h	; b7e8  fdfdbd& 
	defb 022h,014h,012h,0d4h,012h,014h,012h,020h	; b7f0  "...... 
	defb 066h,064h,066h,064h,066h,064h,026h,060h	; b7f8  fdfdfd&`
	defb 044h,044h,044h,044h,044h,044h,044h,040h	; b800  DDDDDDD@
	defb 000h,004h,000h,004h,000h,004h,000h,000h	; b808  ........
	defb 000h,000h,000h,008h,000h,000h,000h,000h	; b810  ........
	defb 055h,055h,055h,055h,055h,055h,055h,050h	; b818  UUUUUUUP
	defb 070h,000h,000h,000h,000h,000h,000h,0c3h	; b820  p.......
	defb 020h,000h,001h,000h,000h,000h,000h,020h	; b828   ...... 
	defb 002h,044h,042h,023h,022h,000h,042h,000h	; b830  .DB#".B.
	defb 000h,024h,000h,003h,000h,014h,020h,000h	; b838  .$.... .
	defb 000h,002h,040h,003h,000h,042h,0a0h,000h	; b840  ..@..B..
	defb 042h,026h,040h,003h,001h,046h,022h,040h	; b848  B&@..F"@
	defb 041h,000h,024h,003h,004h,020h,001h,040h	; b850  A.$.. .@
	defb 042h,025h,064h,003h,014h,065h,022h,040h	; b858  B%d..e"@
	defb 040h,000h,002h,040h,042h,000h,000h,040h	; b860  @..@B..@
	defb 040h,000h,000h,04dh,040h,000h,000h,040h	; b868  @..M@..@
	defb 070h,001h,000h,01ch,010h,001h,000h,073h	; b870  p......s
	defb 040h,006h,000h,064h,060h,006h,000h,040h	; b878  @..d`..@
	defb 040h,010h,000h,014h,010h,000h,010h,040h	; b880  @......@
	defb 040h,060h,006h,064h,066h,000h,060h,040h	; b888  @`.df.`@
	defb 061h,000h,000h,004h,000h,000h,00dh,060h	; b890  a......`
	defb 006h,000h,066h,064h,066h,060h,006h,000h	; b898  ..fdf`..
	defb 000h,060h,000h,044h,040h,000h,060h,000h	; b8a0  .`.D@.`.
	defb 000h,004h,044h,040h,044h,044h,000h,000h	; b8a8  ..D@DD..
	defb 000h,000h,000h,009h,000h,000h,000h,000h	; b8b0  ........
	defb 055h,055h,055h,055h,055h,055h,055h,050h	; b8b8  UUUUUUUP
	defb 060h,010h,000h,000h,000h,001h,000h,024h	; b8c0  `......$
	defb 040h,026h,022h,022h,020h,022h,064h,000h	; b8c8  @&"" "d.
	defb 046h,066h,020h,010h,000h,000h,006h,040h	; b8d0  Ff ....@
	defb 046h,060h,044h,066h,066h,062h,006h,040h	; b8d8  F`Dffb.@
	defb 046h,064h,000h,026h,000h,010h,006h,040h	; b8e0  Fd.&...@
	defb 040h,000h,014h,006h,001h,024h,020h,040h	; b8e8  @....$ @
	defb 020h,022h,022h,044h,021h,084h,024h,020h	; b8f0   ""D!.$ 
	defb 0c1h,002h,024h,042h,0a6h,046h,024h,000h	; b8f8  ..$B.F$.
	defb 046h,010h,064h,022h,022h,042h,0b6h,040h	; b900  F.d""B.@
	defb 040h,044h,094h,000h,000h,040h,000h,040h	; b908  @D...@.@
	defb 007h,000h,00dh,000h,001h,000h,007h,005h	; b910  ........
	defb 000h,000h,000h,00ch,000h,000h,000h,000h	; b918  ........
	defb 000h,000h,000h,011h,010h,000h,000h,000h	; b920  ........
	defb 034h,033h,034h,011h,014h,033h,034h,030h	; b928  434..340
	defb 004h,000h,004h,000h,004h,000h,004h,000h	; b930  ........
	defb 034h,033h,034h,055h,054h,033h,034h,030h	; b938  434UT340
	defb 004h,000h,004h,066h,064h,000h,004h,000h	; b940  ...fd...
	defb 034h,033h,034h,066h,064h,033h,034h,030h	; b948  434fd340
	defb 0b0h,010h,004h,000h,004h,000h,010h,0a0h	; b950  ........
	defb 066h,066h,066h,066h,066h,066h,066h,060h	; b958  fffffff`
	defb 046h,046h,00dh,000h,000h,000h,000h,004h	; b960  FF......
	defb 064h,064h,004h,000h,044h,004h,014h,000h	; b968  dd..D...
	defb 046h,046h,006h,000h,044h,004h,014h,000h	; b970  FF..D...
	defb 064h,064h,004h,000h,044h,004h,014h,000h	; b978  dd..D...
	defb 046h,046h,006h,000h,044h,004h,014h,0c0h	; b980  FF..D...
	defb 064h,060h,010h,002h,046h,046h,046h,040h	; b988  d`..FFF@
	defb 046h,040h,040h,000h,004h,064h,064h,060h	; b990  F@@..dd`
	defb 021h,000h,000h,000h,016h,046h,046h,040h	; b998  !....FF@
	defb 042h,040h,044h,000h,064h,064h,064h,060h	; b9a0  B@D.ddd`
	defb 064h,060h,044h,000h,096h,046h,046h,040h	; b9a8  d`D..FF@
	defb 000h,000h,000h,0c4h,004h,014h,001h,002h	; b9b0  ........
	defb 070h,000h,000h,040h,0d3h,063h,042h,040h	; b9b8  p..@.cB@
	defb 024h,022h,022h,020h,023h,003h,042h,040h	; b9c0  $"" #.B@
	defb 020h,010h,000h,040h,023h,024h,062h,040h	; b9c8   ..@#$b@
	defb 000h,022h,022h,000h,043h,004h,022h,040h	; b9d0  ."".C."@
	defb 000h,000h,000h,030h,041h,042h,022h,040h	; b9d8  ...0AB"@
	defb 034h,002h,022h,020h,022h,022h,022h,040h	; b9e0  4." """@
	defb 034h,000h,000h,000h,022h,022h,022h,040h	; b9e8  4..."""@
	defb 034h,022h,022h,026h,022h,022h,022h,040h	; b9f0  4""&"""@
	defb 039h,000h,000h,000h,000h,000h,000h,040h	; b9f8  9......@
	defb 000h,000h,04dh,000h,000h,000h,000h,003h	; ba00  ..M.....
	defb 000h,004h,044h,000h,001h,040h,00ch,000h	; ba08  ..D..@..
	defb 004h,040h,000h,044h,036h,066h,066h,000h	; ba10  .@.D6ff.
	defb 004h,000h,000h,004h,034h,000h,076h,000h	; ba18  ....4.v.
	defb 004h,000h,000h,004h,001h,066h,066h,000h	; ba20  .....ff.
	defb 002h,022h,022h,022h,034h,000h,076h,000h	; ba28  ."""4.v.
	defb 006h,066h,066h,066h,036h,066h,066h,000h	; ba30  .fff6ff.
	defb 000h,000h,000h,000h,030h,000h,040h,000h	; ba38  ....0.@.
	defb 066h,064h,000h,000h,03ah,004h,000h,000h	; ba40  fd..:...
	defb 000h,006h,066h,066h,034h,066h,066h,000h	; ba48  ..ff4ff.
	defb 001h,010h,070h,0dch,010h,070h,011h,002h	; ba50  ..p..p..
	defb 000h,000h,010h,042h,040h,010h,000h,000h	; ba58  ...B@...
	defb 000h,000h,000h,042h,040h,000h,000h,000h	; ba60  ...B@...
	defb 000h,000h,000h,042h,040h,000h,000h,000h	; ba68  ...B@...
	defb 000h,000h,000h,042h,040h,000h,000h,000h	; ba70  ...B@...
	defb 000h,010h,000h,042h,040h,000h,010h,000h	; ba78  ...B@...
	defb 055h,054h,000h,042h,040h,004h,055h,050h	; ba80  UT.B@.UP
	defb 000h,004h,000h,042h,040h,004h,000h,000h	; ba88  ...B@...
	defb 022h,022h,020h,042h,04ah,022h,022h,020h	; ba90  "" BJ"" 
	defb 066h,066h,066h,052h,056h,066h,066h,060h	; ba98  fffRVff`
	defb 024h,014h,042h,041h,0c2h,024h,014h,071h	; baa0  $.BA.$.q
	defb 042h,022h,044h,042h,022h,044h,022h,040h	; baa8  B"DB"D"@
	defb 041h,044h,042h,024h,041h,024h,042h,040h	; bab0  ADB$A$B@
	defb 042h,024h,024h,024h,024h,022h,042h,040h	; bab8  B$$$$"B@
	defb 042h,044h,014h,044h,024h,024h,042h,040h	; bac0  BD.D$$B@
	defb 0a2h,042h,022h,022h,024h,024h,022h,020h	; bac8  .B""$$" 
	defb 024h,044h,024h,027h,044h,024h,041h,040h	; bad0  $D$'D$A@
	defb 044h,024h,024h,014h,022h,022h,022h,040h	; bad8  D$$."""@
	defb 042h,044h,024h,024h,024h,014h,024h,040h	; bae0  BD$$$.$@
	defb 042h,042h,029h,024h,044h,024h,044h,020h	; bae8  BB)$D$D 
	defb 066h,066h,066h,06ch,066h,066h,066h,061h	; baf0  ffflfffa
	defb 060h,000h,000h,060h,066h,006h,066h,060h	; baf8  `..`f.f`
	defb 066h,006h,066h,060h,060h,000h,000h,020h	; bb00  f.f``.. 
	defb 066h,006h,066h,060h,066h,006h,020h,020h	; bb08  f.f`f.  
	defb 060h,060h,000h,060h,066h,006h,020h,060h	; bb10  ``.`f. `
	defb 060h,060h,060h,060h,066h,006h,020h,060h	; bb18  ````f. `
	defb 060h,060h,060h,060h,060h,000h,020h,060h	; bb20  `````. `
	defb 060h,060h,060h,060h,066h,002h,020h,060h	; bb28  ````f. `
	defb 060h,060h,000h,060h,060h,066h,060h,000h	; bb30  ``.``f`.
	defb 066h,066h,066h,069h,066h,066h,066h,060h	; bb38  fffifff`
	defb 022h,022h,022h,022h,082h,022h,022h,021h	; bb40  """".""!
	defb 022h,000h,000h,022h,042h,022h,022h,020h	; bb48  ".."B"" 
	defb 020h,002h,020h,002h,042h,022h,022h,020h	; bb50   . .B"" 
	defb 020h,002h,020h,002h,042h,022h,022h,020h	; bb58   . .B"" 
	defb 022h,022h,020h,002h,042h,022h,022h,020h	; bb60  "" .B"" 
	defb 022h,020h,000h,022h,040h,000h,001h,0c0h	; bb68  " ."@...
	defb 022h,020h,002h,022h,042h,022h,022h,020h	; bb70  " ."B"" 
	defb 022h,022h,022h,022h,042h,022h,022h,020h	; bb78  """"B"" 
	defb 022h,020h,002h,022h,042h,022h,022h,020h	; bb80  " ."B"" 
	defb 022h,022h,022h,022h,092h,022h,022h,020h	; bb88  """"."" 
	defb 000h,000h,000h,001h,000h,000h,000h,072h	; bb90  .......r
	defb 046h,002h,042h,041h,000h,000h,000h,040h	; bb98  F.BA...@
	defb 046h,042h,042h,041h,000h,000h,006h,040h	; bba0  FBBA...@
	defb 046h,042h,042h,041h,000h,000h,066h,040h	; bba8  FBBA..f@
	defb 046h,042h,042h,041h,000h,006h,069h,040h	; bbb0  FBBA..i@
	defb 046h,042h,042h,041h,000h,066h,066h,040h	; bbb8  FBBA.ff@
	defb 046h,042h,042h,041h,0a6h,066h,066h,040h	; bbc0  FBBA.ff@
	defb 046h,042h,042h,041h,066h,066h,066h,040h	; bbc8  FBBAfff@
	defb 046h,044h,042h,041h,046h,066h,066h,040h	; bbd0  FDBAFff@
	defb 04ch,024h,042h,04dh,044h,044h,044h,040h	; bbd8  L$BMDDD@
	defb 0a4h,041h,014h,044h,044h,01dh,044h,092h	; bbe0  .A.DD.D.
	defb 046h,014h,064h,046h,044h,064h,016h,040h	; bbe8  F.dFDd.@
	defb 046h,044h,064h,046h,044h,064h,046h,040h	; bbf0  FDdFDdF@
	defb 046h,044h,064h,076h,074h,064h,046h,040h	; bbf8  FDdvtdF@
	defb 046h,055h,066h,064h,066h,065h,056h,040h	; bc00  FUfdfeV@
	defb 046h,044h,064h,046h,044h,064h,046h,040h	; bc08  FDdFDdF@
	defb 046h,044h,061h,046h,041h,064h,046h,040h	; bc10  FDaFAdF@
	defb 046h,044h,064h,046h,044h,064h,046h,040h	; bc18  FDdFDdF@
	defb 046h,014h,064h,046h,044h,064h,016h,040h	; bc20  F.dFDd.@
	defb 044h,044h,044h,04ch,044h,044h,044h,040h	; bc28  DDDLDDD@
	defb 066h,066h,066h,066h,066h,066h,066h,065h	; bc30  fffffffe
	defb 066h,066h,066h,066h,066h,066h,066h,060h	; bc38  fffffff`
	defb 066h,066h,066h,066h,066h,066h,066h,060h	; bc40  fffffff`
	defb 066h,066h,066h,066h,066h,066h,066h,060h	; bc48  fffffff`
	defb 022h,022h,022h,022h,022h,022h,022h,020h	; bc50  """"""" 
	defb 0c0h,0d7h,000h,000h,000h,070h,000h,080h	; bc58  .....p..
	defb 022h,022h,022h,022h,022h,022h,022h,020h	; bc60  """"""" 
	defb 066h,066h,066h,066h,066h,066h,066h,060h	; bc68  fffffff`
	defb 066h,066h,066h,066h,066h,066h,066h,060h	; bc70  fffffff`
	defb 066h,066h,066h,066h,066h,066h,066h,060h	; bc78  fffffff`
	defb 004h,044h,000h,044h,042h,040h,000h,075h	; bc80  .D.DB@.u
	defb 094h,010h,041h,004h,000h,024h,000h,000h	; bc88  ..A..$..
	defb 000h,040h,004h,0d0h,040h,002h,040h,000h	; bc90  .@..@.@.
	defb 040h,004h,010h,041h,004h,000h,024h,000h	; bc98  @..A..$.
	defb 044h,000h,040h,004h,010h,040h,002h,040h	; bca0  D.@..@.@
	defb 040h,040h,004h,010h,041h,004h,000h,020h	; bca8  @@..A.. 
	defb 040h,004h,000h,040h,004h,000h,040h,000h	; bcb0  @..@..@.
	defb 0a4h,000h,040h,004h,010h,040h,004h,010h	; bcb8  ..@..@..
	defb 000h,040h,004h,040h,040h,004h,040h,040h	; bcc0  .@.@@.@@
	defb 0c0h,004h,050h,045h,004h,050h,045h,000h	; bcc8  ..PE.PE.
	defb 010h,000h,000h,000h,000h,000h,00ch,072h	; bcd0  .......r
	defb 040h,016h,066h,066h,066h,066h,066h,060h	; bcd8  @.fffff`
	defb 040h,040h,016h,066h,066h,066h,066h,060h	; bce0  @@.ffff`
	defb 040h,040h,040h,016h,066h,066h,066h,060h	; bce8  @@@.fff`
	defb 040h,040h,040h,040h,0d6h,066h,066h,060h	; bcf0  @@@@.ff`
	defb 040h,040h,040h,040h,040h,016h,066h,060h	; bcf8  @@@@@.f`
	defb 040h,040h,040h,040h,040h,040h,016h,060h	; bd00  @@@@@@.`
	defb 040h,040h,040h,040h,040h,040h,040h,010h	; bd08  @@@@@@@.
	defb 040h,040h,040h,040h,040h,040h,040h,040h	; bd10  @@@@@@@@
	defb 049h,040h,040h,040h,040h,040h,04ah,040h	; bd18  I@@@@@J@
	defb 00dh,042h,044h,044h,044h,044h,046h,063h	; bd20  .BDDDDFc
	defb 046h,042h,042h,022h,022h,022h,046h,060h	; bd28  FBB"""F`
	defb 006h,042h,042h,044h,044h,042h,046h,060h	; bd30  .BBDDBF`
	defb 006h,042h,042h,042h,022h,042h,046h,060h	; bd38  .BBB"BF`
	defb 006h,042h,042h,047h,0c2h,042h,046h,060h	; bd40  .BBG.BF`
	defb 006h,042h,042h,042h,022h,042h,046h,060h	; bd48  .BBB"BF`
	defb 006h,042h,042h,022h,022h,042h,046h,060h	; bd50  .BB""BF`
	defb 006h,042h,044h,044h,044h,042h,046h,060h	; bd58  .BDDDBF`
	defb 006h,042h,022h,022h,022h,022h,046h,060h	; bd60  .B""""F`
	defb 0b6h,044h,044h,044h,044h,044h,046h,060h	; bd68  .DDDDDF`
	defb 0a1h,000h,000h,070h,000h,000h,00dh,081h	; bd70  ...p....
	defb 066h,040h,000h,000h,000h,000h,046h,060h	; bd78  f@....F`
	defb 000h,066h,040h,000h,000h,046h,060h,000h	; bd80  .f@..F`.
	defb 000h,000h,066h,040h,046h,060h,000h,000h	; bd88  ..f@F`..
	defb 000h,000h,000h,064h,060h,000h,000h,000h	; bd90  ...d`...
	defb 000h,000h,000h,014h,010h,000h,000h,000h	; bd98  ........
	defb 000h,000h,004h,064h,064h,000h,000h,000h	; bda0  ...dd...
	defb 000h,004h,066h,004h,006h,064h,000h,000h	; bda8  ..f..d..
	defb 004h,066h,000h,004h,000h,006h,064h,000h	; bdb0  .f....d.
	defb 066h,000h,000h,0c4h,070h,000h,006h,060h	; bdb8  f...p..`
	defb 022h,020h,000h,0c0h,000h,000h,000h,001h	; bdc0  " ......
	defb 002h,000h,000h,000h,000h,000h,000h,000h	; bdc8  ........
	defb 002h,002h,022h,000h,000h,000h,000h,000h	; bdd0  ..".....
	defb 002h,002h,002h,002h,002h,000h,000h,000h	; bdd8  ........
	defb 002h,002h,002h,002h,002h,002h,022h,000h	; bde0  ......".
	defb 000h,002h,002h,002h,022h,002h,002h,000h	; bde8  ...."...
	defb 000h,002h,022h,002h,002h,002h,002h,000h	; bdf0  ..".....
	defb 000h,000h,000h,002h,002h,002h,002h,000h	; bdf8  ........
	defb 000h,000h,000h,000h,000h,002h,022h,000h	; be00  ......".
	defb 070h,000h,000h,0a0h,000h,000h,007h,000h	; be08  p.......
	defb 066h,016h,016h,017h,016h,016h,026h,063h	; be10  f.....&c
	defb 0c0h,010h,010h,0d0h,010h,010h,000h,060h	; be18  .......`
	defb 022h,020h,020h,020h,020h,020h,020h,020h	; be20  "       
	defb 000h,000h,000h,000h,000h,000h,000h,060h	; be28  .......`
	defb 002h,002h,002h,002h,002h,002h,022h,020h	; be30  ......" 
	defb 000h,000h,000h,000h,000h,000h,000h,060h	; be38  .......`
	defb 042h,020h,020h,020h,020h,020h,020h,060h	; be40  B      `
	defb 04bh,000h,000h,000h,000h,000h,080h,060h	; be48  K......`
	defb 066h,066h,066h,066h,066h,062h,025h,050h	; be50  fffffb%P
	defb 055h,055h,055h,055h,055h,055h,056h,060h	; be58  UUUUUUV`
	defb 001h,011h,000h,000h,000h,000h,000h,0c2h	; be60  ........
	defb 046h,066h,066h,066h,066h,066h,066h,060h	; be68  Fffffff`
	defb 040h,000h,000h,000h,000h,001h,011h,040h	; be70  @......@
	defb 066h,066h,066h,066h,066h,066h,066h,040h	; be78  fffffff@
	defb 066h,066h,066h,067h,066h,066h,066h,040h	; be80  fffgfff@
	defb 040h,000h,000h,0a0h,000h,001h,011h,040h	; be88  @......@
	defb 042h,004h,020h,040h,066h,066h,066h,060h	; be90  B. @fff`
	defb 042h,022h,022h,000h,066h,066h,066h,060h	; be98  B"".fff`
	defb 040h,000h,000h,000h,000h,000h,000h,000h	; bea0  @.......
	defb 066h,066h,066h,065h,066h,066h,066h,060h	; bea8  fffefff`
	defb 000h,000h,000h,000h,000h,000h,000h,0d2h	; beb0  ........
	defb 042h,022h,022h,022h,022h,022h,022h,020h	; beb8  B"""""" 
	defb 040h,000h,000h,000h,000h,000h,000h,000h	; bec0  @.......
	defb 022h,022h,022h,022h,022h,022h,022h,040h	; bec8  """""""@
	defb 000h,000h,000h,000h,000h,000h,000h,040h	; bed0  .......@
	defb 042h,022h,022h,022h,022h,022h,022h,020h	; bed8  B"""""" 
	defb 040h,000h,000h,000h,000h,000h,000h,000h	; bee0  @.......
	defb 022h,022h,022h,022h,022h,022h,022h,040h	; bee8  """""""@
	defb 0ach,000h,000h,007h,000h,000h,000h,040h	; bef0  .......@
	defb 022h,022h,022h,022h,022h,022h,022h,020h	; bef8  """"""" 
	defb 000h,000h,000h,00ch,000h,000h,000h,004h	; bf00  ........
	defb 064h,066h,066h,066h,066h,066h,064h,060h	; bf08  dfffffd`
	defb 004h,010h,000h,082h,000h,000h,014h,000h	; bf10  ........
	defb 064h,026h,066h,062h,066h,066h,064h,060h	; bf18  d&fbffd`
	defb 004h,010h,000h,002h,000h,000h,014h,000h	; bf20  ........
	defb 064h,066h,066h,062h,066h,066h,064h,060h	; bf28  dffbffd`
	defb 004h,010h,000h,002h,000h,000h,014h,000h	; bf30  ........
	defb 064h,066h,066h,062h,066h,066h,064h,060h	; bf38  dffbffd`
	defb 004h,010h,000h,072h,070h,000h,0d4h,000h	; bf40  ...rp...
	defb 066h,066h,066h,066h,066h,066h,066h,060h	; bf48  fffffff`
	defb 044h,044h,044h,042h,044h,044h,044h,045h	; bf50  DDDBDDDE
	defb 042h,022h,022h,024h,022h,022h,022h,040h	; bf58  B""$"""@
	defb 042h,044h,044h,042h,044h,044h,042h,040h	; bf60  BDDBDDB@
	defb 042h,044h,001h,000h,001h,004h,042h,040h	; bf68  BD....B@
	defb 042h,044h,004h,064h,064h,004h,042h,040h	; bf70  BD.dd.B@
	defb 042h,044h,006h,044h,046h,004h,042h,040h	; bf78  BD.DF.B@
	defb 042h,040h,016h,066h,046h,010h,042h,040h	; bf80  B@.fF.B@
	defb 042h,040h,0a6h,0cdh,046h,0b0h,042h,040h	; bf88  B@..F.B@
	defb 042h,046h,064h,064h,064h,026h,042h,040h	; bf90  BFddd&B@
	defb 000h,077h,03ah,044h,00bh,000h,04dh,080h	; bf98  .w:D..M.

; ----------------------------------------------------------------------
; DATOS resto: 96 bytes que no lee nadie
;   0xbfa0..0xc000  (96 bytes)
DATA_resto:
	defb 042h,041h,001h,0e0h,0f5h,0e1h,044h,000h,00bh,000h,0ffh,077h,0e0h,02eh,03ah,044h	; bfa0  BA....D....w..:D
	defb 001h,0e2h,084h,081h,0f9h,041h,040h,036h,040h,036h,03ah,044h,000h,000h,044h,000h	; bfb0  .....A@6@6:D..D.
	defb 054h,06ch,071h,0efh,020h,031h,000h,001h,039h,06bh,000h,000h,000h,000h,000h,000h	; bfc0  Tlq. 1..9k......
	defb 000h,000h,000h,000h,000h,000h,042h,01bh,0d8h,067h,050h,063h,06eh,040h,000h,000h	; bfd0  ......B..gPcn@..
	defb 035h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ceh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe0  5...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff0  ................
