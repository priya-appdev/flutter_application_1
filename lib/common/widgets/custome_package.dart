import 'package:flutter/material.dart';

class PackageView extends StatefulWidget {
  final String validity;
  final String data;
  final String price;

  const PackageView({
    super.key,
    required this.validity,
    required this.data,
    required this.price,
  });

  @override
  State<PackageView> createState() => _PackageView();
}

class _PackageView extends State<PackageView> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.grey.shade500),
        ),
        child: InkWell(
          onTap: (){
            Navigator.pushNamed(context, '/packageadd');
          },
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text("\$${widget.price}", style: TextStyle(fontSize: 17)),
                  Expanded(child: SizedBox()),
                  _buildInfo('Validity', widget.validity),
                  Expanded(child: SizedBox()),
                  _buildInfo('Data', widget.data),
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
