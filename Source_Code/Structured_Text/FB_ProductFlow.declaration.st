FUNCTION_BLOCK FB_ProductFlow

VAR_INPUT
    xFeed : BOOL;
    aSpeed : ARRAY[1..3] OF REAL;
END_VAR

VAR_OUTPUT
    aActive : ARRAY[1..4] OF BOOL;
    aPosition : ARRAY[1..4] OF REAL;
    aID : ARRAY[1..4] OF UDINT;

    // HMI animation
    aPixelX : ARRAY[1..4] OF DINT;
    aHide : ARRAY[1..4] OF BOOL;

    // Virtual sensors
    aSensor : ARRAY[1..4] OF BOOL;

    // Production statistics
    udiEntered : UDINT;
    udiCompleted : UDINT;
    udiLastExit : UDINT;
    iWIP : INT;

    xTrackingError : BOOL;
END_VAR

VAR
    tFeed : TON;

    i : INT;
    j : INT;
    iZone : INT;
    iFree : INT;

    rCandidate : REAL;
    aNext : ARRAY[1..4] OF REAL;

    xEntryClear : BOOL;

    aSensorPos : ARRAY[1..4] OF REAL :=
        [0.15, 3.0, 6.0, 8.8];

    // FIFO buffer
    aQueue : ARRAY[1..4] OF UDINT;
    iHead : INT := 1;
    iTail : INT := 1;
    iCount : INT := 0;
END_VAR