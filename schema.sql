-- ============================================================
--  SDO CITY OF KORONADAL — Leave Management System
--  DATABASE SCHEMA
-- ============================================================

-- 1. Users / Admin Configuration Table
CREATE TABLE admin_config (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    login_id     VARCHAR(100)  NOT NULL UNIQUE,  -- apID / apEncID
    password     VARCHAR(255)  NOT NULL,          -- apPw / apEncPw
    name         VARCHAR(150)  NOT NULL,          -- apName / apEncName
    role         ENUM('admin','encoder') NOT NULL DEFAULT 'encoder'
);

-- 2. Personnel Table
CREATE TABLE personnel (
    employee_id      VARCHAR(50)  PRIMARY KEY,    -- rID
    email            VARCHAR(150),                -- rEmail
    password         VARCHAR(255),                -- rPw
    surname          VARCHAR(100),                -- rSur
    given            VARCHAR(100),                -- rGiv
    suffix           VARCHAR(20),                 -- rSuf
    maternal         VARCHAR(100),                -- rMat
    sex              VARCHAR(10),                 -- rSex
    civil            VARCHAR(20),                 -- rCiv
    dob              DATE,                        -- rDOB
    pob              VARCHAR(150),                -- rPOB
    addr             TEXT,                        -- rAdd
    spouse           VARCHAR(150),                -- rSpo
    edu              TEXT,                        -- rEdu
    elig             VARCHAR(255),                -- rElig
    rating           VARCHAR(50),                 -- rRat
    tin              VARCHAR(30),                 -- rTin
    pexam            VARCHAR(150),                -- rPEx
    dexam            DATE,                        -- rDEx
    appt             DATE,                        -- rApp
    status           ENUM('Teaching','Non-Teaching') NOT NULL DEFAULT 'Teaching', -- rStat
    pos              VARCHAR(150),                -- rPos
    school           VARCHAR(255),                -- rSch
    last_edited_at   DATETIME
    account_status	ENUM('Active','Inactive')

);

-- 3. Leave Records Table
CREATE TABLE leave_records (
    record_id        INT AUTO_INCREMENT PRIMARY KEY,
    employee_id      VARCHAR(50)   NOT NULL,      -- FK → personnel
    sort_order       INT           DEFAULT 0,
    so               VARCHAR(100),                -- nSO  / tSO
    prd              VARCHAR(100),                -- nPrd / tPrd
    from_date        DATE,                        -- nFr  / tFr
    to_date          DATE,                        -- nTo  / tTo
    spec             VARCHAR(200),
    action           VARCHAR(255),                -- nAct / tAct (includes actNote)
    force_amount     DECIMAL(10,3) DEFAULT 0,     -- nForce / tForce

    -- Era / conversion marker
    is_conversion    TINYINT(1)    DEFAULT 0,
    from_status      VARCHAR(50),
    to_status        VARCHAR(50),
    conversion_date  DATE,
     setA_earned      DECIMAL(10,3) DEFAULT 0,
    setA_abs_wp      DECIMAL(10,3) DEFAULT 0,
    setA_balance     DECIMAL(10,3) DEFAULT 0,
    setA_wop         DECIMAL(10,3) DEFAULT 0,
    setB_earned      DECIMAL(10,3) DEFAULT 0,
    setB_abs_wp      DECIMAL(10,3) DEFAULT 0,
    setB_balance     DECIMAL(10,3) DEFAULT 0,
    setB_wop         DECIMAL(10,3) DEFAULT 0,
    FOREIGN KEY (employee_id) REFERENCES personnel(employee_id) ON DELETE CASCADE
);

-- 5. Conversion Log Table
CREATE TABLE conversion_log (
    log_id           INT AUTO_INCREMENT PRIMARY KEY,
    employee_id      VARCHAR(50)   NOT NULL,      -- FK → personnel
    from_status      VARCHAR(50)   NOT NULL,
    to_status        VARCHAR(50)   NOT NULL,
    conversion_date  DATE          NOT NULL,
    pos              VARCHAR(150),

    FOREIGN KEY (employee_id) REFERENCES personnel(employee_id) ON DELETE CASCADE
);


INSERT INTO admin_config (login_id, password, name, role) 
VALUES ('admin@deped.gov.ph', 'admin123', 'Administrator', 'admin');