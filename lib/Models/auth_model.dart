class AuthModel {

  final bool status;
  final String message;

  final Map? data;

  new({required this.status, required this.message, required this.data});
  factory AuthModel.formJson(Map<String,dynamic>json){
    return AuthModel(status: json["status"], message: json["message"], data: json["data"]?? {});
  }
}