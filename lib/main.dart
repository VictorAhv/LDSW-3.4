import 'package:flutter/material.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LDSW Widgets Básicos',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Widgets Básicos en Flutter'),
        ),
        body: const EjemploWidgets(),
      ),
    );
  }
}

class EjemploWidgets extends StatelessWidget {
  const EjemploWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center, // centra los elementos verticalmente
        children: [
          // 📦 Container: cuadro con color y tamaño definidos
          Container(
            width: 200,
            height: 100,
            color: Colors.blueAccent,
            alignment: Alignment.center,
            child: const Text(
              'Container',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),

          const SizedBox(height: 20),

          // 📝 Text: texto simple con estilo
          const Text(
            'Hola, este es un ejemplo de Text',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          // ➡️ Row: elementos en una fila
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.movie, color: Colors.red),
              SizedBox(width: 10),
              Text('Esto es un Row con ícono y texto'),
            ],
          ),

          const SizedBox(height: 20),

          // ⬆️⬇️ Column dentro de otro widget
          Column(
            children: const [
              Text('Primera línea'),
              Text('Segunda línea'),
              Text('Tercera línea'),
            ],
          ),

          const SizedBox(height: 20),

          // 🧱 Stack: elementos superpuestos
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 150,
                height: 150,
                color: Colors.orange,
              ),
              const Text(
                'Stack',
                style: TextStyle(fontSize: 22, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
