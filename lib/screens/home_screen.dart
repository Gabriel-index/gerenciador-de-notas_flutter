import 'package:flutter/material.dart';
import 'package:gerenciador_notas/models/nota.dart';
import 'package:gerenciador_notas/screens/nota_form_sceen.dart';
import 'package:gerenciador_notas/services/nota_storage_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Instancia do serviço: a tela não acessa o pacote diretamente
  final NotaStorageService _storage = NotaStorageService();
  // Inicia uma lista vazia de notas
  List<Nota> _notas = [];
  // indica que os dados ainda estão sendo carregados
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregarNotas(); // Inicia a leitura do nosso armazenamento
  }

  Future<void> _carregarNotas() async {
    final notasSalvas = await _storage.listarNotas();
    if (!mounted) return;

    setState(() {
      _notas = notasSalvas;
      _carregando = false;
    });
  }

  Future<void> _abrirCadastro() async {
    final bool? cadastrou = await Navigator.push<bool>
    (context,
    MaterialPageRoute(
      builder: (context) => const NotaFormScreen() ),
    );

    if(!mounted) return;
    if(cadastrou == true) {
      await _carregarNotas();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Minhas Notas')),
      body: _carregando ? const Center(child: CircularProgressIndicator()) : _notas.isEmpty ? const Center(child: Text('Nenhuma Nota Cadastrada')) : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _notas.length,
        itemBuilder: (context, index) {
          final nota = _notas[index];

          return Card(
            child: ListTile(
              title: Text(nota.titulo),
              subtitle: Text(nota.conteudo),
              leading: const Icon(Icons.description_outlined),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _abrirCadastro,
        tooltip: 'Cadastrar nota',
        child: const Icon(Icons.add),
        ),
      );
  }
}
 