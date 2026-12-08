import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_1/common/widgets/custom_header.dart';
import 'package:flutter_application_1/common/widgets/custom_textfileds.dart';
import 'package:flutter_application_1/features/Auth/bloc/registration/registration_state.dart';
import 'package:flutter_application_1/features/Auth/bloc/registration/registration_event.dart';
import 'package:flutter_application_1/features/Auth/bloc/registration/registration_bloc.dart';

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
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter first name';
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          CustomTextField(
            hintText: 'Last name',
            prefixIcon: const Icon(Icons.person),
            controller: lastNameController,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter last name';
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          CustomTextField(
            hintText: 'Email address',
            prefixIcon: const Icon(Icons.email),
            controller: emailController,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter email address';
              }
              if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value.trim())) {
                return 'Please enter valid email address';
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          CustomTextField(
            hintText: 'Password',
            prefixIcon: const Icon(Icons.lock),
            controller: passwordController,
            obscureText: true,
            validator: (value){
              if (value == null || value.trim().isEmpty){
                return 'Please enter password';
              }
              if (value.length < 6){
                return 'Please enter atleast 6 characters';
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          CustomTextField(
            hintText: 'Retypepassword',
            prefixIcon: const Icon(Icons.lock),
            controller: confirmPasswordController,
            obscureText: true,
            validator: (value){
              if (value == null || value.trim().isEmpty){
                return 'Retype password is empty';
              }
              if (value.length < 6){
                return 'Please enter atleast 6 characters';
              }
              if (passwordController.text != value){
                return 'Password and Retype password is not match';
              }
              return null;
            },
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
          context.read<RegistrationBloc>().add(
            RegistrationButtonPressed(
              firstname: firstNameController.text,
              lastname: lastNameController.text,
              email: emailController.text,
              password: passwordController.text,
              reTypePassword: confirmPasswordController.text,
            ),
          );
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
}
