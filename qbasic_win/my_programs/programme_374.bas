' ========================================================
' programme_374.bas
' Créé dans QBasic Studio
' ========================================================

SCREEN 0, 0, 0, 0 ' Ekranı hazırla
RANDOMIZE TIMER
' --- ANA EKRAN ÇİZİMİ ---
GOSUB AnaEkranCiz
secim = 1: eskiSecim = 1
DO
    ' Ok karakterini güncelle
    COLOR 0, 3: LOCATE 11 + eskiSecim, 29: PRINT " "
    COLOR 0, 3: LOCATE 11 + secim, 29: PRINT CHR$(16)
    eskiSecim = secim

    DO
        tus$ = INKEY$
    LOOP WHILE tus$ = ""

    IF tus$ = CHR$(0) + "H" THEN
        secim = secim - 1: IF secim < 1 THEN secim = 3
    ELSEIF tus$ = CHR$(0) + "P" THEN
        secim = secim + 1: IF secim > 3 THEN secim = 1
    ELSEIF tus$ = CHR$(13) THEN
        IF secim = 2 THEN
            PCOPY 0, 1 ' Görünür sayfayı (0), yedek sayfaya (1) kopyala
            GOSUB SetupPenceresi ' Pop-up'ı çiz ve işlemleri yap
            PCOPY 1, 0 ' Yedek sayfayı (1), tekrar görünür sayfaya (0) yükle
        ELSEIF secim = 3 THEN
            END
        END IF
    END IF
LOOP UNTIL tus$ = CHR$(27)
END

' --- ALT PROGRAMLAR ---
SetupPenceresi:
' Pop-up Penceresi
COLOR 0, 0: FOR i = 11 TO 17: LOCATE i, 37: PRINT SPACE$(25): NEXT i
COLOR 0, 7: FOR i = 10 TO 16: LOCATE i, 35: PRINT SPACE$(25): NEXT i
LOCATE 10, 35: COLOR 15, 8: PRINT "      Setup Menu       "
COLOR 0, 7
LOCATE 12, 37: PRINT "A. Printer Settings"
LOCATE 13, 37: PRINT "B. Screen Colors"
LOCATE 14, 37: PRINT "C. Back to Menu (ESC)"
' Pop-up içinde bir tuş beklet
BEEP ' Pencere açılış sesi
DO
    t$ = INKEY$
LOOP WHILE t$ = ""
RETURN 'The rest of the code is in the comments.

'The rest of the code..
AnaEkranCiz:
COLOR 7, 1: CLS
FOR i = 1 TO 80: LOCATE INT(RND * 24) + 1, INT(RND * 80) + 1: PRINT "*": NEXT i
    COLOR 0, 0: FOR i = 9 TO 17: LOCATE i, 27: PRINT SPACE$(30): NEXT i
    COLOR 0, 3: FOR i = 8 TO 16: LOCATE i, 25: PRINT SPACE$(30): NEXT i
    LOCATE 8, 25: COLOR 15, 4: PRINT " Professional Write "
    LOCATE 9, 25: COLOR 0, 3: PRINT " Main Menu "
    LOCATE 10, 25: PRINT STRING$(30, 196)
    LOCATE 12, 32: PRINT "1. Create/Edit"
    LOCATE 13, 32: PRINT "2. Setup"
    LOCATE 14, 32: PRINT "E. Exit"
    COLOR 11, 1: LOCATE 25, 1: PRINT " Ctrl F1-Help Menu"; SPACE$(45); "F1-Help";
    RETURN