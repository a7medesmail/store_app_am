import 'package:flutter/material.dart';
import 'package:store_app_am/core/network/remote/dio_helper.dart';
import 'package:store_app_am/core/theme/theme.dart';
import 'package:store_app_am/core/util/constans/routes.dart';
import 'package:store_app_am/core/util/cubit/home_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  DioHelper.init();
  runApp(const StoreApp());
}

class StoreApp extends StatelessWidget {
  const StoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: Routes.routesApp,
        theme: ThemeAppManager.lightTheme,
        initialRoute: Routes.profileWidget,
      ),
    );  
  }
}
