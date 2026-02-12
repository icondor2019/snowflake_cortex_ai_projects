USE ROLE accountadmin;
CREATE DATABASE ai_project;
CREATE schema ai_project_objects;


CREATE OR REPLACE WAREHOUSE ai_project_wh
    WAREHOUSE_SIZE = 'xsmall'
    WAREHOUSE_TYPE = 'standard'
    AUTO_SUSPEND = 60
    AUTO_RESUME = TRUE
    INITIALLY_SUSPENDED = TRUE
COMMENT = 'warehouse for cortex ai testing';

-- To activate cortex code
ALTER ACCOUNT SET CORTEX_ENABLED_CROSS_REGION = 'ANY_REGION';

-- Create role for the user
CREATE ROLE ai_cortex_developer_role;
GRANT ROLE ai_cortex_developer_role TO USER your_user;

-- Grant Cortex AI access
GRANT DATABASE ROLE SNOWFLAKE.CORTEX_USER TO ROLE ai_cortex_developer_role;

-- Grant access to database ai_project
GRANT USAGE ON DATABASE ai_project TO ROLE ai_cortex_developer_role;
GRANT USAGE ON ALL SCHEMAS IN DATABASE ai_project TO ROLE ai_cortex_developer_role;
GRANT SELECT ON ALL TABLES IN DATABASE ai_project TO ROLE ai_cortex_developer_role;
GRANT SELECT ON FUTURE TABLES IN DATABASE ai_project TO ROLE ai_cortex_developer_role;



