PROGRAM PLC_PRG

VAR

    fbPermissive : PRG_Permissive;
    fbFault      : FB_FaultLatch;
    fbControl    : FB_StartStop;
    fbFlow       : FB_ProductFlow;

    aDrive       : ARRAY[1..3] OF FB_VirtualDrive;
    aWatchdog    : ARRAY[1..3] OF TON;

    i            : INT;
    iDetected    : INT;
    xCanReset    : BOOL;
    rBase        : REAL;

END_VAR