import 'package:flutter/material.dart';

class ToolBar extends StatelessWidget {
  const ToolBar({super.key});

  final double buttonSize = 45.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: const Color.fromARGB(100, 255, 16, 240),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            children: [
              IconButton(
                iconSize: buttonSize,
                onPressed: null,
                icon: Icon(Icons.folder),
                tooltip: "Carregar grade",
              ),
              IconButton(
                iconSize: buttonSize,
                onPressed: null,
                icon: Icon(Icons.save),
                tooltip: "Salvar grade",
              ),
            ],
          ),
          Row(
            children: [
              IconButton(
                iconSize: buttonSize,
                onPressed: null,
                icon: Icon(Icons.stop),
                tooltip: "Interromper sequência",
              ),
              IconButton(
                iconSize: buttonSize,
                onPressed: null,
                icon: Icon(Icons.play_arrow),
                tooltip: "Reproduzir sequência",
              ),
              IconButton(
                iconSize: buttonSize,
                onPressed: null,
                icon: Icon(Icons.pause),
                tooltip: "Pausar sequência",
              ),
            ],
          ),
        ],
      ),
    );
  }
}
