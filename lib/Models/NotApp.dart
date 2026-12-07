class NotappModel {
  List<dynamic> notapp;
  NotappModel({required this.notapp});

  factory NotappModel.fromJson(Map<String, dynamic> json) {
    return NotappModel(notapp: json['notes']);
  }
}
