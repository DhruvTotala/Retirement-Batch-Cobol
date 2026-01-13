# Retirement Account Data Conversion & Audit System

## Overview
This project simulates an enterprise mainframe batch application for processing retirement account data. It validates legacy fixed-width input files, loads clean records into DB2 tables, captures rejected records, and generates audit and reconciliation reports.

## Technology Stack
- COBOL (Batch Processing)
- DB2 SQL
- JCL (Job Control Language)
- Fixed-width File Handling
- GnuCOBOL (Local Execution)

## Batch Job Flow
1. **RETVAL01** – Validates input data and separates valid and error records
2. **RETLOAD01** – Loads validated records (DB2 simulation)
3. **RETAUD01** – Generates audit and reconciliation report

## JCL Flow
The batch is controlled using a multi-step JCL job with conditional execution to prevent downstream failures.

## Reports Generated
- Load Summary Report
- Audit & Reconciliation Report
- Rejection Report

## Domain
Workplace Investing / Retirement Services

## Author
Dhruv Totala
