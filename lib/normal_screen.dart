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
              width: 700,
              height: 400,
              child: Text(
                'This is a normal container\nw: 700\nh: 400, fontSize: 60',
                style: TextStyle(fontSize: 60, color: Colors.black),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 50),
            // square box
            Container(
              decoration: BoxDecoration(
                color: Colors.amberAccent,
                border: Border.all(color: Colors.black, width: 2.0),
              ),
              width: 400,
              height: 400,
              child: Text(
                'This is a normal square box\nw: 400',
                style: TextStyle(fontSize: 30, color: Colors.black),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 50),
            // circle
            Container(
              decoration: BoxDecoration(
                color: Colors.amber,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black, width: 2.0),
              ),
              width: 400,
              height: 400,
              child: Text(
                'This is a normal circle\nw: 400\nh: 400',
                style: TextStyle(fontSize: 30, color: Colors.black),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 50),
            // text
            Text(
              'This is a normal text with font size 80',
              style: TextStyle(fontSize: 80, color: Colors.black),
            ),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
