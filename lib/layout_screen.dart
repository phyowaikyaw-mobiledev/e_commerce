import 'package:flutter/material.dart';
import 'package:flutter_tutorial/screens/home/home_screen.dart';
import 'package:flutter_tutorial/screens/more/more_product_screen.dart';
import 'package:flutter_tutorial/screens/notification/notification_screen.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> with SingleTickerProviderStateMixin {
  int pageIndex = 0;
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 4, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // body: pages[pageIndex],
      body: TabBarView(
        controller: tabController,
        children: [
          const HomeScreen(),
          const MoreProductScreen(),
          const NotificationScreen(),
          Container(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: pageIndex,
          onTap: (pageNo) {
            setState(() {
              pageIndex = pageNo;
              tabController.index = pageNo;
            });
          },
          selectedItemColor: Colors.orange,
          unselectedItemColor: Colors.grey,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.menu), label: "More"),
            BottomNavigationBarItem(icon: Icon(Icons.notifications), label: "Notification"),
            BottomNavigationBarItem(icon: Icon(Icons.account_circle), label: "Profile"),
          ]),
    );
  }
}
