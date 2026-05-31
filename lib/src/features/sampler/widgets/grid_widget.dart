import 'package:flutter/material.dart';
import 'package:nullsampler/src/features/sampler/widgets/tile_widget.dart';

class GridWidget extends StatelessWidget {
  const GridWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TileWidget(),
              TileWidget(),
              TileWidget(),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TileWidget(),
              TileWidget(),
              TileWidget(),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TileWidget(),
              TileWidget(),
              TileWidget(),
            ],
          ),
        ],
      ),
    );
  }
}
