import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:nullsampler/src/core/enums.dart';
import 'package:nullsampler/src/features/sampler/data/service/i_sampler_service.dart';

class SamplerViewModel extends ChangeNotifier
{
    final ISamplerService service;
    
    SamplerViewModel(this.service);

    void addSample() async
    {
      return;
    }

    void playSound(BuildContext context, TilePosition position) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Deu certo: $position"),
          duration: Duration(seconds: 1),
        ),
      );
    }
}