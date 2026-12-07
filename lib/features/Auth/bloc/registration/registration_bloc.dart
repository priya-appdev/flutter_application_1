
import 'package:flutter/widgets.dart';

import 'registration_event.dart';
import 'registration_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegistrationBloc  extends Bloc<RegistrationEvent,RegistrationState>{

  RegistrationBloc() : super(RegistrationInitial()){
    debugPrint('LoginBloc Created Successfully');
    on<RegistrationButtonPressed>((event, emit) async{

      debugPrint('Registration Event Received');

      emit(RegistrationLoading());
      debugPrint('Registration Loading Started');

      await Future.delayed(Duration(seconds: 2));

      emit(RegistrationSucces());
      debugPrint('Registration Success');

    });
  }

}