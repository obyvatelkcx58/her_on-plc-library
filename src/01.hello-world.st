PROGRAM main
VAR
    StartCmd : BOOL;
    TankFull : BOOL;
    AAA     : INT := 0;
    ValveOpen : BOOL;
END_VAR

CASE AAA OF
    0:
        ValveOpen := FALSE;
        IF StartCmd THEN
            AAA := 10;
        END_IF;
    10:
        ValveOpen := TRUE;
        IF TankFull THEN
            AAA := 20;
        END_IF;
    20:
        ValveOpen := FALSE;
        IF NOT StartCmd THEN
            AAA := 0;
        END_IF;
ELSE
    ValveOpen := FALSE;
    AAA := 0;
END_CASE;

END_PROGRAM
