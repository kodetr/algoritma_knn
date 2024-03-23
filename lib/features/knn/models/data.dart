class Data {
  int? id;
  String? nama;
  String? deskripsi;
  String? prediksi;
  int? dataTrening;
  int? dataTesting;
  int? valueTesting;

  Data({
    this.id,
    this.nama,
    this.deskripsi,
    this.prediksi,
    this.dataTrening,
    this.dataTesting,
    this.valueTesting,
  });

  factory Data.fromMap(Map<String, dynamic> json) => Data(
        id: json['id'],
        nama: json['nama'],
        deskripsi: json['deskripsi'],
        dataTrening: json['data_testing'],
        dataTesting: json['data_trening'],
        valueTesting: json['value_testing'],
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'nama': nama,
        'deskripsi': deskripsi,
        'data_testing': dataTrening,
        'data_trening': dataTesting,
        'value_testing': valueTesting,
      };
}
