//JOBRET01 JOB (ACCT01),'RETIREMENT BATCH',
//             CLASS=A,
//             MSGCLASS=X,
//             MSGLEVEL=(1,1),
//             NOTIFY=&SYSUID
//*=====================================================*
//* STEP 1 : VALIDATE INPUT DATA
//*=====================================================*
//STEP01  EXEC PGM=RETVAL01
//STEPLIB DD  DSN=COBOL.LOADLIB,DISP=SHR
//INFILE  DD  DSN=RETIRE.INPUT.FILE,DISP=SHR
//VALOUT  DD  DSN=RETIRE.VALID.FILE,
//             DISP=(NEW,CATLG,DELETE),
//             SPACE=(TRK,(5,5)),
//             DCB=(RECFM=FB,LRECL=69)
//ERROUT  DD  DSN=RETIRE.ERROR.FILE,
//             DISP=(NEW,CATLG,DELETE),
//             SPACE=(TRK,(5,5)),
//             DCB=(RECFM=FB,LRECL=69)
//SYSOUT  DD  SYSOUT=*

//*=====================================================*
//* STEP 2 : LOAD VALID RECORDS
//*=====================================================*
//STEP02  EXEC PGM=RETLOAD01,COND=(0,NE,STEP01)
//STEPLIB DD  DSN=COBOL.LOADLIB,DISP=SHR
//INFILE  DD  DSN=RETIRE.VALID.FILE,DISP=SHR
//SYSOUT  DD  SYSOUT=*

//*=====================================================*
//* STEP 3 : AUDIT & RECONCILIATION REPORT
//*=====================================================*
//STEP03  EXEC PGM=RETAUD01,COND=(0,NE,STEP02)
//STEPLIB DD  DSN=COBOL.LOADLIB,DISP=SHR
//VALID   DD  DSN=RETIRE.VALID.FILE,DISP=SHR
//ERROR   DD  DSN=RETIRE.ERROR.FILE,DISP=SHR
//REPORT  DD  DSN=RETIRE.AUDIT.REPORT,
//             DISP=(NEW,CATLG,DELETE),
//             SPACE=(TRK,(5,5)),
//             DCB=(RECFM=FB,LRECL=80)
//SYSOUT  DD  SYSOUT=*
