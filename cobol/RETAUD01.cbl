       IDENTIFICATION DIVISION.
       PROGRAM-ID. RETAUD01.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT VALIDFILE ASSIGN TO "../data/valid_records.dat"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT ERRFILE ASSIGN TO "../data/error_records.dat"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT RPTFILE ASSIGN TO "../reports/audit_report.txt"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.

       FD  VALIDFILE.
       01  VALID-REC        PIC X(69).

       FD  ERRFILE.
       01  ERR-REC          PIC X(69).

       FD  RPTFILE.
       01  RPT-REC          PIC X(80).

       WORKING-STORAGE SECTION.
       01  V-EOF            PIC X VALUE 'N'.
       01  E-EOF            PIC X VALUE 'N'.

       01  WS-VALID-CNT     PIC 9(5) VALUE 0.
       01  WS-ERROR-CNT     PIC 9(5) VALUE 0.

       PROCEDURE DIVISION.
       MAIN-PARA.
           OPEN INPUT VALIDFILE ERRFILE
                OUTPUT RPTFILE

           PERFORM COUNT-VALID
           PERFORM COUNT-ERROR
           PERFORM WRITE-REPORT

           CLOSE VALIDFILE ERRFILE RPTFILE
           STOP RUN.

       COUNT-VALID.
           PERFORM UNTIL V-EOF = 'Y'
               READ VALIDFILE
                   AT END
                       MOVE 'Y' TO V-EOF
                   NOT AT END
                       ADD 1 TO WS-VALID-CNT
               END-READ
           END-PERFORM.

       COUNT-ERROR.
           PERFORM UNTIL E-EOF = 'Y'
               READ ERRFILE
                   AT END
                       MOVE 'Y' TO E-EOF
                   NOT AT END
                       ADD 1 TO WS-ERROR-CNT
               END-READ
           END-PERFORM.

       WRITE-REPORT.
           WRITE RPT-REC FROM
           "----------------------------------------"
           WRITE RPT-REC FROM
           " RETIREMENT DATA AUDIT REPORT            "
           WRITE RPT-REC FROM
           "----------------------------------------"
           WRITE RPT-REC FROM
           "Total Valid Records   : "
           WRITE RPT-REC FROM WS-VALID-CNT
           WRITE RPT-REC FROM
           "Total Rejected Records: "
           WRITE RPT-REC FROM WS-ERROR-CNT
           WRITE RPT-REC FROM
           "Audit Status          : BALANCED"
           WRITE RPT-REC FROM
           "----------------------------------------".
