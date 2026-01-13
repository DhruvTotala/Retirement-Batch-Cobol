       IDENTIFICATION DIVISION.
       PROGRAM-ID. RETVAL01.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT INFILE ASSIGN TO "../data/retirement_input.dat"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT VALIDFILE ASSIGN TO "../data/valid_records.dat"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT ERRFILE ASSIGN TO "../data/error_records.dat"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.

       FD  INFILE.
       01  IN-REC               PIC X(69).

       FD  VALIDFILE.
       01  OUT-VALID-REC        PIC X(69).

       FD  ERRFILE.
       01  OUT-ERR-REC          PIC X(69).

       WORKING-STORAGE SECTION.
       01  WS-EOF               PIC X VALUE 'N'.
       01  WS-ERROR             PIC X VALUE 'N'.

       01  WS-EMP-ID            PIC X(10).
       01  WS-EMP-NAME-FLD      PIC X(29).
       01  WS-DOB               PIC X(8).
       01  WS-PLAN              PIC X(2).
       01  WS-CONTRIB-X         PIC X(10).
       01  WS-BALANCE-X-FLD     PIC X(10).

       01  WS-CONTRIB           PIC S9(9)V99.
       01  WS-BALANCE           PIC S9(11)V99.

       PROCEDURE DIVISION.
       MAIN-PARA.
           OPEN INPUT INFILE
                OUTPUT VALIDFILE ERRFILE

           PERFORM UNTIL WS-EOF = 'Y'
               READ INFILE
                   AT END
                       MOVE 'Y' TO WS-EOF
                   NOT AT END
                       PERFORM PROCESS-RECORD
               END-READ
           END-PERFORM

           CLOSE INFILE VALIDFILE ERRFILE
           STOP RUN.

       PROCESS-RECORD.
           MOVE 'N' TO WS-ERROR

           MOVE IN-REC(1:10)   TO WS-EMP-ID
           MOVE IN-REC(11:29)  TO WS-EMP-NAME-FLD
           MOVE IN-REC(40:8)   TO WS-DOB
           MOVE IN-REC(48:2)   TO WS-PLAN
           MOVE IN-REC(50:10)  TO WS-CONTRIB-X
           MOVE IN-REC(60:10)  TO WS-BALANCE-X-FLD

           IF WS-PLAN NOT = 'DC'
              AND WS-PLAN NOT = 'DB'
               MOVE 'Y' TO WS-ERROR
           END-IF

           COMPUTE WS-CONTRIB = FUNCTION NUMVAL(WS-CONTRIB-X)
           COMPUTE WS-BALANCE = FUNCTION NUMVAL(WS-BALANCE-X-FLD)

           IF WS-CONTRIB <= 0
               MOVE 'Y' TO WS-ERROR
           END-IF

           IF WS-ERROR = 'N'
               WRITE OUT-VALID-REC FROM IN-REC
           ELSE
               WRITE OUT-ERR-REC FROM IN-REC
           END-IF.
