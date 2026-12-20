// Determine target speed

IF xEnable AND NOT xJam THEN
    rTarget := rSetpoint;
ELSE
    rTarget := 0.0;
END_IF;


// Simulate motor speed

IF xJam THEN

    rActual := 0.0;

ELSIF rActual < rTarget THEN

    rActual := MIN(rActual + rStep, rTarget);

ELSIF rActual > rTarget THEN

    rActual := MAX(rActual - rStep, rTarget);

END_IF;


// Speed confirmation

xAtSpeed := xEnable
            AND NOT xJam
            AND (ABS(rActual - rTarget) <= 0.02);