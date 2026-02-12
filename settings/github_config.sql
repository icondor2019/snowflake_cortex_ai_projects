USE ROLE accountadmin;
USE warehouse ai_project_wh;
USE DATABASE ai_project;
USE SCHEMA public;


-- Create credentials
CREATE OR REPLACE API INTEGRATION github_integration
  API_PROVIDER = git_https_api
  API_ALLOWED_PREFIXES = ('https://github.com/your_account')
  API_USER_AUTHENTICATION = (TYPE = snowflake_github_app)
  ENABLED = TRUE
  ;

  -- Grant access to API integration
GRANT USAGE ON INTEGRATION github_icondor2019 TO ROLE ai_cortex_developer_role;
