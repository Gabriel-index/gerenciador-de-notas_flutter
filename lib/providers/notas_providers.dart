import 'package:gerenciador_notas/services/nota_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:gerenciador_notas/models/nota.dart';

// Significa que NotasProviders herda os recrusos de ChangeNotifier, inclusive notifyListiners();
class NotasProviders extends ChangeNotifier {
  final NotaStorageService _storage = NotaStorageService();

  // Lista privada: outras telas não devem modificalas diretamente
  List<Nota> _notas = [];
  // indica se a primeira leitura do dispostivo está em andamento
  bool _carregando = false;
  // Guardar mensagens de erro
  String? _erro;

  // getters permitir consultar o exstado sem expor as variaveis
  // List.unmodiable impede alterações externas por add/remove.
  List<Nota> get notas => List.unmodifiable(_notas);
  bool get carregando => _carregando;
  String? get erro => _erro;

  Future<void> carregarNotas() async {
    // muda o estando antes de começar a leitura
    _carregando = true;
    _erro = null;
    // Avisa a home para exibir o indicador de carregamento
    notifyListeners();

    try{
      // esperar o armazenamento responder, sem travar a UI
      _notas = await _storage.listarNotas();
    } catch (e) {
      // informamos uma mensagem para a tela exibir  ao usuario;
      _erro = 'Não foi possível carregar as notas';
    } finally {
      // finnaly executa tanto quando tiver sucesso tanto em caso de erro
      _carregando =  false;

      // avisamos que terminou a leitura e a interface pode atualizar
      notifyListeners();
    }
  }

  // Recebe uma nota pronta e tenta pesisitila no dipositivo
  Future<void> adicionarNota(Nota novaNota) async {
    // primiero grava no dispostivo. se falahr a lista vsual não ser alterada evtando mostrar algo que não foi salvo
    await _storage.adicionarNota(novaNota);
    // apos gravas, busca a versão ataliada dos registros
    _notas =  await _storage.listarNotas();
    _erro = null;
    // notificamos os widgets que usam contexr.watch ou consumer.
    notifyListeners();
  }

  Future<void> atualizarNota(Nota notaAtualizada) async {
    await _storage.atualizarNota(notaAtualizada);
    _notas = await _storage.listarNotas();
    _erro = null;
    notifyListeners();
  }

  Future<void> excluirNota(String id) async {
    await _storage.excluirNota(id);
    _notas = await _storage.listarNotas();
    _erro = null;
    notifyListeners();
  }
}