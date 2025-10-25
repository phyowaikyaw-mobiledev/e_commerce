import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notification"),
      ),
      body: ListView(
        children: [
          for (int i = 0; i < 20; i++)
            ListTile(
              title: Text("Notification $i"),
              subtitle: Text("Notification Description - $i"),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
        ],
      ),
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}
