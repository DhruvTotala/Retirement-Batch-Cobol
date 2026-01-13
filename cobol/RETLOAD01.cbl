       IDENTIFICATION DIVISION.
       PROGRAM-ID. RETLOAD01.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT VALIDFILE ASSIGN TO "../data/valid_records.dat"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.

       FD  VALIDFILE.
       01  VALID-REC.
           05 EMP-ID        PIC X(10).
           05 EMP-NAME      PIC X(30).
           05 DOB           PIC X(8).
           05 PLAN-TYPE     PIC X(2).
           05 CONTRIB-AMT   PIC S9(7)V99.
           05 BALANCE       PIC S9(9)V99.

       WORKING-STORAGE SECTION.
       01 WS-EOF PIC X VALUE 'N'.
       01 WS-COUNT PIC 9(5) VALUE 0.

       PROCEDURE DIVISION.
       MAIN-PARA.
           OPEN INPUT VALIDFILE

           PERFORM UNTIL WS-EOF = 'Y'
               READ VALIDFILE
                   AT END
                       MOVE 'Y' TO WS-EOF
                   NOT AT END
                       ADD 1 TO WS-COUNT
               END-READ
           END-PERFORM

           DISPLAY "RECORDS LOADED: " WS-COUNT

           CLOSE VALIDFILE
           STOP RUN.
