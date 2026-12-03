use admin
db.auth("angel", "sol")

use db_test_8b

// 1. CREACIÓN DE ROLES CON PRIVILEGIOS DIFERENCIADOS
db.createRole({
  role: "super_admin",
  privileges: [
    { resource: { db: "db_test_8b", collection: "" }, actions: ["find", "insert", "update", "remove", "createCollection", "dropCollection", "createIndex", "dropIndex"] }
  ],
  roles: [{ role: "dbOwner", db: "db_test_8b" }]
})

db.createRole({
  role: "admin",
  privileges: [
    { resource: { db: "db_test_8b", collection: "col_users_adress" }, actions: ["find", "insert", "update", "remove"] },
    { resource: { db: "db_test_8b", collection: "col_products_reviews" }, actions: ["find", "insert", "update", "remove"] },
    { resource: { db: "db_test_8b", collection: "col_shipment_tracking" }, actions: ["find", "insert", "update", "remove"] },
    { resource: { db: "db_test_8b", collection: "col_logs" }, actions: ["find", "insert"] }
  ],
  roles: []
})

db.createRole({
  role: "seller",
  privileges: [
    { resource: { db: "db_test_8b", collection: "col_products_reviews" }, actions: ["find"] },
    { resource: { db: "db_test_8b", collection: "col_shipment_tracking" }, actions: ["find", "insert", "update"] },
    { resource: { db: "db_test_8b", collection: "col_logs" }, actions: ["insert"] }
  ],
  roles: []
})

db.createRole({
  role: "buyer",
  privileges: [
    { resource: { db: "db_test_8b", collection: "col_users_adress" }, actions: ["find", "insert", "update"] },
    { resource: { db: "db_test_8b", collection: "col_products_reviews" }, actions: ["find", "insert", "update"] },
    { resource: { db: "db_test_8b", collection: "col_shipment_tracking" }, actions: ["find"] },
    { resource: { db: "db_test_8b", collection: "col_logs" }, actions: ["insert"] }
  ],
  roles: []
})

db.createRole({
  role: "support",
  privileges: [
    { resource: { db: "db_test_8b", collection: "col_users_adress" }, actions: ["find"] },
    { resource: { db: "db_test_8b", collection: "col_products_reviews" }, actions: ["find", "update"] },
    { resource: { db: "db_test_8b", collection: "col_shipment_tracking" }, actions: ["find", "update"] },
    { resource: { db: "db_test_8b", collection: "col_logs" }, actions: ["find", "insert"] }
  ],
  roles: []
})

db.createRole({
  role: "common",
  privileges: [
    { resource: { db: "db_test_8b", collection: "col_products_reviews" }, actions: ["find"] }
  ],
  roles: []
})

db.createRole({
  role: "user_not_registered",
  privileges: [
    { resource: { db: "db_test_8b", collection: "col_products_reviews" }, actions: ["find"] }
  ],
  roles: []
})

// 2. CREACIÓN Y ASIGNACIÓN DE USUARIOS (según tabla de pág. 26)
db.createUser({ user: "angeleutiquio.cruz", pwd: "password_superadmin", roles: [{ role: "super_admin", db: "db_test_8b" }] })
db.createUser({ user: "marco.ramirez", pwd: "password_admin", roles: [{ role: "admin", db: "db_test_8b" }] })
db.createUser({ user: "diego", pwd: "password_seller1", roles: [{ role: "seller", db: "db_test_8b" }] })
db.createUser({ user: "damari", pwd: "password_seller2", roles: [{ role: "seller", db: "db_test_8b" }] })
db.createUser({ user: "osmar", pwd: "password_support", roles: [{ role: "support", db: "db_test_8b" }] })
db.createUser({ user: "app_web", pwd: "password_appweb", roles: [{ role: "user_not_registered", db: "db_test_8b" }] })
db.createUser({ user: "app_mobile", pwd: "password_appmobile", roles: [{ role: "user_not_registered", db: "db_test_8b" }] })

// 3. VERIFICAR ROLES Y USUARIOS CREADOS
db.getRoles({ showPrivileges: true })
db.getUsers()
