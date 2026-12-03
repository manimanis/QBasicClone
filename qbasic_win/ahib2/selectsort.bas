10 CLS
20 INPUT "How many numbers do you want to organize?"; X
30 DIM N(X)
40 FOR L = 1 TO X
50 PRINT "Number "; L; ": ";
60 INPUT N(L)
70 NEXT L
80 FOR L = 1 TO X - 1
90 FOR M = L + 1 TO X
100 IF N(L) > N(M) THEN SWAP N(L), N(M)
110 NEXT M
120 NEXT L
130 FOR L = 1 TO X
140 PRINT N(L)
150 NEXT L
160 END