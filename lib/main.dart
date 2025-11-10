import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

enum AppState {
  principal,
  pantalla1,
  pantalla2,
  pantalla3,
  pantalla4,
  pantalla5,
  pantalla6,
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Multi-Estado',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const PaginaPrincipal(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PaginaPrincipal extends StatefulWidget {
  const PaginaPrincipal({super.key});

  @override
  State<PaginaPrincipal> createState() => _PaginaPrincipalState();
}

class _PaginaPrincipalState extends State<PaginaPrincipal> {
  AppState _estadoActual = AppState.principal;

  void _cambiarEstado(AppState nuevoEstado) {
    setState(() {
      _estadoActual = nuevoEstado;
    });
  }

  void _volverAlInicio() {
    _cambiarEstado(AppState.principal);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 700),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(opacity: animation, child: child);
      },
      child: switch (_estadoActual) {
        AppState.principal => _buildPantallaPrincipal(),
        AppState.pantalla1 => _buildPantalla1(),
        AppState.pantalla2 => _buildPantalla2(),
        AppState.pantalla3 => _buildPantalla3(),
        AppState.pantalla4 => _buildPantalla4(),
        AppState.pantalla5 => _buildPantalla5(),
        AppState.pantalla6 => _buildPantalla6(),
      },
    );
  }

  /// ============================================================================
  /// PANTALLA PRINCIPAL
  /// ============================================================================
  Widget _buildPantallaPrincipal() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pantalla Principal'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Selecciona una opción',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () => _cambiarEstado(AppState.pantalla1),
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12))),
                child: const Text('Ir a Pantalla 1', style: TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => _cambiarEstado(AppState.pantalla2),
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12))),
                child: const Text('Ir a Pantalla 2', style: TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => _cambiarEstado(AppState.pantalla3),
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12))),
                child: const Text('Ir a Pantalla 3', style: TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => _cambiarEstado(AppState.pantalla4),
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 116, 43, 175),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12))),
                child: const Text('Ir a Pantalla 4', style: TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => _cambiarEstado(AppState.pantalla5),
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 92, 62, 67),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12))),
                child: const Text('Ir a Pantalla 5', style: TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => _cambiarEstado(AppState.pantalla6),
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 198, 185, 223),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12))),
                child: const Text('Ir a Pantalla 6', style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ============================================================================
  /// PANTALLAS 1, 2 y 3 (NO MODIFICAR)
  /// ============================================================================
  Widget _buildPantalla1() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pantalla 1'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('¡Bienvenido a la Pantalla 1!',
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue),
                textAlign: TextAlign.center),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.3),
                        spreadRadius: 2,
                        blurRadius: 8,
                        offset: const Offset(0, 3))
                  ]),
              child: Column(children: [
                const Text(
                    'Esta es la primera pantalla de la aplicación. Aquí puedes mostrar información específica del estado 1.',
                    style: TextStyle(fontSize: 16, height: 1.5),
                    textAlign: TextAlign.justify),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                    onPressed: _volverAlInicio,
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Volver al Inicio'),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white))
              ]),
            )
          ]),
        ),
      ),
    );
  }

  Widget _buildPantalla2() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pantalla 2'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('¡Bienvenido a la Pantalla 2!',
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.green),
                textAlign: TextAlign.center),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.3),
                        spreadRadius: 2,
                        blurRadius: 8,
                        offset: const Offset(0, 3))
                  ]),
              child: Column(children: [
                const Text(
                    'Esta es la segunda pantalla de la aplicación. Cada pantalla mantiene su propio diseño y colores.',
                    style: TextStyle(fontSize: 16, height: 1.5),
                    textAlign: TextAlign.justify),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                    onPressed: _volverAlInicio,
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Volver al Inicio'),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white))
              ]),
            )
          ]),
        ),
      ),
    );
  }

  Widget _buildPantalla3() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pantalla 3'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('¡Bienvenido a la Pantalla 3!',
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange),
                textAlign: TextAlign.center),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.3),
                        spreadRadius: 2,
                        blurRadius: 8,
                        offset: const Offset(0, 3))
                  ]),
              child: Column(children: [
                const Text(
                    'Esta es la tercera pantalla de la aplicación. El uso de setState() permite que Flutter redibuje solo las partes necesarias de la interfaz.',
                    style: TextStyle(fontSize: 16, height: 1.5),
                    textAlign: TextAlign.justify),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                    onPressed: _volverAlInicio,
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Volver al Inicio'),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white))
              ]),
            )
          ]),
        ),
      ),
    );
  }

  /// ============================================================================
  /// PANTALLAS 4, 5 y 6 CON ANIMACIONES Y FORMULARIO
  /// ============================================================================
  Widget _buildPantalla4() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pantalla 4'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Text('¡Bienvenido a la Pantalla 4!',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Image.network(
            'https://images.unsplash.com/photo-1593642634367-d91a135587b5?auto=format&fit=crop&w=800&q=80',
            height: 150,
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(16)),
            child: Form(
              child: Column(children: [
                const TextField(
                  decoration: InputDecoration(
                      labelText: 'Nombre', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 10),
                const TextField(
                  decoration: InputDecoration(
                      labelText: 'Correo', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                    onPressed: _volverAlInicio,
                    child: const Text('Enviar y Volver'))
              ]),
            ),
          )
        ]),
      ),
    );
  }

  Widget _buildPantalla5() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pantalla 5'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Text('Pantalla con Formulario e Imagen',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Image.network(
            'https://images.unsplash.com/photo-1593642634367-d91a135587b5?auto=format&fit=crop&w=800&q=80',
            height: 150,
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: Colors.deepOrange.shade50,
                borderRadius: BorderRadius.circular(16)),
            child: Form(
              child: Column(children: [
                const TextField(
                  decoration: InputDecoration(
                      labelText: 'Usuario', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 10),
                const TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                      labelText: 'Contraseña', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                    onPressed: _volverAlInicio,
                    icon: const Icon(Icons.check),
                    label: const Text('Enviar y Volver'))
              ]),
            ),
          )
        ]),
      ),
    );
  }

  Widget _buildPantalla6() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pantalla 6'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Text('Pantalla 6 - Animaciones y Formulario',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Image.network(
            'https://images.unsplash.com/photo-1593642634367-d91a135587b5?auto=format&fit=crop&w=800&q=80',
            height: 150,
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: Colors.purple.shade50,
                borderRadius: BorderRadius.circular(16)),
            child: Form(
              child: Column(children: [
                const TextField(
                  decoration: InputDecoration(
                      labelText: 'Comentario',
                      border: OutlineInputBorder(),
                      hintText: 'Escribe algo aquí...'),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                    onPressed: _volverAlInicio,
                    icon: const Icon(Icons.home),
                    label: const Text('Enviar y Volver'))
              ]),
            ),
          )
        ]),
      ),
    );
  }
}
