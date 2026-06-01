import 'package:flutter/material.dart';
import 'package:nullsampler/src/app/routes/app_routes.dart';
import 'package:nullsampler/src/app/view/main_view.dart';
import 'package:nullsampler/src/features/sampler/data/service/sqlite_sampler_service.dart';
import 'package:nullsampler/src/features/sampler/viewmodel/sampler_view_model.dart';
import 'package:provider/provider.dart';

class NullSampler extends StatelessWidget {
  const NullSampler({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<SqliteSamplerService>(
          create: (_) => SqliteSamplerService(),
        ),
        ChangeNotifierProvider(
          create: (context) =>
              SamplerViewModel(context.read<SqliteSamplerService>()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          AppRoutes.main: (_) => MainView(),
        },
      ),
    );
  }
}
