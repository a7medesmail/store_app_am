import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app_am/core/theme/colors.dart';
import 'package:store_app_am/core/theme/text_style.dart';
import 'package:store_app_am/core/util/constans/spacing.dart';
import 'package:store_app_am/core/util/cubit/home_cubit.dart';
import 'package:store_app_am/core/util/cubit/home_state.dart';

class ExploreWidget extends StatefulWidget {
  const ExploreWidget({super.key});

  @override
  State<ExploreWidget> createState() => _ExploreWidgetState();
}

class _ExploreWidgetState extends State<ExploreWidget>
    with SingleTickerProviderStateMixin {
  TabController? tapController;

  @override
  void initState() {
    super.initState();
    final cubit = HomeCubit.get(context);
    cubit.getBrands();
    tapController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    super.dispose();
    tapController?.dispose();
  }

  @override
  Widget build(BuildContext context) {
    HomeCubit cubit = HomeCubit.get(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            TabBar(
              controller: tapController,
              dividerColor: ColorsManager.transparent,
              labelColor: ColorsManager.blackColor,
              labelStyle: TextStyleManager.extraLight16,
              unselectedLabelColor: ColorsManager.greyColor,
              unselectedLabelStyle: TextStyleManager.extraLight16,
              overlayColor: WidgetStateProperty.all<Color>(Colors.transparent),
              tabs: [
                Tab(
                    child: Text(
                  'Categories',
                )),
                Tab(
                    child: Text(
                  'Brands',
                )),
              ],
            ),
            Expanded(
              child: TabBarView(
                controller: tapController,
                children: [
                  ListView.separated(
                      itemBuilder: (context, index) {
                        final category =
                            cubit.categoriesModel?.categories[index];

                        return Container(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              ClipRRect(
                                child: Container(
                                  height: 60,
                                  width: 60,
                                  decoration: BoxDecoration(
                                    color: ColorsManager.transparent,
                                  ),
                                  child: Image.network(
                                    'https://corsproxy.io/?${category!.image}',
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ),
                              horizontalSpace(18),
                              Text(
                                category.name,
                                style: TextStyleManager.medium16,
                              )
                            ],
                          ),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return Divider(
                            thickness: 1.5,
                            color: ColorsManager.greyColor.withAlpha(300));
                      },
                      itemCount: cubit.categoriesModel?.categories.length ?? 0),
                  BlocBuilder<HomeCubit, HomeState>(
                    buildWhen: (previous, current) {
                      return current is GetBrandsLoadingState ||
                          current is GetBrandsSuccessState ||
                          current is GetBrandsErrorState;
                    },
                    builder: (context, state) {
                      if (state is GetBrandsLoadingState) {
                        return Center(
                            child: CupertinoActivityIndicator(
                          radius: 20,
                          color: ColorsManager.greyColor,
                        ));
                      }
                      if (state is GetBrandsErrorState) {
                        return SizedBox.shrink();
                      }
                      return ListView.separated(
                          itemBuilder: (context, index) {
                            final brand = cubit.brandsModel!.brands?[index];
                            return Container(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  ClipRRect(
                                    child: Container(
                                      height: 60,
                                      width: 60,
                                      decoration: BoxDecoration(
                                        color: ColorsManager.transparent,
                                      ),
                                      child: Image.network(
                                        'https://corsproxy.io/?${brand!.logo}',
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ),
                                  horizontalSpace(18),
                                  Text(
                                    brand.name ?? 'No Brand',
                                    style: TextStyleManager.medium16,
                                  )
                                ],
                              ),
                            );
                          },
                          separatorBuilder: (context, index) {
                            return Divider(
                                thickness: 1.5,
                                color: ColorsManager.greyColor.withAlpha(300));
                          },
                          itemCount: cubit.brandsModel!.brands?.length ?? 0);
                    },
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
