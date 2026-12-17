/*
-- =============================================
DDL Script: Create Bronze Tables
Purpose: This script creates tables in the 'bronze' schema, 
dropping existing tables if they already exist.
-- =============================================
*/
-- 1. Customer Information
CREATE TABLE bronze.crm_cust_info (
    cst_id              INT,
    cst_key             NVARCHAR(50),
    cst_firstname       NVARCHAR(100),
    cst_lastname        NVARCHAR(100),
    cst_marital_status  NVARCHAR(10),
    cst_gndr            NVARCHAR(10),
    cst_create_date     DATE
);
GO

-- 2. Product Information
CREATE TABLE bronze.crm_prd_info (
    prd_id        INT,
    prd_key       NVARCHAR(50),
    prd_nm        NVARCHAR(200),
    prd_cost      DECIMAL(18,2),
    prd_line      NVARCHAR(10),
    prd_start_dt  DATE,
    prd_end_dt    DATE
);
GO

-- 3. Sales Details
CREATE TABLE bronze.crm_sales_details (
    sls_ord_num   NVARCHAR(50),
    sls_prd_key   NVARCHAR(50),
    sls_cust_id   INT,
    sls_order_dt  INT,
    sls_ship_dt   INT,
    sls_due_dt    INT,
    sls_sales     DECIMAL(18,2),
    sls_quantity  INT,
    sls_price     DECIMAL(18,2)
);
GO

-- =============================================
-- ERP Tables
-- =============================================

-- 4. Customer Demographics
CREATE TABLE bronze.erp_CUST_AZ12 (
    CID    NVARCHAR(50),
    BDATE  DATE,
    GEN    NVARCHAR(20)
);
GO

-- 5. Customer Locations
CREATE TABLE bronze.erp_LOC_A101 (
    CID    NVARCHAR(50),
    CNTRY  NVARCHAR(100)
);
GO

-- 6. Product Categories
CREATE TABLE bronze.erp_PX_CAT_G1V2 (
    ID           NVARCHAR(50),
    CAT          NVARCHAR(100),
    SUBCAT       NVARCHAR(100),
    MAINTENANCE  NVARCHAR(10)
);
GO
