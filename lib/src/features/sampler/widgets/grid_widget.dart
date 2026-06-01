import 'package:flutter/material.dart';
import 'package:nullsampler/src/core/enums.dart';
import 'package:nullsampler/src/features/sampler/viewmodel/sampler_view_model.dart';
import 'package:nullsampler/src/features/sampler/widgets/tile_widget.dart';
import 'package:provider/provider.dart';

class GridWidget extends StatefulWidget {

  GridWidget({super.key});

  @override
  State<GridWidget> createState() => _GridWidgetState();
}

class _GridWidgetState extends State<GridWidget> {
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
    ],
  ];

  void showUiMessage(SamplerViewModel viewModel)
  {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final message = viewModel.uiMessage;

      if (message != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message.message!)));
        viewModel.clearMessage();
      }
    });
    
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<SamplerViewModel>();

    showUiMessage(viewModel);

    return Consumer<SamplerViewModel>(
    builder:(context, value, child) {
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
    );
  }
}
