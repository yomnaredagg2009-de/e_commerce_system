class RegisterModel {
  final String message;
  final bool status;
  Map? data;

  RegisterModel({required this.message, required this.status, this.data});
  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return RegisterModel(
      message: json["message"],
      status: json["status"],
      data: json["data"],
    );
  }
}
