class Users {
  final String usrName;
  final String name;
  final String usrPassword;
  final String usrEmail;

  Users({
    required this.usrName,
    required this.usrPassword,
    this.usrEmail = '',
    this.name = '',
  });

  factory Users.fromMap(Map<String, dynamic> json) => Users(
        usrName: json["usrName"],
        name: json["name"],
        usrPassword: json["usrPassword"],
        usrEmail: json["usrEmail"],
      );

  Map<String, dynamic> toMap() => {
        "usrName": usrName,
        "name": name,
        "usrPassword": usrPassword,
        "usrEmail": usrEmail,
      };
}
