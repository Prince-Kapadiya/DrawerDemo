import 'package:flutter/material.dart';
import 'package:flutter_application_25dravar/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Drawer Demo',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Drawer App")),
      drawer: Drawer(
        child: ListView(
          children: [
            const UserAccountsDrawerHeader(
              currentAccountPicture: CircleAvatar(
                backgroundImage: NetworkImage(
                  "https://t4.ftcdn.net/jpg/03/43/41/53/360_F_343415308_1kChY3vUU3W6a7BJlyyp4RAeXeQx86e0.jpg",
                ),
              ),
              accountEmail: Text('prince@gmail.com'),
              accountName: Text(
                ' kapadiya prince',
                style: TextStyle(fontSize: 24.0),
              ),
              arrowColor: Colors.white,
              decoration: BoxDecoration(
                color: Color.fromARGB(221, 157, 136, 136),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Home"),
              onTap: () {
                Navigator.push(
                  context,
                  (MaterialPageRoute(builder: (context) => Home())),
                );
              },
            ),
            const ListTile(
              leading: Icon(Icons.account_box),
              title: Text("About"),
            ),
            const ListTile(
              leading: Icon(Icons.contact_mail),
              title: Text("Contact"),
            ),
          ],
        ),
      ),
      body: const Center(child: Text("Welcome to the Drawer Demo!")),
    );
  }
}
