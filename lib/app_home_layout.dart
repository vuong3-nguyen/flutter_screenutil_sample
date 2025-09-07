import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppHomeLayout extends StatefulWidget {
  const AppHomeLayout({super.key});

  @override
  State<AppHomeLayout> createState() => _AppHomeLayoutState();
}

class _AppHomeLayoutState extends State<AppHomeLayout> {
  int _selectedIndex = 0;
  bool enableSuMixin = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Enable SU Mixin', style: TextStyle(fontSize: 40.sp)),
              Switch(
                value: enableSuMixin,
                onChanged: (value) {
                  setState(() {
                    enableSuMixin = value;
                  });
                },
              ),
            ],
          ),
        ],
      ),
      body: Row(
        children: [
          NavigationRail(
            labelType: NavigationRailLabelType.all,
            onDestinationSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            destinations: [
              NavigationRailDestination(
                icon: Icon(Icons.account_circle_outlined),
                label: Text('User'),
              ),
              // notification
              NavigationRailDestination(
                icon: Icon(Icons.notifications),
                label: Text('Notifications'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.settings_outlined),
                label: Text('Settings'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.search),
                label: Text('Search'),
              ),
            ],
            selectedIndex: _selectedIndex,
          ),
          Expanded(
            child: Container(
              color: Colors.grey.shade200,
              child: ScrollConfiguration(
                behavior: MyCustomScrollBehavior(),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // banner
                      enableSuMixin
                          ? _BannerWidgetWithSU()
                          : const _BannerWidget(),
                      // horizontal list apps
                      enableSuMixin
                          ? _HorizontalListWithSUWidget()
                          : const _HorizontalListWidget(),
                      // news grid (cards)
                      enableSuMixin
                          ? _NewsGridWithSUWidget()
                          : const _NewsGridWidget(),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Main Content here
        ],
      ),
    );
  }
}

class _BannerWidget extends StatelessWidget {
  const _BannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    print('_BannerWidget build');
    return Container(
      width: 0.8.sw,
      height: 800.h,
      margin: REdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blueAccent,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Center(
        child: Text(
          'Banner Area\nWidth: 0.8.sw = ${0.8.sw}\nHeight: 800.h = ${800.h}',
          style: TextStyle(fontSize: 60.sp, color: Colors.white),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class _BannerWidgetWithSU extends StatelessWidget with SU {
  const _BannerWidgetWithSU({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 0.8.sw,
      height: 800.h,
      margin: REdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blueAccent,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Center(
        child: Text(
          'Banner Area with SU \nWidth: 0.8.sw = ${0.8.sw}\nHeight: 800.h = ${800.h}',
          style: TextStyle(fontSize: 60.sp, color: Colors.white),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class _HorizontalListWidget extends StatelessWidget {
  const _HorizontalListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: REdgeInsets.symmetric(horizontal: 16, vertical: 50),
      child: Row(
        children: [
          for (int i = 0; i < 10; i++)
            Container(
              width: 640.w,
              height: 180.h,
              margin: REdgeInsets.only(right: 40),
              decoration: BoxDecoration(
                color: Colors.greenAccent,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Center(
                child: Text(
                  'App ${i + 1}\nWidth: 640.w = ${640.w}\nHeight: 180.h = ${180.h}',
                  style: TextStyle(fontSize: 40.sp, color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _HorizontalListWithSUWidget extends StatelessWidget with SU {
  const _HorizontalListWithSUWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: REdgeInsets.symmetric(horizontal: 16, vertical: 50),
      child: Row(
        children: [
          for (int i = 0; i < 10; i++)
            Container(
              width: 640.w,
              height: 180.h,
              margin: REdgeInsets.only(right: 40),
              decoration: BoxDecoration(
                color: Colors.greenAccent,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Center(
                child: Text(
                  'App ${i + 1}\nWidth: 640.w = ${640.w}\nHeight: 180.h = ${180.h}',
                  style: TextStyle(fontSize: 40.sp, color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _NewsGridWidget extends StatelessWidget {
  const _NewsGridWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.all(16),
      child: GridView.extent(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        maxCrossAxisExtent: 1000.w, // giá trị cứng, ví dụ: 300px
        mainAxisSpacing: 16.w,
        crossAxisSpacing: 16.h,
        children: List.generate(8, (index) {
          return Card(
            color: Colors.grey.shade800,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Center(
              child: Text(
                'News ${index + 1}',
                style: TextStyle(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _NewsGridWithSUWidget extends StatelessWidget with SU {
  const _NewsGridWithSUWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.all(16),
      child: GridView.extent(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        maxCrossAxisExtent: 1000.w, // giá trị cứng, ví dụ: 300px
        mainAxisSpacing: 16.w,
        crossAxisSpacing: 16.h,
        children: List.generate(8, (index) {
          return Card(
            color: Colors.grey.shade800,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Center(
              child: Text(
                'News ${index + 1}',
                style: TextStyle(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          );
        }),
      ),
    );
  }
}

class MyCustomScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.stylus,
    PointerDeviceKind.unknown,
  };
}
