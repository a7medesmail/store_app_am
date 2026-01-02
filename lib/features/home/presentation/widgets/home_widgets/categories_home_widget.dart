import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:store_app_am/core/theme/colors.dart';
import 'package:store_app_am/core/theme/text_style.dart';
import 'package:store_app_am/core/util/constans/assets_helper.dart';
import 'package:store_app_am/core/util/constans/spacing.dart';
import 'package:store_app_am/core/util/cubit/home_cubit.dart';
import 'package:store_app_am/core/util/cubit/home_state.dart';

class CategoriesHomeWidget extends StatefulWidget {
  const CategoriesHomeWidget({super.key});

  @override
  State<CategoriesHomeWidget> createState() => _CategoriesHomeWidgetState();
}

class _CategoriesHomeWidgetState extends State<CategoriesHomeWidget> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final cubit = HomeCubit.get(context);
      cubit.getCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    HomeCubit cubit = HomeCubit.get(context);

    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        return current is GetCategoriesLoadingState ||
            current is GetCategoriesSuccessState ||
            current is GetCategoriesErrorState;
      },
      builder: (context, state) {
        if (state is GetCategoriesLoadingState) {
          return CategoriesHomeWidgetShammer();
        }
        if (state is GetCategoriesErrorState) {
          return SizedBox.shrink();
        }

        return SizedBox(
          height: 140,
          width: double.infinity,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: cubit.categoriesModel?.categories.length ?? 0,
            itemBuilder: (context, index) {
              final category = cubit.categoriesModel?.categories[index];
              return Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 8, 16),
                child: SizedBox(
                  width: 100,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      cubit.chooseCategory(index);
                    },
                    splashColor: ColorsManager.primaryColor.withAlpha(50),
                    highlightColor: ColorsManager.primaryColor.withAlpha(30),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: 60,
                          width: 60,
                          decoration: BoxDecoration(
                            color: ColorsManager.transparent,
                          ),
                          child: CachedNetworkImage(
                            imageUrl:
                                'https://corsproxy.io/?${category?.image}',
                            fit: BoxFit.cover,
                            placeholder: (context, url) => const Center(
                              child: CupertinoActivityIndicator(),
                            ),
                            errorWidget: (context, url, error) => Image.asset(
                                AssetsHelper.imageNotFound,
                                fit: BoxFit.cover),
                          ),
                        ),
                        verticalSpace(10),
                        BlocBuilder<HomeCubit, HomeState>(
                          buildWhen: (previous, current) {
                            return current is ChooseCategoryState;
                          },
                          builder: (context, state) {
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(category?.name ?? 'No name',
                                      style: TextStyleManager.medium14.copyWith(
                                        color:
                                            cubit.selectedCategoryIndex == index
                                                ? ColorsManager.primaryColor
                                                : null,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1),
                                ),
                                verticalSpace(4),
                                Container(
                                  width: 70,
                                  height: 2,
                                  decoration: BoxDecoration(
                                    color: cubit.selectedCategoryIndex == index
                                        ? ColorsManager.primaryColor
                                        : ColorsManager.transparent,
                                    borderRadius: BorderRadius.circular(1),
                                  ),
                                ),
                              ],
                            );
                          },
                        )
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class CategoriesHomeWidgetShammer extends StatelessWidget {
  const CategoriesHomeWidgetShammer({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: SizedBox(
        height: 140,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 10,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 8, 16),
              child: Column(
                children: [
                  Skeleton.leaf(
                    child: SizedBox(
                      width: 100,
                      child: Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                            color: ColorsManager.greyColor.withAlpha(50),
                            shape: BoxShape.circle),
                      ),
                    ),
                  ),
                  verticalSpace(4),
                  Text('woman', style: TextStyleManager.medium12),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
