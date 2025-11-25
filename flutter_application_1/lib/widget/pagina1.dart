

import 'package:flutter/material.dart';
import 'package:flutter_application_1/basedatos/basedatoshelper.dart';
import 'package:flutter_application_1/widget/mostrar.dart';


class Pagina1 extends StatefulWidget{
  const Pagina1({super.key});
  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}

class Clase extends State<Pagina1>{
  TextEditingController usuario = TextEditingController();
  TextEditingController password = TextEditingController();

void agregar()async{ // async para que se ejecute en segundo plano
    String u= usuario.text;
    String p = password.text;
    if(u.isNotEmpty && p.isNotEmpty){
      await Basedatoshelper().insertar(u, p); //aqui el await es para que se espere a que la funcion se complete
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Usuario agregado"),
        backgroundColor: Colors.green,
      ));
      usuario.clear();
      password.clear();
    }else{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Debe llenar todos los campos"),
        backgroundColor: Colors.red,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
   return Scaffold(
    appBar: AppBar(
      title: Text('Pagina 1'),
      backgroundColor: const Color.fromARGB(255, 97, 71, 212),
      centerTitle: true,
    ),

    body: Center(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Card(
          elevation: 10,
          shape: BeveledRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                TextField(
                  controller: usuario,
                  decoration: InputDecoration(
                    labelText: 'Escribe el usuario',
                    border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person),
                  ),
                ),
                SizedBox(height: 15),
                TextField(
                  controller: password,
                  decoration: InputDecoration(
                    labelText: 'Escribe el password',
                    border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.password),
                  ),
                ),
                SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: agregar, 
                    label: Text('Agregar'),
                    icon: Icon(Icons.insert_chart),
                    ),
                ),
                SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: (){
                      Navigator.push(
                        context, 
                        MaterialPageRoute(
                          builder: (context) => Mostrar(),
                          ),
                        );
                      },  
                    label: Text('Mostrar Usuarios'),
                    icon: Icon(Icons.insert_chart),
                  ),
                )

              ],
            ),
          ),
        ),
      ),
    ),
   );
  }
}