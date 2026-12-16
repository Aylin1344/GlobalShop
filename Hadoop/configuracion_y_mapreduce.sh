
#!/usr/bin/env bash

set -e

# 1. Crear directorios locales de HDFS
mkdir -p /tmp/hadoop/dfs/name
mkdir -p /tmp/hadoop/dfs/data

# Limpiar saltos de linea de Windows
sed 's/\r$//' /tmp/ventas.csv > ~/ventas.csv

# 2. Formatear NameNode solo la primera vez
if [ ! -f /tmp/hadoop/dfs/name/current/VERSION ]; then
    hdfs namenode -format -nonInteractive
fi

# 3. Iniciar servicios
hdfs --daemon start namenode
hdfs --daemon start datanode
yarn --daemon start resourcemanager
yarn --daemon start nodemanager

# 4. Verificar servicios
jps
hdfs dfsadmin -report
yarn node -list

# Esperar salida del modo seguro
hdfs dfsadmin -safemode wait

# 5. Cargar datos en HDFS
hdfs dfs -mkdir -p /globalshop/datos
hdfs dfs -put -f ~/ventas.csv /globalshop/datos/

hdfs dfs -ls -h /globalshop/datos/

# 6. Compilar programa MapReduce
cd /tmp/mapreduce

javac -cp "$(hadoop classpath)" -d . VentasPorRegion.java

jar -cvf ventas-region.jar *.class

# Crear una ruta nueva para cada ejecucion
SALIDA="/globalshop/salida_region_$(date +%Y%m%d_%H%M%S)"

# 7. Ejecutar MapReduce
hadoop jar ventas-region.jar VentasPorRegion \
    /globalshop/datos/ventas.csv \
    "$SALIDA"

# 8. Mostrar resultados
hdfs dfs -ls "$SALIDA"
hdfs dfs -cat "$SALIDA"/part-r-*
