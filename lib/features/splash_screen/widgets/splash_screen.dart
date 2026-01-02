import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:store_app_am/core/util/constans/assets_helper.dart';
import 'package:store_app_am/core/util/constans/routes.dart';
import 'package:store_app_am/core/util/extensions/context_extention.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    {
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          context.push(Routes.onboardingScreen);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(26.0),
        child: Center(
          child: Lottie.asset(
            AssetsHelper.splashAnimation,
            repeat: true,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
 