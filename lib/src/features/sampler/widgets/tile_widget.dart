import 'package:flutter/material.dart';
import 'package:nullsampler/src/core/enums.dart';
import 'package:nullsampler/src/features/sampler/model/sample_model.dart';
import 'package:nullsampler/src/features/sampler/viewmodel/sampler_view_model.dart';
import 'package:provider/provider.dart';

class TileWidget extends StatefulWidget {
  final double size = 120.0;
  final TilePosition position;
  final SampleModel? sample;

  const TileWidget({super.key, required this.position, this.sample});

  @override
  State<TileWidget> createState() => _TileWidgetState();
}

class _TileWidgetState extends State<TileWidget> {
  Color color = Color.fromARGB(100, 255, 16, 240);


  @override
  Widget build(BuildContext context) {
    return Consumer<SamplerViewModel>(
      builder:(context, viewModel, child) {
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
              onTap: widget.sample != null ? () => viewModel.playSound(context, widget.position) : null,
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
      },
    );
  }
}
