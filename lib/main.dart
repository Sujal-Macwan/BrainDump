import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MyApp());
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> thoughts = []; // List to store thoughts
  int counter = 0; // Counter variable
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("BrainDump"),
        actions: [
          IconButton(
            icon: Icon(Icons.lock),
            onPressed: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text("Lock button pressed")));
            },
          ),
        ],
      ),
      body: thoughts.isEmpty
          ? Center(
              child: Text(
                "No thoughts yet!\nTap the + button to add one.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: thoughts.length,
              itemBuilder: (context, index) {
                return ListTile(title: Text(thoughts[index]));
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newThought = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddThoughtScreen()),
          );

          if (newThought != null && newThought.toString().trim().isNotEmpty) {
            setState(() {
              thoughts.add(newThought);
            });
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "BrainDump",
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: ThemeData.dark(),
      home: LockScreen(),
    );
  }
}

class AddThoughtScreen extends StatefulWidget {
  const AddThoughtScreen({super.key});

  @override
  AddThoughtScreenState createState() => AddThoughtScreenState();
}

class AddThoughtScreenState extends State<AddThoughtScreen> {
  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Thought")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: controller,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "Write your thought here...",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, controller.text);
              },
              child: Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});

  @override
  LockScreenState createState() => LockScreenState();
}

class LockScreenState extends State<LockScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final String _correctPassword = "1234"; // You can change this

  String errorMessage = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Enter Password")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(
                hintText: "Enter password",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_passwordController.text == _correctPassword) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                  );
                } else {
                  setState(() {
                    errorMessage = "Wrong password! Try again.";
                  });
                }
              },
              child: Text("Submit"),
            ),
            SizedBox(height: 20),
            Text(errorMessage, style: TextStyle(color: Colors.red)),
          ],
        ),
      ),
    );
  }
}
