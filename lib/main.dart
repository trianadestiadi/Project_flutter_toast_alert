import 'package:flutter/material.dart';
import 'package:project_toast_alert_dialog/page/beranda_page.dart';
import 'package:project_toast_alert_dialog/page/profile_page.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String summary = "";
  String experience = "";
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),

      home: Scaffold(
        body: [
          BerandaPage(
            onSave: (s, e) {
              setState(() {
                summary = s;
                experience = e;
                currentPage =
                    1; // 🔥 auto pindah ke profile (opsional tapi bagus)
              });
            },
          ),
          ProfilePage(summary: summary, experience: experience),
        ][currentPage],

        bottomNavigationBar: SalomonBottomBar(
          currentIndex: currentPage,
          onTap: (i) {
            setState(() {
              currentPage = i;
            });
          },
          items: [
            SalomonBottomBarItem(
              icon: Icon(Icons.home),
              title: Text("Beranda"),
              selectedColor: Colors.blue,
            ),
            SalomonBottomBarItem(
              icon: Icon(Icons.person),
              title: Text("Profile"),
              selectedColor: Colors.green,
            ),
          ],
        ),
      ),
    );
  }
}
