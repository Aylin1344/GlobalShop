
# Crear contenedor Hadoop
docker run -d --name hadoop-pseudo --hostname localhost `
    -p 127.0.0.1:9870:9870 `
    -p 127.0.0.1:8088:8088 `
    -p 127.0.0.1:9000:9000 `
    apache/hadoop:3.5.0 sleep infinity

# Verificar contenedor
docker ps

# Copiar archivos de configuracion
docker cp "$PSScriptRoot\core-site.xml" hadoop-pseudo:/opt/hadoop/etc/hadoop/core-site.xml

docker cp "$PSScriptRoot\hdfs-site.xml" hadoop-pseudo:/opt/hadoop/etc/hadoop/hdfs-site.xml

docker cp "$PSScriptRoot\mapred-site.xml" hadoop-pseudo:/opt/hadoop/etc/hadoop/mapred-site.xml

docker cp "$PSScriptRoot\yarn-site.xml" hadoop-pseudo:/opt/hadoop/etc/hadoop/yarn-site.xml

# Copiar datos de ventas
docker cp "$PSScriptRoot\ventas.csv" hadoop-pseudo:/tmp/ventas.csv

# Copiar programa MapReduce
docker exec hadoop-pseudo mkdir -p /tmp/mapreduce

docker cp "$PSScriptRoot\VentasPorRegion.java" hadoop-pseudo:/tmp/mapreduce/VentasPorRegion.java

# Copiar script de inicializacion
docker cp "$PSScriptRoot\configuracion_y_mapreduce.sh" hadoop-pseudo:/tmp/mapreduce/configuracion_y_mapreduce.sh

# Ingresar al contenedor
docker exec -it hadoop-pseudo bash

# Dentro del contenedor ejecutar:
# bash /tmp/mapreduce/configuracion_y_mapreduce.sh

# Para iniciar un contenedor existente:
# docker start hadoop-pseudo
