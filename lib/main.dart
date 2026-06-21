import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(debugShowCheckedModeBanner: false, home: Inicio());
  }
}

class Inicio extends StatefulWidget {
  const Inicio({super.key});

  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {
  TextEditingController placa = TextEditingController();
  TextEditingController marca = TextEditingController();
  TextEditingController modelo = TextEditingController();
  TextEditingController anio = TextEditingController();

  List<Map<String, String>> listaVehiculos = [];

  void guardarVehiculo() {
    if (placa.text.isEmpty ||
        marca.text.isEmpty ||
        modelo.text.isEmpty ||
        anio.text.isEmpty) {
      mensaje('Llene todos los campos');
      return;
    }

    if (int.tryParse(anio.text) == null) {
      mensaje('El año debe ser numérico');
      return;
    }

    for (var v in listaVehiculos) {
      if (v['placa']!.toLowerCase() == placa.text.toLowerCase()) {
        mensaje('La placa ya existe');
        return;
      }
    }

    setState(() {
      listaVehiculos.add({
        'placa': placa.text,
        'marca': marca.text,
        'modelo': modelo.text,
        'anio': anio.text,
      });
    });

    placa.clear();
    marca.clear();
    modelo.clear();
    anio.clear();

    mensaje('Vehículo registrado');
  }

  void mensaje(String texto) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texto)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Vehículos'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: placa,
              decoration: InputDecoration(
                labelText: 'Placa',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: marca,
              decoration: InputDecoration(
                labelText: 'Marca',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: modelo,
              decoration: InputDecoration(
                labelText: 'Modelo',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: anio,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Año',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: guardarVehiculo,
                child: const Text(
                  'Registrar Vehículo',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Vehículos Registrados',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: Card(
                elevation: 3,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text('Placa')),
                      DataColumn(label: Text('Marca')),
                      DataColumn(label: Text('Modelo')),
                      DataColumn(label: Text('Año')),
                    ],
                    rows: listaVehiculos.map((v) {
                      return DataRow(
                        cells: [
                          DataCell(Text(v['placa']!)),
                          DataCell(Text(v['marca']!)),
                          DataCell(Text(v['modelo']!)),
                          DataCell(Text(v['anio']!)),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
