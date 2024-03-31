import 'dart:math';

class NewKNN {
  // Fungsi untuk menghitung jarak Euclidean
  double euclideanDistance(List<double> a, List<double> b) {
    double sum = 0.0;
    for (int i = 0; i < a.length; i++) {
      sum += pow(a[i] - b[i], 2);
    }
    return sqrt(sum);
  }

// Fungsi untuk melakukan KNN
  String classifyKNN(List<List<double>> dataset, List<double> newPoint, int k) {
    // Hitung jarak antara newPoint dan semua titik dalam dataset
    List<Map<String, dynamic>> distances = [];
    for (var point in dataset) {
      double distance =
          euclideanDistance(newPoint, point.sublist(0, point.length - 1));
      distances.add({
        'x': point[0],
        'y': point[1],
        'distance': distance,
        'class': point.last
      });
    }

    print(distances);
    // Urutkan berdasarkan jarak
    distances.sort((a, b) => a['distance'].compareTo(b['distance']));
    print(distances);

    // Ambil k tetangga terdekat
    List<Map<String, dynamic>> kNearestNeighbors = distances.sublist(0, k);

    // Hitung frekuensi kelas di k tetangga
    Map<dynamic, int> classCount = {};
    for (var neighbor in kNearestNeighbors) {
      // Ambil kelas dari tetangga
      var neighborClass = neighbor['class'];
      // Jika kelas tetangga belum ada di dalam map, inisialisasi dengan nilai 0
      if (!classCount.containsKey(neighborClass)) {
        classCount[neighborClass] = 1;
      } else {
        // Dijamin tidak null karena sudah diinisialisasi dengan 1 jika belum ada
        classCount[neighborClass] = classCount[neighborClass]! + 1;
      }
    }

    // Tentukan kelas dengan frekuensi tertinggi
    var majorityClass = classCount.entries
        .reduce((curr, next) => curr.value > next.value ? curr : next)
        .key;

    return majorityClass.toString();
  }

// // Dataset contoh: [feature1, feature2, ..., class]
}

void main() {
  List<List<double>> dataset = [
    [1.0, 2.0, 0.0], // Contoh titik data dengan kelas 0
    [1.5, 3.0, 0.0],
    [5.0, 5.0, 1.0], // Contoh titik data dengan kelas 1
    // Tambahkan lebih banyak data ...
  ];

// Titik data baru yang ingin diklasifikasikan
  List<double> newPoint = [1.2, 2.8];

// Jumlah tetangga yang dipertimbangkan
  int k = 3;

  NewKNN c = NewKNN();
// Lakukan klasifikasi
  String predictedClass = c.classifyKNN(dataset, newPoint, k);
  print('The predicted class for the new point is: $predictedClass');
}
