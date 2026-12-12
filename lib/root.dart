import 'package:flutter/material.dart';
import 'package:strivo/core/widgets/custom_nav_bar.dart';
import 'package:strivo/features/home/presentation/views/home_view.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  int currentIndex = 0;

  final List<Widget> pages =  [
  HomeView(),
    Center(child: Text('Workout', style: TextStyle(color: Colors.white))),
    Center(child: Text('AI Coach', style: TextStyle(color: Colors.white))),
    Center(child: Text('Nutrition', style: TextStyle(color: Colors.white))),
    Center(child: Text('Profile', style: TextStyle(color: Colors.white))),
  ];

 @override
Widget build(BuildContext context) {
  final media = MediaQuery.of(context);
  final barHeight = 75 + media.padding.bottom; // 75 = ارتفاع الـ bar
  final keyboardOpen = media.viewInsets.bottom > 0;

  return Scaffold(
    extendBody: true, 
    body: Padding(
      padding: EdgeInsets.only(bottom: keyboardOpen ? 0 : barHeight),
      child: Builder(
        builder: (context) => MediaQuery.removePadding(
          context: context,
          removeBottom: true, // عشان ميبقاش فيه مسافة زيادة
          child: IndexedStack(
            index: currentIndex,
            children: pages,
          ),
        ),
      ),
    ),
    bottomNavigationBar: CustomBottomNavBar(
      currentIndex: currentIndex,
      onTap: (index) => setState(() => currentIndex = index),
    ),
  );
}
}