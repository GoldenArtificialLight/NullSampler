import 'package:flutter/material.dart';
import 'package:nullsampler/src/app/widgets/main_header.dart';
import 'package:nullsampler/src/features/sampler/widgets/grid_widget.dart';

class MainView extends StatelessWidget {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          alignment: Alignment.center,
          child: Column(
            children: [
              MainHeader(height: 140.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(30.0),
                    child: Text("Em construção", style: TextStyle(fontStyle: FontStyle.italic)),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // TODO: Sequencer
                    Container(
                      decoration: BoxDecoration(color: Color.fromARGB(50, 255, 255, 0)),
                      child: SizedBox(height: 180, width: 1080, child: Center(child: Text("Pressione as telhas!")))
                    ),
                    GridWidget(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
