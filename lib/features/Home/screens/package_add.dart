import 'package:flutter/material.dart';
import 'package:flutter_application_1/common/widgets/custom_header.dart';

class PackageAdd extends StatefulWidget {
  const PackageAdd({super.key});

  @override
  State<PackageAdd> createState() => _PackageAdd();
}

class _PackageAdd extends State<PackageAdd> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Column(children: [buildCustomHeader()]));
  }

  Widget buildCustomHeader() {
    return CustomHeader(
      child: Padding(
        padding: EdgeInsets.fromLTRB(15, 50, 15, 20),
        child: Row(
          children: [
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: Icon(Icons.arrow_back, size: 30, color: Colors.white),
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.abc, color: Colors.white, size: 35),
                SizedBox(width: 15),
                Text(
                  'India',
                  style: TextStyle(fontSize: 15, color: Colors.white),
                ),
              ],
            ),
            Spacer(),
            Icon(Icons.car_crash_outlined, size: 30, color: Colors.white),
          ],
        ),
      ),
    );
  }

  Widget buildBottomView() {
    return Card(
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 4 / 3,
            child: Image.asset(
              'assets/images/product.png',
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(height: 15),
          Row(
            children: [
              Text('Qty', style: TextStyle(fontSize: 18, color: Colors.black)),
              Spacer(),
              IconButton(
                onPressed: () {
                  setState(() {
                    quantity = quantity + 1;
                  });
                },
                icon: Icon(Icons.plus_one, size: 30, color: Colors.black),
              ),
              SizedBox(width: 10),
              Text('$quantity', style: TextStyle(fontSize: 18)),
              SizedBox(width: 10),
              IconButton(
                onPressed: () {
                  setState(() {
                    quantity = quantity - 1;
                  });
                },
                icon: Icon(
                  Icons.exposure_minus_1,
                  size: 30,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
