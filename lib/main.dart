import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:the_luxury_flash_drop/utils/app_colors.dart';
import 'package:the_luxury_flash_drop/utils/app_string.dart';
import 'modules/data/repositories/product_repository.dart';
import 'modules/presentation/bloc/pdp_bloc.dart';
import 'modules/presentation/bloc/pdp_event.dart';
import 'modules/presentation/pages/pdp_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title:AppString.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: AppColors.blackColor,

      ),
      home: BlocProvider(
        create: (context) => PdpBloc(ProductRepository())..add(LoadPdpData()),
        child: const PdpPage(),
      ),
    );
  }
}
