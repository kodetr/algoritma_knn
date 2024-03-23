class Processing {
  int? id;
  int? idVar;
  String? labelVar;
  int? valueVar;
  int? idClass;
  String? labelClass;
  int? idData;

  Processing({
    this.id,
    this.idVar,
    this.labelVar,
    this.valueVar,
    this.idClass,
    this.labelClass,
    this.idData,
  });

  factory Processing.fromMap(Map<String, dynamic> json) => Processing(
        id: json['id'],
        idVar: json['id_var'],
        labelVar: json['label_var'],
        valueVar: json['value_var'],
        idClass: json['id_class'],
        labelClass: json['label_class'],
        idData: json['id_data'],
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'id_var': idVar,
        'label_var': labelVar,
        'value_var': valueVar,
        'id_class': idClass,
        'label_class': labelClass,
        'id_data': idData,
      };
}
