import 'package:flutter/material.dart';
import 'package:nullsampler/src/app/widgets/main_header.dart';
import 'package:nullsampler/src/app/widgets/tool_bar.dart';
import 'package:nullsampler/src/features/sampler/widgets/grid_widget.dart';

final temporarySequencerWidget = Container(
  decoration: BoxDecoration(color: Color.fromARGB(50, 255, 255, 0)),
  child: SizedBox(
    height: 180,
    width: 1080,
    child: Center(
      child: Text(
          "Sequencer em construção... \nPressione as telhas enquanto isso!",
          style: TextStyle(fontSize: 22),
      ),
    ),
  ),
);

class MainView extends StatelessWidget {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MainHeader(height: 140.0),
              temporarySequencerWidget,
              GridWidget(),
              ToolBar(),
            ],
          ),
        ),
      ),
    );
  }
}
