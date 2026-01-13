-- =====================================================
-- Retirement Account Master Table
-- =====================================================
CREATE TABLE RETIREMENT_ACCOUNT (
    EMP_ID        CHAR(10)     NOT NULL,
    EMP_NAME      VARCHAR(40),
    DOB           DATE,
    PLAN_TYPE     CHAR(2),
    CONTRIB_AMT   DECIMAL(11,2),
    BALANCE_AMT   DECIMAL(13,2),
    LOAD_DATE     DATE,
    PRIMARY KEY (EMP_ID)
);

-- =====================================================
-- Rejected Records Table
-- =====================================================
CREATE TABLE RETIREMENT_REJECTS (
    EMP_ID        CHAR(10),
    RAW_RECORD    VARCHAR(100),
    ERROR_REASON  VARCHAR(50),
    REJECT_DATE   DATE
);
