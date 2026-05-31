import 'package:flutter/material.dart';
import 'package:nullsampler/src/features/sampler/widgets/tile_widget.dart';

class GridWidget extends StatelessWidget {
  const GridWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            TileWidget(),
            TileWidget(),
            TileWidget(),
          ],
        ),
        Row(
          children: [
            TileWidget(),
            TileWidget(),
            TileWidget(),
          ],
        ),
        Row(
          children: [
            TileWidget(),
            TileWidget(),
            TileWidget(),
          ],
        ),
      ],
    );
  }
}
