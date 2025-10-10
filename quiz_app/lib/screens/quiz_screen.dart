import 'package:flutter/material.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  Color clr = Colors.grey;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: <Widget>[
          Card(
            child: ListTile(
              title: Text('One-line ListTile'),
              tileColor: Colors.grey,
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.heat_pump_rounded),
              title: Text('One-line with leading widget'),
              tileColor: Colors.grey,
            ),
          ),
          Card(
            child: ListTile(
              title: Text("3rd panel!"),
              trailing: Icon(Icons.circle),
              tileColor: Colors.grey,
            ),
          ),
          Card(
            child: ListTile(
              title: Text("4th tile"),
              hoverColor: Colors.amberAccent,
              tileColor: clr,
              onTap: () {
                setState(() {
                  clr = const Color.fromARGB(255, 255, 68, 68);
                });
              },
            ),
          ),
          Card(child: Text("cccccccc")),
          Center(child: Text("end text")),
        ],
      ),
    );
  }
}
