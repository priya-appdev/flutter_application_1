import 'package:flutter/material.dart';
import 'package:flutter_application_1/common/widgets/custom_header.dart';
import 'package:flutter_application_1/common/widgets/custom_textfileds.dart';

class Createnewpassword extends StatefulWidget {
  const Createnewpassword({super.key});

  @override
  State<Createnewpassword> createState() => _Createnewpassword();
}

class _Createnewpassword extends State<Createnewpassword> {

  final TextEditingController newPassword = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();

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
              'Create Password',
              style: TextStyle(
                color: Colors.yellow,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.none,
              ),
            ),
            SizedBox(height: 5),
            const Text(
              'Enter your new and retype password',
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
            hintText: 'Enter new password',
            prefixIcon: Icon(Icons.lock),
            controller: newPassword,
            obscureText: true,
          ),
          SizedBox(height: 15),
          CustomTextField(
            hintText: 'Enter confirm password',
            prefixIcon: Icon(Icons.lock),
            controller: confirmPassword,
            obscureText: true,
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
              Navigator.popUntil(context, ModalRoute.withName('/login'));
            },
            child: const Text(
              'Submit',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }
}
