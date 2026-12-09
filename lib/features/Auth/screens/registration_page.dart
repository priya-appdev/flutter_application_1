import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/Auth/models/user_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../common/widgets/custom_header.dart';
import '../../../common/widgets/common_alert.dart';
import '../../../common/widgets/custom_textfileds.dart';
import '../../../features/Auth/bloc/registration_page/registration_bloc.dart';
import '../../../features/Auth/bloc/registration_page/registration_event.dart';
import '../../../features/Auth/bloc/registration_page/registration_state.dart';
import '../../../common/service/preference_service.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationState();
}

class _RegistrationState extends State<RegistrationPage> {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool receivePromotionalEmails = false;

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<RegistrationBloc, RegistrationState>(
      listener: (context, state) {
        if (state is RegistrationSucces) {

          final user = UserModel(
            firstName: firstNameController.text,
            lastName: lastNameController.text,
            emailAddress: emailController.text,
            password: passwordController.text,
          );
          PreferenceService.saveUser(user);

          Future.delayed(Duration(seconds: 2));
          Navigator.pushNamedAndRemoveUntil(
            context,
            '/tabbar',
            (route) => false,
          );
        }
      },
      child: Scaffold(
        body: Column(
          children: [
            buildHeader(),
            const SizedBox(height: 20),
            Expanded(
              // beciase takes availabel space from headerview till bottom
              child: buildBottomView(),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildHeader() {
    return CustomHeader(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(15, 50, 15, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Transform.translate(
                  offset: const Offset(-10, 0),
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 30,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),

                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Skip",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Sign up',
              style: TextStyle(
                color: Colors.yellow,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.none,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              "Let's driven into your account",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                decoration: TextDecoration.none,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTextFields() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          CustomTextField(
            hintText: 'First name',
            prefixIcon: const Icon(Icons.person),
            controller: firstNameController,
          ),
          const SizedBox(height: 20),
          CustomTextField(
            hintText: 'Last name',
            prefixIcon: const Icon(Icons.person),
            controller: lastNameController,
          ),
          const SizedBox(height: 20),
          CustomTextField(
            hintText: 'Email address',
            prefixIcon: const Icon(Icons.email),
            controller: emailController,
          ),
          const SizedBox(height: 20),
          CustomTextField(
            hintText: 'Password',
            prefixIcon: const Icon(Icons.lock),
            controller: passwordController,
            obscureText: true,
          ),
          const SizedBox(height: 20),
          CustomTextField(
            hintText: 'Retypepassword',
            prefixIcon: const Icon(Icons.lock),
            controller: confirmPasswordController,
            obscureText: true,
          ),
        ],
      ),
    );
  }

  Widget buildPromotionalEmail() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              setState(() {
                receivePromotionalEmails = !receivePromotionalEmails;
              });
            },
            icon: Icon(
              receivePromotionalEmails
                  ? (Icons.check_circle)
                  : (Icons.radio_button_unchecked),
            ),
          ),
          const SizedBox(width: 2),
          const Text(
            "I'd like to receive promotional emails",
            style: TextStyle(fontSize: 15),
          ),
        ],
      ),
    );
  }

  Widget buildCreateButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: TextButton(
        style: TextButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: Colors.yellow,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          minimumSize: const Size(double.infinity, 50),
        ),
        onPressed: () {
          if (validateRegistration()) {
            context.read<RegistrationBloc>().add(
              RegistrationButtonPressed(
                firstname: firstNameController.text,
                lastname: lastNameController.text,
                email: emailController.text,
                password: passwordController.text,
                reTypePassword: confirmPasswordController.text,
              ),
            );
          }

          // Navigator.pushNamed(context, '/tabbar');
        },
        child: const Text(
          'Register',
          style: TextStyle(fontSize: 16, color: Colors.black),
        ),
      ),
    );
  }

  Widget buildTerms() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 32),
      child: Text(
        'By Signing up for an account, I agree to the Terms & Confitions.Learn more about how we use and protect your data in our Privacy Policy',
        maxLines: 4,
        style: TextStyle(color: Colors.grey, fontSize: 15),
      ),
    );
  }

  Widget buildBottomView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          buildTextFields(),
          const SizedBox(height: 10),
          buildPromotionalEmail(),
          const SizedBox(height: 18),
          buildCreateButton(),
          const SizedBox(height: 20),
          buildTerms(),
        ],
      ),
    );
  }

  bool validateRegistration() {
    String? errorMessage;

    if (firstNameController.text.trim().isEmpty) {
      errorMessage = 'Please enter first name';
    } else if (lastNameController.text.trim().isEmpty) {
      errorMessage = 'Please enter last name';
    } else if (emailController.text.trim().isEmpty) {
      errorMessage = 'Please enter email address';
    } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$')
        .hasMatch(emailController.text.trim())) {
      errorMessage = 'Please enter a valid email address';
    } else if (passwordController.text.isEmpty) {
      errorMessage = 'Please enter password';
    } else if (passwordController.text.length < 6) {
      errorMessage = 'Password must be at least 6 characters';
    } else if (confirmPasswordController.text.isEmpty) {
      errorMessage = 'Please confirm your password';
    } else if (passwordController.text != confirmPasswordController.text) {
      errorMessage = 'Passwords do not match';
    }

    if (errorMessage != null) {
      CommonAlert.show(
        context: context,
        title: 'Invalid',
        message: errorMessage,
        candelText: null,
        // onConfirm: () => Navigator.pop(context),
      );
      return false;
    }
    return true;
  }
}
