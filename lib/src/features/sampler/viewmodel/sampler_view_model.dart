import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:nullsampler/src/core/ui_message.dart';
import 'package:nullsampler/src/features/sampler/data/service/i_sampler_service.dart';
import 'package:nullsampler/src/features/sampler/model/sample_model.dart';
import 'package:nullsampler/src/features/sampler/widgets/tile_widget.dart';

class SamplerViewModel extends ChangeNotifier {
  final ISamplerService service;
  List<Widget> sampleList = [];

  UiMessage? _uiMessage;
  UiMessage? get uiMessage => _uiMessage;
  
  FlutterSoundPlayer? player = FlutterSoundPlayer();

  SamplerViewModel(this.service);

  void clearMessage() => _uiMessage = null;

  void saveSample() async
  {
    final FilePickerResult? result = await FilePicker.pickFiles(withData: true);
    
    if(result == null)
    {
      return;
    }

    final file = result.files.first;
    
    var sample = SampleModel(
      filename: file.name,
      bytes: file.bytes
    );
    
    final saveResult = await service.saveSample(sample);
    
    if(!saveResult.wasSuccesful)
    {
      _uiMessage = UiMessage(saveResult.message);
      notifyListeners();
      return;
    }
    
    notifyListeners();
  }

  void addSample(TileWidget tile, SampleModel sample) async {
    final result = await service.loadSample(sample.id!);
    if(!result.wasSuccesful)
    {
      _uiMessage = UiMessage(result.message);
      notifyListeners();
      return;
    }
    tile.sample.id = result.content!.id;
    tile.sample.filename = result.content!.filename;
    tile.sample.bytes = result.content!.bytes;
    // achar um jeito de pegar o pcm automaticamente da lista de bytes
    // var pcm = [result.content!.bytes!.elementAt(20), result.content!.bytes!.elementAt(21)];
    // tile.sample.pcmType = Int16List.fromList(pcm);
    return;
  }

  void playSound(TileWidget tile) {
    playSoundAsync(tile);
  }

  Future<void> playSoundAsync(TileWidget tile) async
  {
    var player = FlutterSoundPlayer();
    await player.openPlayer();
    await player.startPlayerFromStream(
      codec: Codec.pcmFloat32,
      interleaved: true,
      numChannels: 2,
      sampleRate: 44100,
      bufferSize: 512
    );
    await player.feedUint8FromStream(tile.sample.bytes!);
    await player.closePlayer();
  }

  Future<List<Widget>> listSamples(TileWidget tile) async {
    final result = await service.listSamples();

    if (!result.wasSuccesful || result.content == null) {
      _uiMessage = UiMessage(result.message);
      notifyListeners();
      return [];
    }

    final samples = result.content!;
    final sampleList = <Widget>[];

    for (var sample in samples) {
      sampleList.add(
        SimpleDialogOption(
          onPressed: () => this.addSample(tile, sample),
          child: Row(
            children: [Text(sample.id.toString()), Text(sample.filename)],
          ),
        ),
      );
    }

    this.sampleList = sampleList;
    notifyListeners();
    
    return sampleList;
  }
}
