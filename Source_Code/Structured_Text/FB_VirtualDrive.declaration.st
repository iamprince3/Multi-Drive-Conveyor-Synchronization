FUNCTION_BLOCK FB_VirtualDrive

VAR_INPUT
    xEnable   : BOOL;
    xJam      : BOOL;
    rSetpoint : REAL;
END_VAR

VAR_OUTPUT
    rActual   : REAL;
    xAtSpeed  : BOOL;
END_VAR

VAR
    rTarget   : REAL;
    rStep     : REAL := 0.10;
END_VAR