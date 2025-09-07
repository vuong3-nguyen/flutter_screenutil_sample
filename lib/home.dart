import 'package:flutter/material.dart';
import 'package:flutter_screenutil_sample/app_home_layout.dart';
import 'package:flutter_screenutil_sample/under_score_test.dart';

import 'normal_screen.dart';
import 'screen_util_test.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter ScreenUtil Example')),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FilledButton.tonalIcon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const AppHomeLayout()),
              );
            },
            label: Text('Check Home Layout'),
            icon: Icon(Icons.home),
          ),
          const SizedBox(height: 10),
          FilledButton.tonalIcon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const UnderScoreParent(),
                ),
              );
            },
            label: Text('Check Uderscore Widget'),
            icon: Icon(Icons.screen_rotation),
          ),
          const SizedBox(height: 10),
          FilledButton.tonalIcon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const Scaffold(
                    body: ScreenUtilTest()
                  ),
                ),
              );
            },
            label: Text('Only ScreenUtil Shapes'),
            icon: Icon(Icons.navigation),
          ),
        ],
      ),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: ScreenUtilTest()),
          Expanded(child: NormalScreen()),
        ],
      ),
    );
  }
}
