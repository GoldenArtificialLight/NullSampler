import 'package:flutter/material.dart';
import 'package:nullsampler/src/core/enums.dart';
import 'package:nullsampler/src/features/sampler/widgets/tile_widget.dart';

class GridWidget extends StatelessWidget {
  final grid = <List<Widget>>[
    [
      TileWidget(
        position: TilePosition.topLeft,
      ),
      TileWidget(
        position: TilePosition.topCenter,
      ),
      TileWidget(
        position: TilePosition.topRight,
      ),
    ],
    [
      TileWidget(
        position: TilePosition.middleLeft,
      ),
      TileWidget(
        position: TilePosition.middleCenter,
      ),
      TileWidget(
        position: TilePosition.middleRight,
      ),
    ],
    [
      TileWidget(
        position: TilePosition.bottomLeft,
      ),
      TileWidget(
        position: TilePosition.bottomCenter,
      ),
      TileWidget(
        position: TilePosition.bottomRight,
      ),
    ]
  ];

  GridWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: grid[0],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: grid[1],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: grid[2],
        ),
      ],
    );
  }
}
