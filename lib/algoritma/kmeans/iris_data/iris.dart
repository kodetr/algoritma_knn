import 'dart:io';

import 'package:algoritma_knn/algoritma/kmeans/modul/k_means_cluster_base.dart';

main() async {
  // Load the data from iris.csv; ignore header-line;
  // each line represents an instance of an iris.
  List<String> lines = (await File("iris.csv").readAsLines()).sublist(1);
  // print(lines);

  // Set the distance measure; this can be any function of the form
  // num f(List<num> a, List<num> b): a and b contain the coordinates
  // of two instances; f returns a numerical distance between the
  // points.
  // distanceMeasure = DistanceType.squaredEuclidean;

  // Create the list of instances.
  List<Instance> instances = lines.map((String line) {
    List<String> datum = line.split(",");

    // The first four columns contain the coordinates.
    //! 4 jumlah batas kolom
    final location =
        datum.sublist(0, 4).map((String x) => num.parse(x)).toList();

    // print(location);
    // The fifth column contains the species.
    final id = datum[4];

    return Instance(location: location, id: id);
  }).toList();
  print(instances);
  // Randomly create the initial clusters.
  List<Cluster> clusters = initialClusters(3, instances, seed: 0);
  // print(clusters);
  // print(clusters);

  // Run the algorithm.
  var info = kMeans(clusters: clusters, instances: instances);
  // print(info);

  // // See the final cluster results.
  // List<Map> data

  // for (var cluster in clusters) {
  //   // print(cluster);
  //   for (var iris in cluster.instances) {
  //     // print("  - ${iris.id}");

  //     // print("${iris.id} - ${cluster.id.substring(8, 9)} - ${iris.location}");
  //     // print("${iris.id} - ${cluster.id.substring(8, 9)} - ${iris.location}");
  //   }
  // }

  // clusters.sort(
  //   (a, b) {
  //     return a.id.compareTo(b.id);
  //   },
  // );

  List<String> dataCluster = [];
  // print(clusters);
  for (var cluster in clusters) {
    for (var iris in cluster.instances) {
      // print("${iris.location}");
      dataCluster.add(
          "${iris.id},${int.parse(cluster.id.substring(8, 9))},${iris.location}");

      // print(
      //     "${iris.id},${int.parse(cluster.id.substring(8, 9))},${iris.location}");
    }
  }

  List<List<dynamic>> result = [];

  for (String item in dataCluster) {
    List<dynamic> parts = processItem(item);
    result.add(parts);
  }

  // result.sort(
  //   (a, b) {
  //     return a[0].compareTo(b[0]);
  //   },
  // );

  // for (var item in result) {
  //   print(item);
  // }
  // print(result);
}

List<dynamic> processItem(String item) {
  item = item.replaceAll("[", "").replaceAll("]", ""); // Menghapus kurung siku
  List<String> parts = item.split(","); // Memisahkan berdasarkan koma
  List<dynamic> processedData = [];
  for (int i = 0; i < parts.length; i++) {
    if (i == 0 || i == 1) {
      processedData.add(int.parse(
          parts[i])); // Menambahkan elemen pertama dan kedua sebagai integer
    } else {
      processedData.add(double.parse(
          parts[i])); // Menambahkan elemen ketiga dan seterusnya sebagai double
    }
  }
  return processedData;
}

  // List<List<dynamic>> result = dataCluster.map((item) {
  //   List<String> parts = item.split(",");
  //   List<dynamic> processedData = [];
  //   processedData.add(int.parse(parts[0]));
  //   processedData.add(int.parse(parts[1]));
  //   // processedData.add(int.parse(parts[2]));
  //   // processedData.add(int.parse(parts[3]));
  //   List<double> values = parts[3]
  //       .replaceAll("[", "")
  //       .replaceAll("]", "")
  //       .split(",")
  //       .map((value) => double.parse(value))
  //       .toList();
  //   processedData.addAll(values);
  //   return processedData;
  // }).toList();

  // for (var data in result) {
//     print(data);
//   }
// }
