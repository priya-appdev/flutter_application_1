import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/custom_header.dart';
import 'package:flutter_application_1/widgets/custom_textfileds.dart';

class UpdateProfilePage extends StatefulWidget {
  const UpdateProfilePage({super.key});

  @override
  State<UpdateProfilePage> createState() => _UpdateProfilePage();
}

class _UpdateProfilePage extends State<UpdateProfilePage> {
  final TextEditingController firstName = TextEditingController();
  final TextEditingController lastName = TextEditingController();
  final TextEditingController emailAddress = TextEditingController();
  final TextEditingController oldPassword = TextEditingController();
  final TextEditingController newPassword = TextEditingController();
  final TextEditingController retypePassword = TextEditingController();
  bool ischecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // CustomHeader(
          //   child: Padding(
          //     padding: EdgeInsets.fromLTRB(15, 70, 15, ),
          //     child: Row(
          //       children: [
          //         IconButton(
          //           padding: EdgeInsets.zero,
          //           onPressed: () => Navigator.pop(context),
          //           icon: const Icon(Icons.arrow_back, color: Colors.white),
          //         ),

          //         Expanded(
          //           child: const Center(
          //             child: Text(
          //               'Profile',
          //               style: TextStyle(fontSize: 18, color: Colors.white),
          //             ),
          //           ),
          //         ),
          //       ],
          //     ),
          //   ),
          // ),
          buildHeader(),
          SizedBox(height: 15),
          Expanded(child: buildCustomTextfiled()),
        ],
      ),
    );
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
              'Profile',
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
              ),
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
              controller: firstName,
            ),
            SizedBox(height: 15),
            CustomTextField(
              hintText: "Enter last name",
              prefixIcon: Icon(Icons.person),
              controller: lastName,
            ),
            SizedBox(height: 15),
            CustomTextField(
              hintText: "Enter email address",
              prefixIcon: Icon(Icons.email),
              controller: emailAddress,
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
                controller: oldPassword,
                obscureText: true,
              ),
              SizedBox(height: 15),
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
                controller: retypePassword,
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
}
