import 'package:flutter/material.dart';

class TelaCadastro extends StatelessWidget {
  const TelaCadastro({super.key});

  @override
  Widget build(BuildContext context) {
    const ouro = Color(0xFFD4AF37);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: ouro),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/barbearia.jpeg'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.8), BlendMode.darken),
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(30),
            child: Column(
              children: [
                const Text('CRIAR CONTA',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: ouro, letterSpacing: 2)),
                const SizedBox(height: 30),
                for (final c in [
                  ['Nome', Icons.person],
                  ['E-mail', Icons.email],
                  ['Senha', Icons.lock],
                ])
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: TextField(
                      obscureText: c[0] == 'Senha',
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: c[0] as String,
                        labelStyle: const TextStyle(color: Colors.white70),
                        prefixIcon: Icon(c[1] as IconData, color: ouro),
                        filled: true,
                        fillColor: const Color(0xFF2A2A2A),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                      ),
                    ),
                  ),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(backgroundColor: ouro, foregroundColor: Colors.black),
                    child: const Text('CADASTRAR', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Já tem conta? Entrar', style: TextStyle(color: ouro)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
