import 'dart:math';
import 'package:material_ui/material_ui.dart';

// MUDE AQUI: emoji, nome e tipo
const pratos = [
  ('🍕', 'Pizza', 'Salgado'),
  ('🍔', 'Hambúrguer', 'Salgado'),
  ('🍛', 'Baião de dois', 'Salgado'),
  ('🍝', 'Macarrão', 'Salgado'),
  ('🍣', 'Sushi', 'Salgado'),
  ('🍨', 'Sorvete', 'Doce'),
  ('🍫', 'Brigadeiro', 'Doce'),
  ('🍰', 'Bolo', 'Doce'),
  ('🍧', 'Açaí', 'Doce'),
];

void main() => runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: Tela()));

class Tela extends StatefulWidget {
  const Tela({super.key});
  @override
  State<Tela> createState() => _TelaState();
}

class _TelaState extends State<Tela> {
  var emoji = '🍽️';
  var nome = 'Bateu a fome?';
  var filtro = 'Tudo';
  var girando = false;
  final historico = <String>[];

  Future<void> sortear() async {
    final lista =
        pratos.where((p) => filtro == 'Tudo' || p.$3 == filtro).toList();
    setState(() => girando = true);

    // suspense: troca vários pratos antes de parar
    for (var i = 0; i < 15; i++) {
      final p = lista[Random().nextInt(lista.length)];
      setState(() {
        emoji = p.$1;
        nome = p.$2;
      });
      await Future.delayed(Duration(milliseconds: 60 + i * 12));
      if (!mounted) return;
    }

    setState(() {
      girando = false;
      historico.insert(0, '$emoji $nome');
      if (historico.length > 3) historico.removeLast();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF6A11CB), Color(0xFFFC6076)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Text('O que vou comer hoje?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 28,
                        color: Colors.white,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final f in ['Tudo', 'Salgado', 'Doce'])
                      ChoiceChip(
                        label: Text(f),
                        selected: filtro == f,
                        onSelected: girando
                            ? null
                            : (_) => setState(() => filtro = f),
                      ),
                  ],
                ),
                const SizedBox(height: 24),
                Card(
                  elevation: 16,
                  child: SizedBox(
                    width: 270,
                    height: 250,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(emoji, style: const TextStyle(fontSize: 100)),
                        Text(nome, style: const TextStyle(fontSize: 26)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: girando ? null : sortear,
                  icon: const Icon(Icons.casino),
                  label: Text(girando ? 'Sorteando...' : 'SORTEAR'),
                ),
                const SizedBox(height: 24),
                for (final item in historico)
                  Text(item,
                      style:
                          const TextStyle(color: Colors.white, fontSize: 18)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}