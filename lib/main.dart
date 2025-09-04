import 'package:appteste/grid_page.dart';
import 'package:appteste/home.page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      ),
      
      routes:{
        '/':(context) => HomePage(),
        '/grid': (context) => GridPage()
      }
    );
  }
}

class MyHomePage extends StatefulWidget {
  //pode usar o setState
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int num = 0;
  Color cores = Colors.amberAccent;
  TextEditingController textEC = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('titulo', style: TextStyle(color: Colors.red)),
        centerTitle: true,
        backgroundColor: Colors.grey,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            Text('MENU'),
            ElevatedButton(onPressed: () {}, child: Text('Botao')),
          ],
        ),
      ), //tres botoes
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Meu texto', style: TextStyle(fontSize: 33.5)),
              Text('segundo texto'),
              SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    cores = Colors.blue;
                  });
                },
                icon: Icon(Icons.key),
                label: Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Text('botao', style: TextStyle(color: Colors.blue)),
                ),
              ),

              ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    cores = const Color.fromARGB(255, 240, 105, 179);
                    num += 5;
                  });
                },
                icon: Icon(Icons.home),
                label: Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Text('botao', style: TextStyle(color: Colors.blue)),
                ),
              ),

              SizedBox(height: 20),
              Container(
                height: 100,
                width: 100,
                color: cores,
                child: Center(child: Text('Caixa')),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: 200,
                child: TextField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
