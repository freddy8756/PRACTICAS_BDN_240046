// 1. Seleccionar la base de datos e-commerce
use db_test_8b

// 2. Verificar que las 4 colecciones y las 5 vistas existan
show collections

// 3. Verificar usuarios y roles creados (incluidos los 7 roles del sistema)
db.getUsers()
db.getRoles({ showPrivileges: true })

// 4. Verificar que las colecciones funcionales tengan al menos 10 documentos
db.col_users_adress.countDocuments()
db.col_products_reviews.countDocuments()
db.col_shipment_tracking.countDocuments()
db.col_logs.countDocuments()

// 5. Consultar documentos insertados
db.col_users_adress.find()

// 6. Verificar índices creados y consulta optimizada (IXSCAN)
db.col_products_reviews.getIndexes()
db.col_products_reviews.find({ product_id: 4069, rating: { $gte: 4 } }).explain("executionStats")

// 7. Consultar las 5 vistas analíticas creadas
db.vw_active_user_addresses.find()
db.vw_active_shipments.find()
db.vw_product_ratings_summary.find()
db.vw_top_verified_reviews.find()
db.vw_logs_audit_summary.find()

// 8. Verificar trazabilidad en col_logs (ordenada de la más reciente a la más antigua)
db.col_logs.find().sort({ timestamp: -1 }).pretty()


# 1. Consulta (Query) con filtros y vistas
query ConsultasNoSQL {
  resenasPorProducto(product_id: 4069, minRating: 4) {
    id
    user_id
    rating
    comment
  }
  resumenCalificaciones {
    product_id
    promedio_calificacion
    total_resenas
  }
  direccionesActivas(limit: 5) {
    user_id
    street
    city
    state
  }
}

# 2. Mutación CREATE (Inserción de reseña)
mutation CrearResena {
  crearResena(
    product_id: 4069
    user_id: 16343
    rating: 5
    comment: "Producto verificado desde GraphQL Apollo"
    usuario: "app_web"
    rol: "buyer"
  ) {
    id
    product_id
    user_id
    rating
    comment
  }
}

# 3. Mutación UPDATE (Actualización de envío)
mutation ActualizarEnvio {
  actualizarEnvio(
    tracking_number: "EST100003"
    nuevoStatus: "Entregado"
    nuevaUbicacion: "Xicotepec, Puebla"
    usuario: "diego"
    rol: "seller"
  ) {
    id
    tracking_number
    status
    location
  }
}

# 4. Mutación DELETE (Usando el ObjectId real de 24 caracteres de MongoDB)
mutation EliminarDireccion {
  eliminarDireccion(
    id: "6b010696db2ec87400eb65cf"
    usuario: "marco.ramirez"
    rol: "admin"
  )
}


# 1. Conexión remota con cuenta super_admin (permitida)
mongosh "mongodb://angeleutiquio.cruz:PassSuper2026*@5.183.9.45:40048/db_test_8b?authSource=db_test_8b" --eval "db.col_users_adress.countDocuments()"

# 2. Conexión remota con cuenta limitada user_not_registered (lectura permitida)
mongosh "mongodb://app_mobile:PassAppMob2026*@5.183.9.45:40048/db_test_8b?authSource=db_test_8b" --eval "db.col_products_reviews.countDocuments()"

# 3. Conexión remota con cuenta limitada (lectura denegada por privilegios -> Unauthorized)
mongosh "mongodb://app_mobile:PassAppMob2026*@5.183.9.45:40048/db_test_8b?authSource=db_test_8b" --eval "db.col_users_adress.find()"


-- Obtener IDs válidos para referenciar en MongoDB
SELECT ID FROM tb_users LIMIT 10;
SELECT ID FROM tb_products LIMIT 10;
SELECT ID FROM tb_buyer_orders LIMIT 10;

-- Verificar tablas y vistas de trazabilidad en el motor relacional
SELECT * FROM tb_logs;
SELECT * FROM tb_products;
SELECT * FROM vw_trazabilidad_general;


# 1. Verificar usuario, sistema, recursos y red del VPS
whoami
sudo -l
hostname
uname -a
cat /etc/os-release
free -h
df -h
ip addr

# 2. Verificar versiones y estado de contenedores/puertos
docker --version
docker compose version
docker compose config
docker ps | grep 240046

# 3. Revisar logs de los contenedores
docker logs mongodb_240046
docker logs mongoexpress_240046
docker logs graphql_240046

# 4. Prueba de persistencia tras reiniciar el stack completo
cd ~/vps_BDs_Nosql
docker compose restart
docker exec -it mongodb_240046 mongosh "mongodb://angel:sol@127.0.0.1:27017/db_test_8b?authSource=admin" --eval "db.col_products_reviews.countDocuments()"


-- apollo sandox, prueba de verificacion
query ConsultasNoSQL {
  direccionesActivas(limit: 5) {
    user_id
    street
    city
    state
  }
  resenasPorProducto(product_id: 4069, minRating: 4) {
    id
    user_id
    rating
    comment
  }
  resumenCalificaciones {
    product_id
    promedio_calificacion
    total_resenas
  }
  seguimientoEnvio(order_id: 10) {
    tracking_number
    carrier
    status
    location
  }
}
