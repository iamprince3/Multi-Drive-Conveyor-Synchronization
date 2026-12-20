// 1. SPEED REFERENCE

rBase := LIMIT(
    0.40,
    GVL_Conveyor.rBaseSpeed,
    0.80
);

GVL_Conveyor.aRef[1] := rBase;
GVL_Conveyor.aRef[2] := rBase * 1.25;
GVL_Conveyor.aRef[3] := rBase * 1.50;


// 2. DRIVE FAULT DETECTION

iDetected := 0;

FOR i := 1 TO 3 DO

    aWatchdog[i](
        IN := GVL_Conveyor.aCmd[i]
        AND
        (ABS(
            GVL_Conveyor.aSpeed[i]
            - GVL_Conveyor.aRef[i]
        ) > 0.15),

        PT := T#2s
    );

    IF aWatchdog[i].Q AND (iDetected = 0) THEN
        iDetected := i;
    END_IF;

END_FOR;


IF (iDetected <> 0)
   AND NOT GVL_Line.xFault
   AND NOT GVL_Line.xEStopSim
   AND NOT GVL_Line.xSimFault THEN

    GVL_Conveyor.iFaultDrive := iDetected;

END_IF;


// 3. RESET CONDITIONS

xCanReset := TRUE;

FOR i := 1 TO 3 DO

    IF GVL_Conveyor.aJam[i]
       OR (GVL_Conveyor.aSpeed[i] > 0.01) THEN

        xCanReset := FALSE;

    END_IF;

END_FOR;


// 4. FAULT MANAGEMENT

fbFault(
    xFaultInput := GVL_Line.xSimFault
                   OR (iDetected <> 0),

    xEStopSim := GVL_Line.xEStopSim,

    xReset := GVL_Line.xReset,

    xCanReset := xCanReset
);

GVL_Line.xFault := fbFault.xFault;
GVL_Line.iFaultCode := fbFault.iFaultCode;

IF NOT GVL_Line.xFault THEN

    GVL_Conveyor.iFaultDrive := 0;

END_IF;


// 5. LADDER PERMISSIVE

fbPermissive();


// 6. FAULT STATE

IF GVL_Line.xFault THEN

    GVL_Line.iState := 90;

ELSIF GVL_Line.iState = 90 THEN

    GVL_Line.iState := 0;

END_IF;


// 7. START AND STOP CONTROL

fbControl(
    xStart := GVL_Line.xStart,

    xStop := GVL_Line.xStop,

    xReset := GVL_Line.xReset,

    xPermit := GVL_Line.xPermit
               AND (GVL_Line.iState <> 45)
               AND (GVL_Line.iState <> 50)
               AND (GVL_Line.iState <> 60)
               AND (GVL_Line.iState <> 70)
);

GVL_Line.xRunRequest := fbControl.xRunRequest;


// 8. NORMAL STOP REQUEST

IF NOT GVL_Line.xRunRequest
   AND NOT GVL_Line.xFault THEN

    IF GVL_Line.iState = 40 THEN

        GVL_Line.iState := 45;

    ELSIF (GVL_Line.iState >= 10)
          AND (GVL_Line.iState <= 30) THEN

        GVL_Line.iState := 70;

    END_IF;

END_IF;


// 9. CONVEYOR STATE MACHINE

CASE GVL_Line.iState OF

    0:

        IF GVL_Line.xRunRequest THEN
            GVL_Line.iState := 10;
        END_IF;


    10:

        IF GVL_Conveyor.aReady[3] THEN
            GVL_Line.iState := 20;
        END_IF;


    20:

        IF GVL_Conveyor.aReady[2] THEN
            GVL_Line.iState := 30;
        END_IF;


    30:

        IF GVL_Conveyor.aReady[1] THEN
            GVL_Line.iState := 40;
        END_IF;


    40:

        // Normal running


    45:

        // Stop feeding and clear existing products

        IF fbFlow.iWIP = 0 THEN
            GVL_Line.iState := 50;
        END_IF;


    50:

        IF GVL_Conveyor.aSpeed[1] < 0.01 THEN
            GVL_Line.iState := 60;
        END_IF;


    60:

        IF GVL_Conveyor.aSpeed[2] < 0.01 THEN
            GVL_Line.iState := 70;
        END_IF;


    70:

        IF (GVL_Conveyor.aSpeed[1] < 0.01)
           AND (GVL_Conveyor.aSpeed[2] < 0.01)
           AND (GVL_Conveyor.aSpeed[3] < 0.01) THEN

            GVL_Line.iState := 0;

        END_IF;


    90:

        // Fault active

ELSE

    GVL_Line.iState := 0;

END_CASE;


// 10. DRIVE COMMANDS

GVL_Conveyor.aCmd[1] :=
    (GVL_Line.iState = 30)
    OR (GVL_Line.iState = 40)
    OR (GVL_Line.iState = 45);


GVL_Conveyor.aCmd[2] :=
    (GVL_Line.iState = 20)
    OR (GVL_Line.iState = 30)
    OR (GVL_Line.iState = 40)
    OR (GVL_Line.iState = 45)
    OR (GVL_Line.iState = 50);


GVL_Conveyor.aCmd[3] :=
    (GVL_Line.iState = 10)
    OR (GVL_Line.iState = 20)
    OR (GVL_Line.iState = 30)
    OR (GVL_Line.iState = 40)
    OR (GVL_Line.iState = 45)
    OR (GVL_Line.iState = 50)
    OR (GVL_Line.iState = 60);


// 11. VIRTUAL DRIVE MODELS

FOR i := 1 TO 3 DO

    aDrive[i](
        xEnable := GVL_Conveyor.aCmd[i],

        xJam := GVL_Conveyor.aJam[i],

        rSetpoint := GVL_Conveyor.aRef[i]
    );

    GVL_Conveyor.aSpeed[i] := aDrive[i].rActual;

    GVL_Conveyor.aReady[i] := aDrive[i].xAtSpeed;

END_FOR;


// 12. RUNNING STATUS

GVL_Line.xRunning :=
    (GVL_Line.iState = 40)
    AND GVL_Conveyor.aReady[1]
    AND GVL_Conveyor.aReady[2]
    AND GVL_Conveyor.aReady[3];


// 13. PRODUCT FLOW

fbFlow(
    xFeed := GVL_Line.xRunning
             AND GVL_Conveyor.xAutoFeed,

    aSpeed := GVL_Conveyor.aSpeed
);