import 'package:flutter/material.dart';

class NormalScreen extends StatefulWidget {
  const NormalScreen({super.key});

  @override
  State<NormalScreen> createState() => _NormalScreenState();
}

class _NormalScreenState extends State<NormalScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.amber.shade50,
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.amber,
                border: Border.all(color: Colors.black, width: 2.0),
              ),
              width: 500,
              height: 200,
              child: Text(
                'This is a normal container\nw: 500\nh: 200, fontSize: 30',
                style: TextStyle(fontSize: 30, color: Colors.black),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            // square box
            Container(
              decoration: BoxDecoration(
                color: Colors.amberAccent,
                border: Border.all(color: Colors.black, width: 2.0),
              ),
              width: 200,
              height: 200,
              child: Text(
                'This is a normal square box\nw: 200',
                style: TextStyle(fontSize: 30, color: Colors.black),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            // circle
            Container(
              decoration: BoxDecoration(
                color: Colors.amber,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black, width: 2.0),
              ),
              width: 200,
              height: 200,
              child: Text(
                'This is a normal circle\nw: 200\nh: 200',
                style: TextStyle(fontSize: 30, color: Colors.black),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 20),
            // text
            Text(
              'This is a normal text with font size 40',
              style: TextStyle(fontSize: 40, color: Colors.black),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
