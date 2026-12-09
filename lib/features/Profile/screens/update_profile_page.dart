import 'package:flutter/material.dart';

import '../../../common/widgets/custom_header.dart';
import '../../../common/widgets/custom_textfileds.dart';
import '../../../common/service/preference_service.dart';

class UpdateProfilePage extends StatefulWidget {
  const UpdateProfilePage({super.key});

  @override
  State<UpdateProfilePage> createState() => _UpdateProfilePage();
}

class _UpdateProfilePage extends State<UpdateProfilePage> {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailAddressController = TextEditingController();
  final TextEditingController oldPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController retypePasswordController =
      TextEditingController();

  bool ischecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          buildHeader(),
          SizedBox(height: 15),
          Expanded(child: buildCustomTextfiled()),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    getUserdetails();
  }

  @override
  void dispose() {
    
    firstNameController.dispose();
    lastNameController.dispose();
    emailAddressController.dispose();
    oldPasswordController.dispose();
    newPasswordController.dispose();
    retypePasswordController.dispose();
    super.dispose();
  }

  Widget buildHeader() {
    return CustomHeader(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(15, 60, 15, 15),
        child: SizedBox(
          height: 48,
          child: Stack(
            alignment: Alignment.center,
            children: [
              const Text(
                'Update profile',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints(),
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCustomTextfiled() {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(
              hintText: "Enter first name",
              prefixIcon: Icon(Icons.person),
              controller: firstNameController,
            ),
            SizedBox(height: 15),
            CustomTextField(
              hintText: "Enter last name",
              prefixIcon: Icon(Icons.person),
              controller: lastNameController,
            ),
            SizedBox(height: 15),
            CustomTextField(
              hintText: "Enter email address",
              prefixIcon: Icon(Icons.email),
              controller: emailAddressController,
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Transform.translate(
                  offset: Offset(-10, 0),
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    iconSize: 30,
                    onPressed: () {
                      setState(() {
                        ischecked = !ischecked;
                      });
                    },
                    icon: Icon(
                      ischecked
                          ? (Icons.check_circle)
                          : (Icons.radio_button_unchecked),
                    ),
                  ),
                ),

                SizedBox(width: 4),
                Text(
                  'Change password',
                  style: TextStyle(fontSize: 18, color: Colors.black),
                ),
              ],
            ),
            if (ischecked) ...[
              SizedBox(height: 15),
              CustomTextField(
                hintText: 'Enter old password',
                prefixIcon: Icon(Icons.lock),
                controller: oldPasswordController,
                obscureText: true,
              ),
              SizedBox(height: 15),
              CustomTextField(
                hintText: 'Enter new password',
                prefixIcon: Icon(Icons.lock),
                controller: newPasswordController,
                obscureText: true,
              ),
              SizedBox(height: 15),
              CustomTextField(
                hintText: 'Enter confirm password',
                prefixIcon: Icon(Icons.lock),
                controller: retypePasswordController,
                obscureText: true,
              ),
            ],
            SizedBox(height: ischecked ? 20 : 15),
            TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.amber,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {},
              child: Text(
                'Update profile',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> getUserdetails() async {
    final userDetail = await PreferenceService.getUser();
    if (userDetail != null) {
      firstNameController.text = userDetail.firstName;
      lastNameController.text = userDetail.lastName;
      emailAddressController.text = userDetail.emailAddress;
      oldPasswordController.text = userDetail.password;
    }
  }
}
