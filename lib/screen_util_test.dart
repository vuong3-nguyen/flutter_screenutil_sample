import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScreenUtilTest extends StatefulWidget {
  const ScreenUtilTest({super.key});

  @override
  State<ScreenUtilTest> createState() => _ScreenUtilTestState();
}

class _ScreenUtilTestState extends State<ScreenUtilTest> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.lightBlueAccent.shade100,
      child: Column(
        children: [
          // rectangle box
          Container(
            decoration: BoxDecoration(
              color: Colors.lightBlue,
              border: Border.all(color: Colors.black, width: 2.0.sp),
            ),
            width: 500.w,
            height: 200.h,
            child: Text(
              'w: 500.w = ${500.w}\nh: 200.h = ${200.h}, 30.sp = ${30.sp}',
              style: TextStyle(fontSize: 30.sp, color: Colors.white),
              textAlign: TextAlign.center,
            ),
          ),
          20.verticalSpace,
          // square box
          Container(
            decoration: BoxDecoration(
              color: Colors.lightBlueAccent,
              border: Border.all(color: Colors.black, width: 2.0.sp),
            ),
            width: 200.w,
            height: 200.w,
            child: Text(
              'w: 200.w = ${200.w}',
              style: TextStyle(fontSize: 30.sp, color: Colors.white),
              textAlign: TextAlign.center,
            ),
          ),
          20.verticalSpace,
          // circle
          Container(
            decoration: BoxDecoration(
              color: Colors.lightBlue,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.black, width: 2.0.sp),
            ),
            width: 200.w,
            height: 200.w,
            child: Text(
              'w: 200.w = ${200.w}\nh: 200.w = ${200.w}',
              style: TextStyle(fontSize: 30.sp, color: Colors.white),
              textAlign: TextAlign.center,
            ),
          ),
          20.verticalSpace,
          // text
          Text(
            'This is a text with 40.sp = ${40.sp}',
            style: TextStyle(fontSize: 40.sp, color: Colors.black),
          ),
          20.verticalSpace,
          _UnderscoreWidget(),
        ],
      ),
    );
  }
}

class _UnderscoreWidget extends StatelessWidget {
  const _UnderscoreWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.red,
      width: 500.w,
      height: 200.h,
      child: Text(
        'w: 500.w = ${500.w}\nh: 200.h = ${200.h},',
        style: TextStyle(fontSize: 20.sp, color: Colors.white),
        textAlign: TextAlign.center,
      ),
    );
  }
}
