import 'package:flutter/material.dart';
import 'package:gerenciador_notas/providers/notas_providers.dart';
import 'package:gerenciador_notas/screens/nota_form_sceen.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // read acessa o provider sem observar as mudanças:
    // inicia o carregamento uma vez e a interface reage ao estado
    context.read<NotasProviders>().carregarNotas();
  }

  void _abrirCadastro() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const NotaFormScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // watch observa as alterações do provider e atualiza a tela quando houver mudanças
    final estado = context.watch<NotasProviders>();

    return Scaffold(
      appBar: AppBar(title: const Text('Minhas Notas')),
      // A condição escolhe o conteúdo mostrado na home
      body: estado.carregando
          ? const Center(child: CircularProgressIndicator())
          : estado.erro != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(estado.erro!),
                      TextButton(
                        onPressed: () {
                          context.read<NotasProviders>().carregarNotas();
                        },
                        child: const Text('Tentar Novamente'),
                      ),
                    ],
                  ),
                )
              : estado.notas.isEmpty
                  // Sem registro, mostramos uma mensagem
                  ? const Center(child: Text('Nenhuma Nota Cadastrada'))
                  // ListView.builder cria um item por posição
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: estado.notas.length,
                      itemBuilder: (context, index) {
                        final nota = estado.notas[index];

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