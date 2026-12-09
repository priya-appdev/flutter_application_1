

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/cupertino.dart';

import '../forgotpassword_page/forgot_password_event.dart';
import '../forgotpassword_page/forgot_password_state.dart';

class ForgotPaaswordBloc extends Bloc<ForgotPasswordEvent, ForgotPasswordState> {
  
  ForgotPaaswordBloc() : super(ForgotPasswordInitialState()) {
    on<ForgotPasswordButtonPressed>((event, emit) async {

      debugPrint('ForgotPassword Bloc Created Successfully');
      emit(ForgotPasswordInitialState());

      debugPrint('ForgotPassword Event Received');

      emit(ForgotPasswordLoadingState());

      debugPrint('Forgotpassword Loading Started');

      Future.delayed(const Duration(seconds: 2));

      emit(ForgotPasswordSuccess());
      debugPrint('Forgotpassword bloc Successful');
    });
  }
}
