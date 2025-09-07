import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UnderScoreParent extends StatefulWidget {
  const UnderScoreParent({super.key});

  @override
  State<UnderScoreParent> createState() => _UnderScoreParentState();
}

class _UnderScoreParentState extends State<UnderScoreParent> {
  bool rebuildChild = false;

  @override
  Widget build(BuildContext context) {
    print('ParentWidget build');
    return Scaffold(
      body: Container(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  rebuildChild =
                      !rebuildChild; // rebuild parent when button pressed
                });
              },
              child: const Text('Rebuild parent'),
            ),
            // Widget private tự lấy giá trị responsive, KHÔNG nhận từ parent
            const _PrivateWidget(),
          ],
        ),
      ),
    );
  }
}

class _PrivateWidget extends StatelessWidget {
  const _PrivateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    print('_PrivateWidget build');
    return Container(
      color: Colors.red,
      width: 600.w, // Lấy giá trị responsive trực tiếp
      height: 200.h,
      child: Text(
        'Width 600.w = ${600.w}\nHeight 200.h = ${200.h}',
        style: TextStyle(fontSize: 50.sp, color: Colors.white),
        textAlign: TextAlign.center,
      ),
    );
  }
}
