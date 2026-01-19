import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Curriculum Vitae',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const CVScreen(), //Pantalla principal
    );
  }
}

// Pantalla principal del CV
class CVScreen extends StatefulWidget {
  const CVScreen({super.key});

  @override
  State<CVScreen> createState() => _CVScreenState(); // Crea el estado del StatefulWidget
}

// StatefulWidget → permite tener estado local (ejemplo con Dropdown)
class _CVScreenState extends State<CVScreen> {
  // Estado local: valor seleccionado en el Dropdown
  String selectedSkill = "Flutter";
  Color colorElevatedButton = Colors.green; // Color inicial del ElevatedButton

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mi CV en Flutter"), //Cabecera
      ),


      backgroundColor: Colors.grey, // Color de fondo de la pantalla


      body: ListView( // Lista de widgets en el cuerpo de la pantalla
        children: [
          Stack( // Stack para superponer imagen y nombre
            alignment: Alignment.center,
            children: [
              Container( // contenedor para nombre e imageNn de perfil
                height: 150,
                color: Colors.purpleAccent,
              ),
              const CircleAvatar(radius: 50),
              const Positioned(
                child: Text(
                  "Miguel Souto",
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.indigo,
                  ),
                ),
              ),
            ],
          ),


          const SizedBox(height: 20), // Box (espacio vertical entere widgetets) para Imagen de perfil
          Image.asset(
            "assets/imagenes/perfil1.png",
            width: 100, // Anchura de la imagen
            height: 100 // Altura de la imagen
          ), 


          const SizedBox(height: 20), // Box (espacio vertical entere widgetets) para email y teléfono
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              Column(
                children: [Icon(Icons.email), Text("miguelsouto@gmail.com")],
              ),
              Column(children: [Icon(Icons.phone), Text("+34 981 123 456")]),
            ],
          ),


          const SizedBox(height: 20), // Box (espacio vertical entere widgetets) para Experiencia labolral
          Container( 
            color: Colors.amberAccent,
            child: Text(
              "Experiencia: \n- Proyecto Flutter\n- Desarollo Dart \n- Desarollo de interfaces",
            ),
          ),


          const SizedBox(height: 20), // Box (espacio vertical entere widgetets) para Estudios realizados
          SizedBox( // Lista de estudios realizados
            child: ListView.builder( // Lista dinámica
              shrinkWrap: true, // Ajusta el tamaño al contenido
              itemCount: 3, // Número de elementos en la lista
              itemBuilder: (context, index) { // Constructor de cada elemento
                final estudios = [ // Lista de estudios
                  "Ciclo superior",
                  "Especialización ciberseguridad",
                  "Modulo Interfaces",
                ];
                return ListTile( // Elemento de la lista
                  leading: const Icon(Icons.school), // Icono al inicio del elemento
                  title: Text(estudios[index]), // Texto del elemento
                );
              },
            ),
          ),


          const SizedBox(height: 20), // Box (espacio vertical entere widgetets) para Dropdown de habilidades
          DropdownButton<String>( // Dropdown lista desplegabe para seleccionar nivel de habilidad
            onChanged: (String? newValue) {},
            items: const [
              DropdownMenuItem( // Elemento del Dropdown
                value: "Nivel medio",
                child: Text("Nivel medio"),
              ),
              DropdownMenuItem( // Elemento del Dropdown
                value: "Nivel medio",
                child: Text("Nivel medio"),
              ),
              DropdownMenuItem( 
                value: "Nivel medio",
                child: Text("Nivel medio"),
              ),
            ],
          ),


          const SizedBox(height: 20), // Box (espacio vertical entere widgetets) para ElevatedButton
          ElevatedButton( // Botón que cambia de color al pulsarlo
            style: ElevatedButton.styleFrom(backgroundColor: colorElevatedButton),
            onPressed: () { // Cambia el color del botón al pulsarlo
              setState(() {// Actualiza el estado local
                 colorElevatedButton = (colorElevatedButton == Colors.green) // Alterna entre verde y rojo
                    ? Colors.red
                    : Colors.green;
              });
            },
            child: const Text("Cambiar color"), // Texto del botón
          ),

          
        ],
      ),
    );
  }
}
