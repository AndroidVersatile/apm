
class LoginModel {
  String status;
  String message;
  List<Datum> data;

  LoginModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
    status: json["Status"],
    message: json["Message"],
    data: List<Datum>.from(json["Data"].map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "Status": status,
    "Message": message,
    "Data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  String loginApi;
  String loginId;
  String loginPasswd;

  Datum({
    required this.loginApi,
    required this.loginId,
    required this.loginPasswd,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    loginApi: json["LoginAPI"],
    loginId: json["LoginId"],
    loginPasswd: json["LoginPasswd"],
  );

  Map<String, dynamic> toJson() => {
    "LoginAPI": loginApi,
    "LoginId": loginId,
    "LoginPasswd": loginPasswd,
  };
}
