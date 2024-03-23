class DataVariabel {
  int? id;
  String? labelVar;

  DataVariabel({
    this.id,
    this.labelVar,
  });
  DataVariabel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    labelVar = json['label_var'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['label_var'] = labelVar;

    return data;
  }

  static List<DataVariabel> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => DataVariabel.fromJson(e)).toList();
  }
}
