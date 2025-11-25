import 'package:flutter/material.dart';
import 'package:flutter_application_1/basedatos/basedatoshelper.dart';
import 'dart:math';

class Mostrar extends StatefulWidget {
  const Mostrar({super.key});

  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}

class Clase extends State<Mostrar>{
  List<Map<String, dynamic>> usuarios = [];
  String nombre = "";
  int color1=0;
  int color2=0;
  int color3=0;

  @override
  void initState() { //el initState es para que se ejecute sirve para inicializar el estado
    super.initState();
    cargarDatos();
  }

  void cargarDatos() async { // async para que se ejecute en segundo plano
    List<Map<String, dynamic>> datos = await Basedatoshelper().obtenerUsuario();
    setState(() {
      usuarios = datos; //aqui la variable usuarios recibe el total de usuarios
      print('La lista tiene: ${usuarios}');
    });
    //print("Usuarios cargados: ${usuarios.length}");
  }

  void eliminar(int id) async{
     await Basedatoshelper().eliminar(id);
     cargarDatos();
  }
  void _eliminar(int id){
    eliminar(id);
  }

  void _modificar(int id, String usuario, String password){
    // Implementar la lógica de modificación aquí
    TextEditingController usuarioNuevo = TextEditingController();
    TextEditingController passwordNuevo = TextEditingController();

    showDialog(
      context: context, 
      builder: (context) {
        return AlertDialog(
          title: Text('Modificar usuario'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                TextField(
                  controller: usuarioNuevo,
                  decoration: InputDecoration(
                    labelText: "Nuevo usuario",                   
                  ),
                ),
                TextField(
                  controller: passwordNuevo,
                  decoration: InputDecoration(
                    labelText: "Nuevo password",                   
                  ), 
                  obscureText: true,
                ),

              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: ()async{
                await Basedatoshelper().modificar(id, usuarioNuevo.text, passwordNuevo.text);
                cargarDatos();
                Navigator.pop(context);
              },
              child: Text('Guardar'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancelar'),
            ),
          ],
        );
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mostrar datos'),
        backgroundColor: const Color.fromARGB(255, 97, 71, 212),
        centerTitle: true,
      ),

      body: usuarios.isEmpty
        ? Center(child: Text('Base de datos vacía'))
        : ListView.builder(
          itemCount: usuarios.length,
          itemBuilder: (context, index){
            nombre = usuarios[index]['usuario'][0] ?? "";
            color1 = Random().nextInt(10)*11;
            color2 = Random().nextInt(10)*5;
            color3 = Random().nextInt(10)*7;
            return ListTile(
              leading: CircleAvatar(
                //backgroundColor:  Color.fromARGB(0, 0, 0, 0),
                child: Text(nombre.toUpperCase(),
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                ),
                ),
              ),
              title: Text(usuarios[index]['usuario']),
              subtitle: Text(usuarios[index]['password']),
              trailing: Wrap(
                direction: Axis.vertical,
                children: [
                  IconButton(
                    onPressed:(){ 
                      _eliminar(usuarios[index]['id']);
                    }, 
                    icon: Icon(Icons.delete),
                  ),
                  IconButton(
                    onPressed:(){ 
                      _modificar(usuarios[index]['id'], usuarios[index]['usuario'], usuarios[index]['password']);
                    }, 
                    icon: Icon(Icons.update),
                  ),
                ],
              ),
            );
          },
        ),
    );
  }
}