
class RechargeLoginModel {
  String status;
  String message;
  List<Datum> data;

  RechargeLoginModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory RechargeLoginModel.fromJson(Map<String, dynamic> json) => RechargeLoginModel(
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
