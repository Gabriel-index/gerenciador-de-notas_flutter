import 'package:flutter/material.dart';
import 'package:gerenciador_notas/models/nota.dart';
import 'package:gerenciador_notas/services/nota_storage_service.dart';
import 'package:gerenciador_notas/widgets/custom_text_field.dart';
import 'package:provider/provider.dart';

class NotaFormScreen extends StatefulWidget {
  const NotaFormScreen({super.key});
  @override
  State<StatefulWidget> createState() => _NotaFormScreenState();
}

class _NotaFormScreenState extends State<NotaFormScreen> {
  final _tituloController = TextEditingController();
  final _conteudoController = TextEditingController();
  final _storage = NotaStorageService();
  bool _salvando = false;

  Future<void> _salvar() async {
    final titulo = _tituloController.text.trim();
    final conteudo = _conteudoController.text.trim();

    if(titulo.isEmpty || conteudo.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Preencha os dois campos')));
          return;
    }

    setState(() => _salvando = true);

    final nota = Nota(id: DateTime.now().microsecondsSinceEpoch.toString(), 
    titulo: titulo, 
    conteudo: conteudo
    );

    try {
      await context.read<NotaStorageService>().adicionarNota(nota); //Aguarda e envia
      if(!mounted) return;
      // pop fecha o cadstro e devolve o true para a home
      Navigator.pop(context, true);
    } catch (erro) {
      if(!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Não foi possível Salvar.'))
      );

      setState(() => _salvando = false);
    }
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _conteudoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastrar Nota'),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomTextField(
              label: 'Titulo', 
              controller:_tituloController
              ),

              const SizedBox(height: 16),

              CustomTextField(
                label: 'Conteudo', 
                controller: _conteudoController
              ),

              const SizedBox(height: 20),

              FilledButton(
                onPressed: _salvando ? null : _salvar, 
                child: Text( _salvando?'Salvando...' : 'Salvar Nota'),
              ),
          ],
        ),
      ),
    );
  }
}