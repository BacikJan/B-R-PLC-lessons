
PROGRAM _CYCLIC
	
	CASE semafor.STAV OF
		
		STAV_CERVENA:
			
			// Funkcna cast
			semafor.LED_CERVENA := TRUE;
			semafor.LED_ORANZOVA := FALSE;
			semafor.LED_ZELENA := FALSE;
		
			// Cakananie na prechodovu podmienku
			semafor.CASOVAC(IN := TRUE, PT := T#6s);
			IF semafor.CASOVAC.Q = TRUE THEN
				// Reset casovaca
				semafor.CASOVAC(IN := FALSE, PT := T#6s);
				// Zmena stavu
				semafor.STAV := STAV_CERVENA_ORANZOVA;
			END_IF
		
		STAV_CERVENA_ORANZOVA:
			
			// Funkcna cast
			semafor.LED_CERVENA := TRUE;
			semafor.LED_ORANZOVA := TRUE;
			semafor.LED_ZELENA := FALSE;
		
			// Cakananie na prechodovu podmienku
			semafor.CASOVAC(IN := TRUE, PT := T#2s);
			IF semafor.CASOVAC.Q = TRUE THEN
				// Reset casovaca
				semafor.CASOVAC(IN := FALSE, PT := T#2s);
				// Zmena stavu
				semafor.STAV := STAV_ZELENA;
			END_IF
		
		STAV_ZELENA:
			
			// Funkcna cast
			semafor.LED_CERVENA := FALSE;
			semafor.LED_ORANZOVA := FALSE;
			semafor.LED_ZELENA := TRUE;
		
			// Cakananie na prechodovu podmienku
			semafor.CASOVAC(IN := TRUE, PT := T#6s);
			IF semafor.CASOVAC.Q = TRUE THEN
				// Reset casovaca
				semafor.CASOVAC(IN := FALSE, PT := T#6s);
				// Zmena stavu
				semafor.STAV := STAV_ORANZOVA;
			END_IF
		
		STAV_ORANZOVA:
		
			// Funkcna cast
			semafor.LED_CERVENA := FALSE;
			semafor.LED_ORANZOVA := TRUE;
			semafor.LED_ZELENA := FALSE;
		
			// Cakananie na prechodovu podmienku
			semafor.CASOVAC(IN := TRUE, PT := T#2s);
			IF semafor.CASOVAC.Q = TRUE THEN
				// Reset casovaca
				semafor.CASOVAC(IN := FALSE, PT := T#2s);
				// Zmena stavu
				semafor.STAV := STAV_CERVENA;
			END_IF
		
	END_CASE;
	 
END_PROGRAM
