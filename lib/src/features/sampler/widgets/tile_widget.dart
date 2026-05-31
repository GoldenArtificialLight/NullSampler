import 'package:flutter/material.dart';

class TileWidget extends StatefulWidget {
  const TileWidget({super.key});

  @override
  State<TileWidget> createState() => _TileWidgetState();
}

class _TileWidgetState extends State<TileWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: const Placeholder(fallbackHeight: 120, fallbackWidth: 120,),
    );
  }
}
