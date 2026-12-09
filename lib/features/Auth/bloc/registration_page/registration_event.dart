
abstract class RegistrationEvent{}

class RegistrationButtonPressed extends RegistrationEvent{
  String firstname;
  String lastname;
  String email;
  String password;
  String reTypePassword;

  RegistrationButtonPressed({
    required this.firstname,
    required this.lastname,
    required this.email,
    required this.password,
    required this.reTypePassword
  });
}