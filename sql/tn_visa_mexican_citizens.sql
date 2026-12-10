-- Stash customers holding a TN visa who are Mexican citizens.
--
-- Warehouse: Redshift. Customer data lives in source_pg_main.
--
-- NOTE: The visa and citizenship columns below are not referenced anywhere in
-- this repo. They are assumed to live on source_pg_main.user_profiles as
-- `visa_type` and `citizenship_country`. Confirm the actual column names and
-- value formats in the warehouse before running.

SELECT DISTINCT
    users.id AS user_id,
    users.apex_atlas_account_id AS atlas_account_id,
    UPPER(TRIM(profiles.visa_type)) AS visa_type,
    UPPER(TRIM(profiles.citizenship_country)) AS citizenship_country
FROM source_pg_main.users AS users
INNER JOIN source_pg_main.user_profiles AS profiles
    ON profiles.user_id = users.id
WHERE UPPER(TRIM(profiles.visa_type)) = 'TN'
    AND UPPER(TRIM(profiles.citizenship_country)) IN ('MX', 'MEX', 'MEXICO')
ORDER BY user_id;
