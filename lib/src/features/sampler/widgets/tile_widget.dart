import 'package:flutter/material.dart';
import 'package:nullsampler/src/core/enums.dart';
import 'package:nullsampler/src/features/sampler/model/sample_model.dart';

class TileWidget extends StatefulWidget {
  final double size = 120.0;
  final TilePosition position;

  const TileWidget({super.key, required this.position});

  @override
  State<TileWidget> createState() => _TileWidgetState();
}

class _TileWidgetState extends State<TileWidget> {
  Color color = Color.fromARGB(100, 255, 16, 240);
  SampleModel? sample;

  void playSound() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Deu certo: ${widget.position}"),
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: widget.size,
        width: widget.size,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: color,
        ),
        child: InkWell(
          onTap: sample != null ? playSound : null,
          onLongPress: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  "Deeeeeeeeeeeeu ceeeeeeeeeeeeeerto: ${widget.position}",
                ),
                duration: Duration(seconds: 1),
              ),
            );
          },
        ),
      ),
    );
  }
}
