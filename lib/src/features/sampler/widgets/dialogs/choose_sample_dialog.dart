import 'package:flutter/material.dart';
import 'package:nullsampler/src/features/sampler/viewmodel/sampler_view_model.dart';
import 'package:nullsampler/src/features/sampler/widgets/tile_widget.dart';
import 'package:provider/provider.dart';

class ChooseSampleDialog extends StatelessWidget {
  final TileWidget selectedTile;
  const ChooseSampleDialog(this.selectedTile, {super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SamplerViewModel>(
      builder: (context, viewModel, child) {
        return FutureBuilder(
          future: viewModel.listSamples(selectedTile),
          builder: (context, snapshot) {
            var children = <Widget>[];

            if(snapshot.hasData)
            { 
              var sampleList = <Widget>[];

              sampleList = viewModel.sampleList;

              if(sampleList.isEmpty)
              { sampleList = [Text("Não há samples aqui", style: TextStyle(fontStyle: FontStyle.italic))]; }

              sampleList.add(
                IconButton(
                  onPressed: () => viewModel.saveSample(),
                  icon: Icon(Icons.add_circle_outline),
                )
              );
              
              children = sampleList;
            }
            else
            {
              children = [CircularProgressIndicator()];
            }
            return SimpleDialog(
              children: children
            );
          }
        );
      },
    );
  }
}
