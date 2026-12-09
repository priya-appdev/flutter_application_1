import 'package:flutter/material.dart';

import '../../../common/widgets/custom_header.dart';
import '../../../common/widgets/custom_textfileds.dart';
import '../../../common/widgets/common_alert.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPassword();
}

class _ForgotPassword extends State<ForgotPassword> {
  final TextEditingController emailAddressController = TextEditingController();

  @override
  void dispose() {
    emailAddressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          buildHeader(),
          const SizedBox(height: 20),
          Expanded(child: buildBottomview()),
        ],
      ),
    );
  }

  Widget buildHeader() {
    return CustomHeader(
      child: Padding(
        padding: EdgeInsets.fromLTRB(15, 50, 15, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Transform.translate(
              offset: Offset(-10, 0),
              child: IconButton(
                padding: EdgeInsets.zero,
                constraints: BoxConstraints(),
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.arrow_back, color: Colors.white, size: 30),
              ),
            ),
            SizedBox(height: 20),
            const Text(
              'Forgot password',
              style: TextStyle(
                color: Colors.yellow,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.none,
              ),
            ),
            SizedBox(height: 5),
            const Text(
              'Enter your email and OTP will receive to your email id',
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.none,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildBottomview() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          CustomTextField(
            hintText: 'Enter email address',
            prefixIcon: Icon(Icons.email),
            controller: emailAddressController,
          ),
          SizedBox(height: 20),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Colors.amber,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(25)),
              ),
              minimumSize: const Size(double.infinity, 50),
            ),
            onPressed: () {
              Navigator.pushNamed(context, '/otppassword');
            },
            child: const Text(
              'Send OTP',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }

  bool validateForgotPassword() {
    String? errorMessage;

    if (emailAddressController.text.trim().isEmpty) {
      errorMessage = 'Please enter email address';
    } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$')
        .hasMatch(emailAddressController.text.trim())) {
      errorMessage = 'Please enter valid email address';
    }

    if (errorMessage != null) {
      CommonAlert.show(
        context: context,
        title: 'Invalid',
        message: errorMessage,
        candelText: null,
      );
      return false;
    }
    return true;
  }
}
