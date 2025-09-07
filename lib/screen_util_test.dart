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
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            children: [
              // rectangle box
              Container(
                decoration: BoxDecoration(
                  color: Colors.lightBlue,
                  border: Border.all(color: Colors.black, width: 2.0.sp),
                ),
                width: 800.w,
                height: 450.h,
                child: Text(
                  'w: 800.w = ${800.w}\nh: 450.h = ${450.h}, 60.sp = ${60.sp}',
                  style: TextStyle(fontSize: 60.sp, color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
              50.verticalSpace,
              // square box
              Container(
                decoration: BoxDecoration(
                  color: Colors.lightBlueAccent,
                  border: Border.all(color: Colors.black, width: 2.0.sp),
                ),
                width: 400.w,
                height: 400.w,
                child: Text(
                  'w: 400.w = ${400.w}',
                  style: TextStyle(fontSize: 60.sp, color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
              50.verticalSpace,
              // circle
              Container(
                decoration: BoxDecoration(
                  color: Colors.lightBlue,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.black, width: 2.0.sp),
                ),
                width: 400.r,
                height: 400.r,
                child: Text(
                  'radius: 400.r = ${400.r}\n',
                  style: TextStyle(fontSize: 60.sp, color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
              50.verticalSpace,
              // text
              Text(
                'This is a text with 80.sp = ${80.sp}',
                style: TextStyle(fontSize: 80.sp, color: Colors.black),
              ),
              50.verticalSpace,
              _UnderscoreWidget(),
            ],
          ),
        )
    );
  }
}

class _UnderscoreWidget extends StatelessWidget {
  const _UnderscoreWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.red,
      width: 700.w,
      height: 200.h,
      child: Text(
        'w: 700.w = ${700.w}\nh: 200.h = ${200.h},',
        style: TextStyle(fontSize: 40.sp, color: Colors.white),
        textAlign: TextAlign.center,
      ),
    );
  }
}
