import 'package:flutter/material.dart';

class PackageView extends StatefulWidget {

  final String title;
  final String value;

  const PackageView({
    super.key,
    required this.title,
    required this.value
  });


  @override
  State<PackageView> createState() => _PackageView();
}

class _PackageView extends State<PackageView> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.grey.shade500),
        ),
        child: InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text("150.0", style: TextStyle(fontSize: 17)),
                  Expanded(child: SizedBox()),
                  _buildInfo('Validity', '15 days'),
                  Expanded(child: SizedBox()),
                  _buildInfo('Data', '3 GB'),
                  Expanded(child: SizedBox()),
                  const Center(
                    child: Icon(
                      Icons.arrow_back,
                      size: 20,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfo(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 18)),
        const SizedBox(height: 2),
        Text(value, style: const TextStyle(fontSize: 15)),
      ],
    );
  }
}
