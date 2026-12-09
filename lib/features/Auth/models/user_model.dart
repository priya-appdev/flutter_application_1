class UserModel {
  final String firstName;
  final String lastName;
  final String emailAddress;
  final String password;

  UserModel({
    required this.firstName,
    required this.lastName,
    required this.emailAddress,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'emailAddress': emailAddress,
      'password': password,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      firstName: json['firstName'],
      lastName: json['lastName'],
      emailAddress: json['emalAddress'],
      password: json['password'],
    );
  }
}
