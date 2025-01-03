class Users {
  final int? usrId;
  final String usrName;
  final String usrPassword;
  final String? email;
  final String? phoneNumber;
  final String? firstName; // New field
  final String? surname;   // New field

  Users({
    this.usrId,
    required this.usrName,
    required this.usrPassword,
    this.email,
    this.phoneNumber,
    this.firstName, // New field
    this.surname,   // New field
  });

  factory Users.fromMap(Map<String, dynamic> json) => Users(
    usrId: json["usrId"],
    usrName: json["usrName"],
    usrPassword: json["usrPassword"],
    email: json["email"],
    phoneNumber: json["phoneNumber"],
    firstName: json["firstName"], // New field
    surname: json["surname"],       // New field
  );

  Map<String, dynamic> toMap() => {
    "usrId": usrId,
    "usrName": usrName,
    "usrPassword": usrPassword,
    "email": email,
    "phoneNumber": phoneNumber,
    "firstName": firstName, // New field
    "surname": surname,      // New field
  };

  Users copyWith({
    int? usrId,
    String? name,
    String? email,
    String? phoneNumber,
    String? usrPassword,
    String? firstName, // New field
    String? surname,   // New field
  }) {
    return Users(
      usrId: usrId ?? this.usrId,
      usrName: name ?? usrName,
      usrPassword: usrPassword ?? this.usrPassword,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      firstName: firstName ?? this.firstName, // New field
      surname: surname ?? this.surname,       // New field
    );
  }
}