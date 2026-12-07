

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_1/features/Auth/bloc/login/login_event.dart';
import 'package:flutter_application_1/features/Auth/bloc/login/login_state.dart';

class LoginBloc extends Bloc<LoginEvent,LoginState>{

  LoginBloc() : super(LoginInitail()){
    debugPrint('LoginBloc Created Successfully');
    on<LoginButtonPressed>((event,emit) async {

      debugPrint('Login Event Received');
      debugPrint('Email: ${event.email}');

      emit(LoginLoading());
      debugPrint('Login Loading Started');

      await Future.delayed(const Duration(seconds: 2));

      emit(Loginsucces());
      debugPrint('Login Successful');
    });
  }
}

//emit: sending or updating current state
