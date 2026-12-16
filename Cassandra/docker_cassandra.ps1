
# Crear el contenedor de Apache Cassandra 4.1
docker run -d --name cassandra-globalshop -p 127.0.0.1:9042:9042 `
  -e CASSANDRA_CLUSTER_NAME="GlobalShop_Cluster" `
  -e CASSANDRA_DC="datacenter1" `
  -e CASSANDRA_ENDPOINT_SNITCH="GossipingPropertyFileSnitch" `
  -e MAX_HEAP_SIZE="512M" `
  -e HEAP_NEWSIZE="128M" `
  cassandra:4.1

# Verificar el contenedor
docker ps

# Esperar el inicio de Cassandra
Start-Sleep -Seconds 50

# Verificar el estado del nodo
docker exec cassandra-globalshop nodetool status

# Ingresar a Cassandra manualmente
# docker exec -it cassandra-globalshop cqlsh

# Reiniciar el contenedor en sesiones posteriores
# docker start cassandra-globalshop

# Ejecutar los siguientes comandos cuando el nodo
# este disponible y muestre el estado UN.

# Crear keyspace y tablas
Get-Content "$PSScriptRoot\keyspace_y_tablas.cql" -Raw | docker exec -i cassandra-globalshop cqlsh

# Cargar datos de prueba
Get-Content "$PSScriptRoot\carga_datos_eventos_y_envios.cql" -Raw | docker exec -i cassandra-globalshop cqlsh

# Ejecutar consultas
Get-Content "$PSScriptRoot\consultas_y_tracing.cql" -Raw | docker exec -i cassandra-globalshop cqlsh

