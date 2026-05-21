import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// MAIN APP
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

// HOMEPAGE
class HomePage extends StatelessWidget {
  final List<Map<String, dynamic>> menu = [
    {"icon": Icons.person, "title": "Profile"},
    {"icon": Icons.message, "title": "Message"},
    {"icon": Icons.favorite, "title": "Favorite"},
    {"icon": Icons.settings, "title": "Settings"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Widget Layout App"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),

      body: Column(
        children: [

          // HEADER
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            color: Colors.teal,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    size: 50,
                    color: Colors.teal,
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  "Friska Widya Nur",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  "Flutter Developer",
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 20),

          // MENU TITLE
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "Main Menu",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // GRID MENU
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(16),
              itemCount: menu.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.teal.shade100,
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      Icon(
                        menu[index]["icon"],
                        size: 50,
                        color: Colors.teal,
                      ),

                      SizedBox(height: 10),

                      Text(
                        menu[index]["title"],
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}