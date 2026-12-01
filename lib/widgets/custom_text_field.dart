import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final int maxlines;

  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    this.maxlines = 1,
  });

  @override
  Widget build(BuildContext context) {
    // TextField desenha um campo editável na interface
    return TextField(
      controller: controller, // conecta com o campo controller
      maxLines: maxlines, // aplica a quantidade de linhas
      decoration: InputDecoration(
        labelText: label, // mostra o nome do campo
        border: const OutlineInputBorder(), // Bordas Visíveis
      ),
    );
  }
}