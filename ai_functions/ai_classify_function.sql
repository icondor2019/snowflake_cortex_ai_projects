use role ai_cortex_developer_role;
use warehouse ai_project_wh;
use database ai_project;
use schema ai_project_objects;

-- ====== TEXT AI_CLASSIFY EXAMPLE ========
-- I use a CTE to store the categories. Tried to use a varible, but there is a 256 byte limit
WITH categories AS (
    SELECT PARSE_JSON('[
        {"label": "cereales", "description": "productos derivados de granos como arroz, avena, trigo, maíz procesado"},
        {"label": "carnes y embutidos", "description": "proteínas animales como res, cerdo, pollo, jamón, salchichas"},
        {"label": "frutas", "description": "frutas frescas, congeladas o en conserva"},
        {"label": "azúcares", "description": "endulzantes, miel, panela, azúcar refinada, jarabes"},
        {"label": "vegetales", "description": "verduras y hortalizas frescas o procesadas"},
        {"label": "lácteos", "description": "leche, queso, yogurt, crema y derivados"},
        {"label": "grasas y frutos secos", "description": "aceites, mantequilla, nueces, almendras, maní"},
        {"label": "pescados y mariscos", "description": "productos del mar como pescado, camarón, atún"},
        {"label": "granos", "description": "legumbres como frijoles, lentejas, garbanzos, arvejas"},
        {"label": "snacks", "description": "botanas, galletas, papas fritas, palomitas"},
        {"label": "líquidos", "description": "bebidas, jugos, refrescos, agua, café, té"},
        {"label": "tubérculos", "description": "papa, yuca, camote, ñame"},
        {"label": "plátanos", "description": "plátano verde, maduro, banano"},
        {"label": "licores", "description": "bebidas alcohólicas, vinos, cervezas, destilados"}
    ]') AS category_array
)
SELECT 
    p.id,
    p.nombre,
    p.categoria AS categoria_original,
    AI_CLASSIFY(p.nombre, c.category_array):labels[0]::STRING AS nueva_categoria
FROM ai_project.airbyte.products p
CROSS JOIN categories c
WHERE p.categoria = 'otros';
