VAR_GLOBAL

    // Operator speed reference (m/s)
    rBaseSpeed : REAL := 0.60;

    // Conveyor command signals
    aCmd : ARRAY[1..3] OF BOOL;

    // Artificial jam inputs
    aJam : ARRAY[1..3] OF BOOL;

    // Reference and actual speeds
    aRef : ARRAY[1..3] OF REAL;
    aSpeed : ARRAY[1..3] OF REAL;

    // Drive ready feedback
    aReady : ARRAY[1..3] OF BOOL;

    // Fault diagnostics
    iFaultDrive : INT := 0;
xAutoFeed : BOOL := TRUE;
END_VAR