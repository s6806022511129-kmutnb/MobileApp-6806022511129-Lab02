import 'package:material_ui/material_ui.dart';

void main() {
  // print("Hello World!");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "My App",
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const new({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Hello World")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "มีลิง กี่ตัว ???",
              style: TextStyle(
                fontSize: 40,
                color: const Color.fromARGB(255, 233, 157, 33),
              ),
            ),
            Text(
              count.toString(),
              style: TextStyle(
                fontSize: 40,
                color: const Color.fromARGB(255, 233, 157, 33),
              ),
            ),
            Image(
              image: NetworkImage(
                "https://media1.tenor.com/m/hxY0c0sHYx0AAAAC/monkey-thinking-monkey.gif",
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            count++;
          });
        },
        child: Icon(Icons.add_rounded),
      ),
    );
  }
}
