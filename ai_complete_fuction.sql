use role accountadmin;
use warehouse snowflake_learning_wh;
use database dbt_project;

ALTER ACCOUNT SET CORTEX_ENABLED_CROSS_REGION = 'AWS_US';
-- ====== AI_COMPLETE EXAMPLE ========

SELECT 
uuid,
descripcion,
energia_kcal,
AI_COMPLETE(
    model => 'deepseek-r1',
    model_parameters => {
        'temperature': 0.85,
        'max_tokens': 1500
    },
    prompt => 
    CONCAT('escribe una recomendacion en base al balance de alimentos de la comida presente : <meal>', descripcion, '</meal>', ' Considera que puede ser alta, media, baja en calorias sonsiderando el número de energia_kcal <energia_kcal>',
    energia_kcal, '</energia_kcal>')
    , show_details => False
)
from prod_modeled.stg_supabase_meals
where created_at >= '2025-12-07'
limit 3
;
;
