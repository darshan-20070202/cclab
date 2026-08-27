# Experiment 2: Pseudocode

```text
BEGIN CCompilerExecutionInVM

    // Phase 1: Environment Preparation
    FUNCTION InstallToolchain()
        EXECUTE_COMMAND("tce-load -wi compiletc")
        ASSERT_PACKAGE_LOADED("gcc")
    END FUNCTION

    // Phase 2: Leap Year Logic
    FUNCTION CheckLeapYear(year: INTEGER) RETURNS STRING
        IF (year MOD 4 == 0) THEN
            IF (year MOD 100 == 0) THEN
                IF (year MOD 400 == 0) THEN
                    RETURN (year + " is a Leap Year")
                ELSE
                    RETURN (year + " is not a Leap Year")
                END IF
            ELSE
                RETURN (year + " is a Leap Year")
            END IF
        ELSE
            RETURN (year + " is not a Leap Year")
        END IF
    END FUNCTION

    // Phase 3: Main Routine
    CALL InstallToolchain()
    year <- READ_USER_INPUT("Enter the Year: ")
    result <- CheckLeapYear(year)
    PRINT result

END CCompilerExecutionInVM
```
