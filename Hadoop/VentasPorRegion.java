import java.io.IOException;
import java.util.Locale;
import org.apache.hadoop.conf.Configuration;
import org.apache.hadoop.fs.Path;
import org.apache.hadoop.io.LongWritable;
import org.apache.hadoop.io.Text;
import org.apache.hadoop.mapreduce.Job;
import org.apache.hadoop.mapreduce.Mapper;
import org.apache.hadoop.mapreduce.Reducer;
import org.apache.hadoop.mapreduce.lib.input.FileInputFormat;
import org.apache.hadoop.mapreduce.lib.output.FileOutputFormat;

public class VentasPorRegion {

    public static class VentasMapper extends Mapper<LongWritable, Text, Text, Text> {
        private final Text regionKey = new Text();
        private final Text metricasVal = new Text();

        @Override
        protected void map(LongWritable key, Text value, Context context)
                throws IOException, InterruptedException {
            String linea = value.toString().replace("\"", "").trim();
            if (linea.isEmpty() || linea.startsWith("id_pedido")) {
                return;
            }

            String[] campos = linea.split(",");
            if (campos.length < 10) {
                return;
            }

            String region = campos[2].trim();
            String cantidad = campos[6].trim();
            String subtotal = campos[8].trim();
            String estado = campos[9].trim();

            if ("COMPLETADO".equalsIgnoreCase(estado)) {
                regionKey.set(region);
                metricasVal.set(cantidad + "," + subtotal);
                context.write(regionKey, metricasVal);
            }
        }
    }

    public static class VentasReducer extends Reducer<Text, Text, Text, Text> {
        private final Text resultado = new Text();

        @Override
        protected void reduce(Text key, Iterable<Text> values, Context context)
                throws IOException, InterruptedException {
            int totalUnidades = 0;
            double totalIngresos = 0.0;
            int totalLineas = 0;

            for (Text val : values) {
                String[] partes = val.toString().split(",");
                totalUnidades += Integer.parseInt(partes[0]);
                totalIngresos += Double.parseDouble(partes[1]);
                totalLineas++;
            }

            String salida = String.format(Locale.US,
                    "Items_Vendidos: %d | Unidades_Totales: %d | Ingresos_USD: %.2f",
                    totalLineas, totalUnidades, totalIngresos);
            resultado.set(salida);
            context.write(key, resultado);
        }
    }

    public static void main(String[] args) throws Exception {
        if (args.length != 2) {
            System.err.println("Uso: VentasPorRegion <ruta_entrada_hdfs> <ruta_salida_hdfs>");
            System.exit(-1);
        }

        Configuration conf = new Configuration();
        Job job = Job.getInstance(conf, "GlobalShop - Consolidado de Ventas por Region");
        job.setJarByClass(VentasPorRegion.class);
        job.setMapperClass(VentasMapper.class);
        job.setReducerClass(VentasReducer.class);
        job.setOutputKeyClass(Text.class);
        job.setOutputValueClass(Text.class);

        FileInputFormat.addInputPath(job, new Path(args[0]));
        FileOutputFormat.setOutputPath(job, new Path(args[1]));

        System.exit(job.waitForCompletion(true) ? 0 : 1);
    }
}