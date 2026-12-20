// ======================================
// 1. Calculate product movement
// ======================================

FOR i := 1 TO 4 DO

    aNext[i] := aPosition[i];

    IF aActive[i] THEN

        IF aPosition[i] < 3.0 THEN
            iZone := 1;

        ELSIF aPosition[i] < 6.0 THEN
            iZone := 2;

        ELSE
            iZone := 3;
        END_IF;


        rCandidate := aPosition[i]
                      + aSpeed[iZone] * 0.1;


        // Prevent transfer to a stopped conveyor

        IF (iZone = 1)
           AND (aSpeed[2] < 0.01) THEN

            rCandidate := MIN(rCandidate, 2.99);

        ELSIF (iZone = 2)
              AND (aSpeed[3] < 0.01) THEN

            rCandidate := MIN(rCandidate, 5.99);

        END_IF;


        // Maintain minimum product spacing

        FOR j := 1 TO 4 DO

            IF aActive[j]
               AND (aPosition[j] > aPosition[i]) THEN

                rCandidate := MIN(
                    rCandidate,
                    aPosition[j] - 0.40
                );

            END_IF;

        END_FOR;

        aNext[i] := MAX(
            aPosition[i],
            rCandidate
        );

    END_IF;

END_FOR;


// ======================================
// 2. Update positions and detect exit
// ======================================

FOR i := 1 TO 4 DO

    IF aActive[i] THEN

        aPosition[i] := aNext[i];

        IF aPosition[i] >= 9.0 THEN

            // Verify expected FIFO product ID

            IF iCount > 0 THEN

                IF aQueue[iHead] <> aID[i] THEN
                    xTrackingError := TRUE;
                END_IF;

                iHead := iHead + 1;

                IF iHead > 4 THEN
                    iHead := 1;
                END_IF;

                iCount := iCount - 1;

            ELSE
                xTrackingError := TRUE;
            END_IF;


            udiLastExit := aID[i];

            udiCompleted := udiCompleted + 1;

            aActive[i] := FALSE;

        END_IF;

    END_IF;

END_FOR;


// ======================================
// 3. Automatic feeding timer
// ======================================

tFeed(
    IN := xFeed AND NOT tFeed.Q,
    PT := T#2s
);


// ======================================
// 4. Find available product slot
// ======================================

iFree := 0;
xEntryClear := TRUE;

FOR i := 1 TO 4 DO

    IF NOT aActive[i]
       AND (iFree = 0) THEN

        iFree := i;

    END_IF;

    IF aActive[i]
       AND (aPosition[i] < 0.40) THEN

        xEntryClear := FALSE;

    END_IF;

END_FOR;


// ======================================
// 5. Insert new product and FIFO ID
// ======================================

IF tFeed.Q
   AND (iFree > 0)
   AND xEntryClear THEN

    IF iCount < 4 THEN

        udiEntered := udiEntered + 1;

        aActive[iFree] := TRUE;

        aPosition[iFree] := 0.0;

        aID[iFree] := udiEntered;

        aQueue[iTail] := aID[iFree];

        iTail := iTail + 1;

        IF iTail > 4 THEN
            iTail := 1;
        END_IF;

        iCount := iCount + 1;

    ELSE

        xTrackingError := TRUE;

    END_IF;

END_IF;


// ======================================
// 6. Sensors and HMI animation
// ======================================

iWIP := 0;

FOR j := 1 TO 4 DO
    aSensor[j] := FALSE;
END_FOR;


FOR i := 1 TO 4 DO

    aHide[i] := NOT aActive[i];

    aPixelX[i] :=
        REAL_TO_DINT(aPosition[i] * 130.0);

    IF aActive[i] THEN

        iWIP := iWIP + 1;

        FOR j := 1 TO 4 DO

            IF ABS(
                aPosition[i] - aSensorPos[j]
            ) <= 0.15 THEN

                aSensor[j] := TRUE;

            END_IF;

        END_FOR;

    END_IF;

END_FOR;


// ======================================
// 7. FIFO consistency verification
// ======================================

IF iWIP <> iCount THEN

    xTrackingError := TRUE;

END_IF;