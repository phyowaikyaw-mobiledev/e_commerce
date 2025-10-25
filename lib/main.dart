import 'dart:convert';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tutorial/screens/home/grid_view_screen.dart';
import 'package:flutter_tutorial/screens/home/home_screen.dart';
import 'package:flutter_tutorial/sign_in_screen.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import 'contact_screen.dart';
import 'firebase_options.dart';
import 'layout_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await FirebaseMessaging.instance.requestPermission(
    alert: true,
    announcement: true,
    badge: true,
    carPlay: true,
    criticalAlert: true,
    provisional: true,
    sound: true,
  );
  FirebaseMessaging.instance.subscribeToTopic('news');
  // String? fcmToken = await FirebaseMessaging.instance.getToken();
  // print(fcmToken);
  runApp(const MyHome());
}

class MyHome extends StatelessWidget {
  const MyHome({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      color: Colors.amber,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 2,
        ),
        appBarTheme: AppBarTheme(
          color: Colors.amber,
          centerTitle: true,
          elevation: 0,
          titleTextStyle: TextStyle(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
          iconTheme: IconThemeData(
            color: Colors.white,
          ),
        ),
      ),
      home: LayoutScreen(),
    );
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  List<Map<String, dynamic>>? movies;
  bool isError = false;

  void fetchMovieList() async {
    var response = await http.get(
      Uri.https("imdb236.p.rapidapi.com", '/api/imdb/top250-movies'),
      headers: {
        "x-rapidapi-host": "imdb236.p.rapidapi.com",
        "x-rapidapi-key": "26540c34b8msh4d36c316af792acp1dd059jsna3e09db7c7aa",
      },
    );
    if (response.statusCode == 200) {
      List<dynamic> result = jsonDecode(response.body);
      //List<dynamic> to List<Map<String, dynamic>>
      //dynamic to Map<String, dynamic> in Array
      List<Map<String, dynamic>> data = result.map((dynamic i) => i as Map<String, dynamic>).toList();
      movies = [];
      movies = data;
      setState(() {
        movies;
      });
    } else {
      setState(() {
        isError = true;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    //Start Process
    fetchMovieList();
    //End Process
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          title: const Text("Movie App"),
          centerTitle: true,
          backgroundColor: Colors.red,
        ),
        body: movies == null
            ? const Center(
                child: SizedBox(
                  width: 50,
                  height: 50,
                  child: CircularProgressIndicator(),
                ),
              )
            : ListView(
                padding: const EdgeInsets.all(10),
                children: [
                  for (int i = 0; i < movies!.length; i++)
                    Card(
                      color: Colors.white,
                      child: ListTile(
                        title: Text(movies![i]['primaryTitle']),
                        subtitle: Text(
                          movies![i]['description'],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios_outlined),
                      ),
                    ),
                ],
              ),
      ),
    );
  }
}
