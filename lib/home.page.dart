import 'package:appteste/app_drawer.dart';
import 'package:appteste/cliente.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final clientes = [
    Cliente('fulano de um', 20),
    Cliente('fulano de dois', 50),
    Cliente('fulano de três', 25),
    Cliente('fulano de quato', 2),
    Cliente('fulano de cinco', 200),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('clientes')),
      drawer: AppDrawer(),
      body: ListView.builder(
        itemCount: clientes.length,
        itemBuilder: (_, int index)=> Card(
          child: ListTile(
            title: Text(clientes[index].nome),
            leading: Text(clientes[index].idade.toString()),
            trailing: IconButton(onPressed: (){
              setState(() {
                   clientes[index].aniversario();
              });
            }, 
            icon: Icon(Icons.add),
          ),
        ),
      ),
    ));
  }
}
