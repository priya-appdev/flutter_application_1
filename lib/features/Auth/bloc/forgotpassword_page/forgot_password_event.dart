
abstract class ForgotPasswordEvent {}

class ForgotPasswordButtonPressed extends ForgotPasswordEvent{

  String email;

  ForgotPasswordButtonPressed({
    required this.email
  });

}