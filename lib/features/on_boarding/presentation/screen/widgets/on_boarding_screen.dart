import 'package:flutter/material.dart';
import 'package:store_app_am/core/theme/colors.dart';
import 'package:store_app_am/core/theme/text_style.dart';
import 'package:store_app_am/core/util/constans/assets_helper.dart';
import 'package:store_app_am/core/util/constans/primary/primary_padding.dart';
import 'package:store_app_am/core/util/constans/routes.dart';
import 'package:store_app_am/core/util/constans/spacing.dart';
import 'package:store_app_am/core/util/extensions/context_extention.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: PrimaryPadding(
                child: Container(
                  decoration: BoxDecoration(
                    color: ColorsManager.greyColor.withValues(alpha: 200),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: PrimaryPadding(
                      child: Text('English',
                          style: TextStyleManager.extraLight12)),
                ),
              ),
            ),
          ),
          horizontalSpace(16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              height: 400,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(AssetsHelper.onBoardingImage2),
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          verticalSpace(8),
          Padding(
              padding: const EdgeInsets.only(left: 16),
              child:
                  Text('Welcome to Store App', style: TextStyleManager.bold16)),
          verticalSpace(8),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Text('Your one-stop solution for all your shopping needs.',
                style: TextStyleManager.extraLight12
                    .copyWith(color: ColorsManager.greyColor)),
          ),
          verticalSpace(140),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Row(
                children: [
                  Container(
                    width: 25,
                    height: 6,
                    decoration: BoxDecoration(
                      color: ColorsManager.primaryColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  horizontalSpace(8),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                        color: ColorsManager.greyColor, shape: BoxShape.circle),
                  ),
                  horizontalSpace(8),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                        color: ColorsManager.greyColor, shape: BoxShape.circle),
                  ),
                  Spacer(),
                  Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: IconButton(
                        style: IconButton.styleFrom(
                            padding: EdgeInsets.all(12),
                            iconSize: 25,
                            backgroundColor: ColorsManager.primaryColor,
                            foregroundColor: ColorsManager.colorWhite,
                            shape: CircleBorder()),
                        onPressed: () {
                          context.push(Routes.homeScreen);
                        },
                        icon: Icon(Icons.arrow_forward)),
                  ),
                ],
              ),
            ),
          ),
          verticalSpace(16),
        ],
      ),
    );
  }
}
