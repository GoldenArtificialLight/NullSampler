import 'package:flutter/material.dart';
import 'package:nullsampler/src/core/enums.dart';
import 'package:nullsampler/src/features/sampler/model/sample_model.dart';
import 'package:nullsampler/src/features/sampler/viewmodel/sampler_view_model.dart';
import 'package:nullsampler/src/features/sampler/widgets/dialogs/choose_sample_dialog.dart';
import 'package:provider/provider.dart';

class TileWidget extends StatefulWidget {
  final double size = 120.0;
  final TilePosition position;
  final SampleModel sample = SampleModel(filename: "dummy");

  TileWidget({super.key, required this.position});

  @override
  State<TileWidget> createState() => _TileWidgetState();
}

class _TileWidgetState extends State<TileWidget> {
  Color color = Color.fromARGB(100, 255, 16, 240);

  @override
  Widget build(BuildContext context) {
    return Consumer<SamplerViewModel>(
      builder: (context, viewModel, child) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            height: widget.size,
            width: widget.size,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: color,
            ),
            child: Stack(
              children: [
                Center(
                  child: IconButton(
                      onPressed: widget.sample.id != null ? (){} : null,
                      icon: Icon(
                          widget.sample.id != null
                          ? Icons.circle_outlined
                          : Icons.block_flipped
                      ),
                  ),
                ),
                InkWell(
                    onTap: widget.sample.id != null
                        ? () => viewModel.playSound(widget)
                        : null,
                    onLongPress: () {
                      showDialog(
                          context: context,
                          builder:(context) => ChooseSampleDialog(widget),
                      );
                    },
                  )
              ]
            ),
          ),
        );
      },
    );
  }
}
