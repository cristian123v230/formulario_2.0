import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final identificacion = TextEditingController();
  final nombres = TextEditingController();
  final apellidos = TextEditingController();
  final direccion = TextEditingController();
  final telefono = TextEditingController();
  final email = TextEditingController();

  @override
  void dispose() {
    identificacion.dispose();
    nombres.dispose();
    apellidos.dispose();
    direccion.dispose();
    telefono.dispose();
    email.dispose();

    super.dispose();
  }

  Widget campo({
    required TextEditingController controller,
    required String etiqueta,
    TextInputType tipo = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        keyboardType: tipo,
        decoration: InputDecoration(
          labelText: etiqueta,

          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
        centerTitle: true,
        title: const Text(
          "Hoja de Vida",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: CircleAvatar(
                  radius: 80,
                  backgroundColor: Colors.black,
                  foregroundImage: const NetworkImage(
                    "https://trxjhkpnddbmrnvnamar.supabase.co/storage/v1/object/sign/foto_hoja_de_vida/0x0.webp?token=eyJraWQiOiJzdG9yYWdlLXVybC1zaWduaW5nLWtleV9mYTVjNzlhMS1iYzdmLTQ1OGYtOTIyMC1mYjE3MzMxZGVkNjkiLCJhbGciOiJIUzI1NiJ9.eyJ1cmwiOiJmb3RvX2hvamFfZGVfdmlkYS8weDAud2VicCIsInNjb3BlIjoiZG93bmxvYWQiLCJpYXQiOjE3ODQ3Mjg0NTAsImV4cCI6MTgxNjI2NDQ1MH0.WZXzIVioX02d40bFr7StF_5JFy6-YTeFc3MI-e2TtZw",
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 80,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              campo(controller: identificacion, etiqueta: "Identificación"),
              campo(controller: nombres, etiqueta: "Nombres"),
              campo(controller: apellidos, etiqueta: "Apellidos"),
              campo(controller: direccion, etiqueta: "Dirección   "),
              campo(
                controller: telefono,
                etiqueta: "Teléfono",
                tipo: TextInputType.phone,
              ),
              campo(
                controller: email,
                etiqueta: "Correo Electrónico",
                tipo: TextInputType.emailAddress,
              ),
              const SizedBox(height: 25),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Datos guardados: ${nombres.text} ${apellidos.text}",
                        ),
                        backgroundColor: Colors.grey,
                        duration: const Duration(seconds: 3),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Guardar",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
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
