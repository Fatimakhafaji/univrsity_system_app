// login_response_model.dart
class LoginResponse {
  //int? idStud;
  String? userName;
  String? email;
  bool? isAuthintaced;
  String? message;
  List<String>? roles;
  String? token;
  String? expireon;
  String? firstName;
  String? phoneNumber;
  String? idUserStud;

  LoginResponse({
    //this.idStud,
    this.userName,
    this.email,
    this.isAuthintaced,
    this.message,
    this.roles,
    this.token,
    this.expireon,
    this.firstName,
    this.phoneNumber,
    this.idUserStud,
  });

  LoginResponse.fromJson(Map<String, dynamic> json) {
    userName = json['userName'];
    email = json['email'];
    isAuthintaced = json['isAuthintaced'];
    message = json['message'];
    roles = json['roles']?.cast<String>();
    token = json['token'];
    expireon = json['expireon'];
    firstName = json['firstName'];
    phoneNumber = json['phoneNumber'];
    idUserStud = json['idUserStud'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userName'] = this.userName;
    data['email'] = this.email;
    data['isAuthintaced'] = this.isAuthintaced;
    data['message'] = this.message;
    data['roles'] = this.roles;
    data['token'] = this.token;
    data['expireon'] = this.expireon;
    data['firstName'] = this.firstName;
    data['phoneNumber'] = this.phoneNumber;
    data['idUserStud'] = this.idUserStud;
    return data;
  }
}
