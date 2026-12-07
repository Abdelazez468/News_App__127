class Profilemodel
{
  Map<String, dynamic> data;
  Profilemodel({required this.data});
  factory Profilemodel.fromJson(Map<String, dynamic> json) {
    return Profilemodel(
      data: json,
    );
  }
}