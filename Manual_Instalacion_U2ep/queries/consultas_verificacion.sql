-- scrip verifiacion mongodb
-- 1. Seleccionar la base de datos
use db_test_8b

-- 2. Verificar que las colecciones se hayan creado correctamente
show collections

-- 3. Verificar los documentos insertados en la colección de direcciones
db.col_users_adress.find()

-- 4. Verificar los índices creados en las colecciones
db.col_products_reviews.getIndexes()

-- scrip de verificacion en sqql
-- Verificar IDs válidos de usuarios
SELECT ID FROM tb_users LIMIT 10;

-- Verificar IDs válidos de productos
SELECT ID FROM tb_products LIMIT 10;

-- Verificar IDs válidos de órdenes de compra
SELECT ID FROM tb_buyer_orders LIMIT 10;

-- Verificar todos los contenedores y puertos activos en el VPS
docker ps

-- Validar la sintaxis del archivo docker-compose.yml
docker compose config

-- Verificar que los contenedores de Mongo estén corriendo
docker ps | grep mongo

-- Verificar los 3 contenedores del stack completo (MongoDB, Mongo Express y GraphQL)
docker ps | grep 240046

-- Revisar registros (logs) en caso de error
docker logs mongodb_240046
docker logs mongoexpress_240046

-- 5. Verificar el conteo de documentos en las 4 colecciones (mínimo 10 en las funcionales)
db.col_users_adress.countDocuments()
db.col_products_reviews.countDocuments()
db.col_shipment_tracking.countDocuments()
db.col_logs.countDocuments()

-- 6. Consultar documentos de las demás colecciones y la trazabilidad de auditoría
db.col_products_reviews.find().limit(5)
db.col_shipment_tracking.find().limit(5)
db.col_logs.find().sort({ timestamp: -1 }).limit(10)

-- 7. Verificar las reglas de validación (JSON Schema) aplicadas a las colecciones
db.getCollectionInfos({ name: { $in: ["col_users_adress", "col_products_reviews", "col_shipment_tracking"] } })

-- 8. Verificar los índices de las otras dos colecciones
db.col_users_adress.getIndexes()
db.col_shipment_tracking.getIndexes()

-- 9. Verificar roles y usuarios creados en la base de datos
db.getRoles({ showPrivileges: true })
db.getUsers()

-- 10. Consultar las 5 vistas creadas en db_test_8b
db.vw_active_user_addresses.find()
db.vw_active_shipments.find()
db.vw_product_ratings_summary.find()
db.vw_top_verified_reviews.find()
db.vw_logs_audit_summary.find()

-- Consulta de verificación (Query)
query VerificarDatos {
  addresses {
    user_id
    street
    city
    state
  }
  reviews {
    product_id
    user_id
    rating
    comment
  }
}
