import 'package:appteste/app_drawer.dart';
import 'package:appteste/cliente.dart';
import 'package:flutter/material.dart';

class GridPage extends StatefulWidget {
  const GridPage({super.key});

  @override
  State<GridPage> createState() => _GridPageState();
}

class _GridPageState extends State<GridPage> {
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
      body: GridView.builder(
        itemCount: clientes.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2
        ),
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
