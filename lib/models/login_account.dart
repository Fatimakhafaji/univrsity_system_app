class LoginAccount {
  int? idUserStud;
  String? userName;
  String? email;
  bool? isAuthintaced;
  Null message;
  List<String>? roles;
  String? token;
  String? expireon;
  String? firstName;
  String? phoneNumber;

  LoginAccount({
    this.idUserStud,
    this.userName,
    this.email,
    this.isAuthintaced,
    this.message,
    this.roles,
    this.token,
    this.expireon,
    this.firstName,
    this.phoneNumber,
  });

  LoginAccount.fromJson(Map<String, dynamic> json) {
    idUserStud = json['idUserStud'];
    userName = json['userName'];
    email = json['email'];
    isAuthintaced = json['isAuthintaced'];
    message = json['message'];
    roles = json['roles'].cast<String>();
    token = json['token'];
    expireon = json['expireon'];
    firstName = json['firstName'];
    phoneNumber = json['pnomeMumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idStud'] = this.idUserStud;
    data['userName'] = this.userName;
    data['email'] = this.email;
    data['isAuthintaced'] = this.isAuthintaced;
    data['message'] = this.message;
    data['roles'] = this.roles;
    data['token'] = this.token;
    data['expireon'] = this.expireon;
    data['firstName'] = this.firstName;
    data['phoneNumber'] = this.phoneNumber;
    return data;
  }
}
