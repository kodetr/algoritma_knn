class DataClass {
  int? id;
  String? labelClass;

  DataClass({
    this.id,
    this.labelClass,
  });

  DataClass.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    labelClass = json['label_class'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['label_class'] = labelClass;

    return data;
  }

  static List<DataClass> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => DataClass.fromJson(e)).toList();
  }
}
