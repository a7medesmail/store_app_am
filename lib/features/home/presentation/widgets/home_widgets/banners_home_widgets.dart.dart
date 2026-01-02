import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:store_app_am/core/theme/colors.dart';
import 'package:store_app_am/core/util/constans/assets_helper.dart';
import 'package:store_app_am/core/util/constans/spacing.dart';
import 'package:store_app_am/core/util/cubit/home_cubit.dart';
import 'package:store_app_am/core/util/cubit/home_state.dart';

class BannersHomeWidgets extends StatefulWidget {
  const BannersHomeWidgets({super.key});

  @override
  State<BannersHomeWidgets> createState() => _BannersHomeWidgetsState();
}

class _BannersHomeWidgetsState extends State<BannersHomeWidgets> {
  final PageController pageController = PageController();
  late Timer timer;
  int currentPage = 0;

  @override
  @override
  void initState() {
    super.initState();
    final cubit = HomeCubit.get(context);
    cubit.getBanners();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
        if (!mounted) return;
        if (!pageController.hasClients) return;

        if (currentPage < cubit.bannerModel!.banners.length - 1) {
          currentPage++;
        } else {
          currentPage = 0;
        }
        pageController.animateToPage(
          currentPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      });
    });

    pageController.addListener(() {
      if (!pageController.hasClients) return;
      setState(() {
        currentPage = pageController.page!.round();
      });
    });
  }

  @override
  void dispose() {
    timer.cancel();
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    HomeCubit cubit = HomeCubit.get(context);

    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        return current is GetbannersLoadingState ||
            current is GetbannersSuccessState ||
            current is GetbannersErrorState;
      },
      builder: (context, state) {
        if (state is GetbannersLoadingState) {
          return BannersWidgetShammer();
        }
        if (state is GetbannersErrorState) {
          return const SizedBox.shrink();
        }

        return Column(
          children: [
            SizedBox(
              height: 200,
              child: PageView.builder(
                controller: pageController,
                itemCount: cubit.bannerModel!.banners.length,
                itemBuilder: (context, index) {
                  final banner = cubit.bannerModel!.banners[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        decoration: BoxDecoration(
                          color: ColorsManager.greyColor.withAlpha(50),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: CachedNetworkImage(
                            imageUrl: 'https://corsproxy.io/?${banner.image}',
                            fit: BoxFit.cover,
                            placeholder: (context, url) => const Center(
                                  child: CupertinoActivityIndicator(
                                      color: ColorsManager.blackColor),
                                ),
                            errorWidget: (context, url, error) {
                              debugPrint('Error loading banner image: $error');
                              return Image.asset(
                                AssetsHelper.imageNotFound,
                                fit: BoxFit.cover,
                              );
                            }),
                      ),
                    ),
                  );
                },
              ),
            ),
            verticalSpace(16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                  cubit.bannerModel!.banners.length > 4
                      ? 4
                      : cubit.bannerModel!.banners.length, (index) {
                bool isActive = index ==
                    (currentPage %
                        (cubit.bannerModel!.banners.length > 4
                            ? 4
                            : cubit.bannerModel!.banners.length));
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: isActive ? 25 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: isActive
                        ? ColorsManager.primaryColor
                        : Colors.grey.withValues(alpha: 50),
                    borderRadius: BorderRadius.circular(8),
                  ),
                );
              }),
            ),
          ],
        );
      },
    );
  }
}

class BannersWidgetShammer extends StatelessWidget {
  const BannersWidgetShammer({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: SizedBox(
        height: 220,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Skeleton.leaf(
              child: Container(
                decoration: BoxDecoration(
                  color: ColorsManager.greyColor.withAlpha(50),
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
