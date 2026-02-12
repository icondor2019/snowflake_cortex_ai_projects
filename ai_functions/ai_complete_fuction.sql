use role ai_cortex_developer_role;
use warehouse ai_project_wh;
use database ai_project;

-- ====== AI_COMPLETE EXAMPLE ========

SELECT 
uuid,
descripcion,
energia_kcal,
AI_COMPLETE(
    model => 'llama3.1-70b',
    model_parameters => {
        'temperature': 0.85},
    prompt => 
    CONCAT('escribe una única recomendacion nutricional y concisa para mejorar en esa comida para que sea mas balanceada, en base a los aliementos y cantidades especificados en meal: <meal>', descripcion, '</meal>', ' Considera que puede ser alta, media, baja en calorias considerando el número de energia_kcal <energia_kcal>',
    energia_kcal, '</energia_kcal>', ' La repuesta debe ser corta y  directa. No mas de 50 palabras')
    , show_details => False
    ,response_format => {
            'type': 'json',
            'schema': {
                'type': 'object',
                'properties': {
                    'answer': {'type': 'string'}
                }
            }
        }
) as ai_recomendation
from ai_project.airbyte.meals
where created_at >= '2025-12-07'
limit 3
;
