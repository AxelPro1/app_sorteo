import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class RegistroSorteoPage extends StatefulWidget {
  const RegistroSorteoPage({super.key});

  @override
  State<RegistroSorteoPage> createState() => _RegistroSorteoPageState();
}

class _RegistroSorteoPageState extends State<RegistroSorteoPage> {
  final _formKey = GlobalKey<FormState>();
  
  // Controladores para los campos de texto
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _celularController = TextEditingController();
  final TextEditingController _depositanteController = TextEditingController();

  File? _comprobanteImage;
  final ImagePicker _picker = ImagePicker();

  // Función para seleccionar la imagen del comprobante
  Future<void> _seleccionarComprobante() async {
    final XFile? imagen = await _picker.pickImage(source: ImageSource.gallery);
    if (imagen != null && mounted) {
      setState(() {
        _comprobanteImage = File(imagen.path);
      });
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _celularController.dispose();
    _depositanteController.dispose();
    super.dispose();
  }

  // Estilo común para los inputs con bordes dorados
  InputDecoration _inputDecoration(String hintText) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.3)),
      filled: true,
      fillColor: Colors.black.withValues(alpha: 0.6),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: const Color(0xFFD4AF37).withValues(alpha: 0.6), width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFD4AF37), width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.redAccent, width: 2),
      ),
    );
  }

  void _enviarInscripcion() {
    if (_formKey.currentState!.validate()) {
      if (_comprobanteImage == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Por favor, sube la captura de tu comprobante de pago')),
        );
        return;
      }
      
      // Aquí conectaras con tu backend (noelito_back_end) usando FormData o Http Multipart
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('¡Inscripción enviada con éxito!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Fondo oscuro elegante (puedes adaptar tu video o imagen de fondo aquí)
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.black87, Colors.black],
              ),
            ),
          ),
          
          // Contenido desplazable del formulario
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // --- CÓDIGO QR Y TARJETA SUPERIOR ---
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFD4AF37).withValues(alpha: 0.3),
                            blurRadius: 10,
                            spreadRadius: 2,
                          )
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Simulación del QR (puedes cambiarlo por Image.asset si tienes la imagen)
                          Container(
                            height: 140,
                            width: 140,
                            color: Colors.grey[200],
                            child: const Icon(Icons.qr_code_2, size: 100, color: Colors.black87),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            "Bs 0.00",
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black),
                          ),
                          const Text(
                            "Vigente hasta: 04/08/2026\nLEONOR ZELADA QUINTEROS\nNúmero de cuenta: 1009084056",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 10, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    const SizedBox(height: 20),

                    // --- CAMPO 1: NOMBRE COMPLETO ---
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "NOMBRE COMPLETO",
                        style: TextStyle(color: Color(0xFFD4AF37), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _nombreController,
                      style: const TextStyle(color: Colors.white),
                      decoration: _inputDecoration("Ej. Juan Pérez"),
                      validator: (value) => value!.isEmpty ? 'Por favor ingresa tu nombre completo' : null,
                    ),
                    const SizedBox(height: 20),

                    // --- CAMPO 2: NÚMERO DE CELULAR ---
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "NÚMERO DE CELULAR",
                        style: TextStyle(color: Color(0xFFD4AF37), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _celularController,
                      keyboardType: TextInputType.phone,
                      style: const TextStyle(color: Colors.white),
                      decoration: _inputDecoration("Ej. 70000000"),
                      validator: (value) => value!.isEmpty ? 'Ingresa tu número de celular' : null,
                    ),
                    const SizedBox(height: 20),

                    // --- CAMPO 3: NOMBRE DE LA CUENTA DEL DEPOSITANTE ---
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "NOMBRE DE LA CUENTA DEL DEPOSITANTE",
                        style: TextStyle(color: Color(0xFFD4AF37), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _depositanteController,
                      style: const TextStyle(color: Colors.white),
                      decoration: _inputDecoration("Ej. María Fernández"),
                      validator: (value) => value!.isEmpty ? 'Ingresa el nombre del depositante' : null,
                    ),
                    const SizedBox(height: 4),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Como aparece en el comprobante (puede ser distinto al tuyo)",
                        style: TextStyle(color: Colors.white54, fontSize: 11),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // --- CAMPO 4: COMPROBANTE DE PAGO (IMAGEN) ---
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "COMPROBANTE DE PAGO",
                        style: TextStyle(color: Color(0xFFD4AF37), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                      ),
                    ),
                    const SizedBox(height: 6),
                    GestureDetector(
                      onTap: _seleccionarComprobante,
                      child: Container(
                        width: double.infinity,
                        height: 90,
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFD4AF37).withValues(alpha: 0.6), width: 1.5),
                        ),
                        child: _comprobanteImage == null
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(Icons.upload_file, color: Color(0xFFD4AF37), size: 28),
                                  SizedBox(height: 6),
                                  Text(
                                    "Haz clic para subir captura",
                                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                                  ),
                                  Text(
                                    "Tamaño recomendado para captura de pantalla.",
                                    style: TextStyle(color: Colors.white54, fontSize: 10),
                                  ),
                                ],
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.check_circle, color: Colors.green, size: 24),
                                  const SizedBox(width: 10),
                                  Text(
                                    "Captura seleccionada con éxito",
                                    style: TextStyle(color: Colors.white.withValues(alpha: 0.9)),
                                  ),
                                ],
                              ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    // --- BOTÓN ENVIAR INSCRIPCIÓN ---
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _enviarInscripcion,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFD4AF37),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 5,
                        ),
                        child: const Text(
                          "⚡ ENVIAR INSCRIPCIÓN ⚡",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}