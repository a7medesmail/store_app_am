import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:store_app_am/core/theme/colors.dart';
import 'package:store_app_am/core/theme/text_style.dart';
import 'package:store_app_am/core/util/constans/assets_helper.dart';
import 'package:store_app_am/core/util/constans/routes.dart';
import 'package:store_app_am/core/util/constans/spacing.dart';
import 'package:store_app_am/core/util/cubit/home_cubit.dart';
import 'package:store_app_am/core/util/cubit/home_state.dart';
import 'package:store_app_am/core/util/extensions/context_extention.dart';

class ProductHomeWidget extends StatefulWidget {
  const ProductHomeWidget({super.key});

  @override
  State<ProductHomeWidget> createState() => _ProductHomeWidgetState();
}

class _ProductHomeWidgetState extends State<ProductHomeWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        return current is GetProductsLoadingState ||
            current is GetProductsSuccessState ||
            current is GetProductsErrorState;
      },
      builder: (context, state) {
        final cubit = HomeCubit.get(context);
        if (state is GetProductsLoadingState) {
          return ProductHomeWidgetShammer();
        } else if (state is GetProductsErrorState) {
          return SizedBox.shrink();
          
        } 
         if (state is GetProductsSuccessState && cubit.productsModel!.products.isEmpty) {
          return Center(
            child: Text(
              'No products available',
              style: TextStyleManager.regular14.copyWith(
                color: ColorsManager.greyColor,
              ),
            ),
          );}
        else if (state is GetProductsSuccessState) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: cubit.productsModel?.products.length ?? 0,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    childAspectRatio: 0.8,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 30,
                    crossAxisCount: 2),
                itemBuilder: (context, index) {
                  HomeCubit cubit = HomeCubit.get(context);
                  final product = cubit.productsModel?.products[index];
                  return Stack(
                    children: [
                      InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () {
                          cubit.getProductDetails(
                            id: product.id,
                          );

                          context.push(Routes.productDetailsScreen);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                              color: ColorsManager.colorWhite,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: ColorsManager.greyColor.withAlpha(100),
                                  spreadRadius: 3,
                                  blurRadius: 10,
                                  offset: const Offset(0, 20),
                                ),
                              ]),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                  child: CachedNetworkImage(
                                width: double.infinity,
                                imageUrl:
                                    'https://corsproxy.io/?${product!.image}',
                                fit: BoxFit.contain,
                                placeholder: (context, url) => const Center(
                                    child: CupertinoActivityIndicator()),
                                errorWidget: (context, url, error) =>
                                    Image.asset(AssetsHelper.imageNotFound,
                                        fit: BoxFit.contain),
                              )),
                              verticalSpace(12),
                              Text(
                                product.name ?? 'Not Found',
                                style: TextStyleManager.medium14,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              verticalSpace(18),
                              Row(
                                children: [
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            '\$ ${NumberFormat('#,##0').format(double.parse(product.effectivePrice ?? '0'))}',
                                            style: TextStyleManager.bold16,
                                          ),
                                          horizontalSpace(5),
                                          Text(
                                            (product.isOnSale ?? false)
                                                ? '\$${NumberFormat('#,##0').format(double.parse(product.price ?? '0'))}'
                                                : '',
                                            style: TextStyleManager.regular12
                                                .copyWith(
                                              decoration:
                                                  TextDecoration.lineThrough,
                                            ),
                                          ),
                                        ],
                                      ),
                                      verticalSpace(4),
                                      if ((product.stockQuantity ?? 0) > 0)
                                        Text(
                                          'In Stock',
                                          style: TextStyleManager.regular14
                                              .copyWith(
                                            color: ColorsManager.primaryColor,
                                          ),
                                        ),
                                      if ((product.stockQuantity ?? 0) == 0)
                                        Text(
                                          'Out of Stock',
                                          style: TextStyleManager.regular14
                                              .copyWith(
                                            color: ColorsManager.errorColor,
                                          ),
                                        ),
                                    ],
                                  ),
                                  Spacer(),
                                  IconButton(
                                    style: IconButton.styleFrom(
                                      backgroundColor:
                                          ColorsManager.primaryColor,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(8)),
                                      ),
                                    ),
                                    onPressed: () {},
                                    icon: Icon(
                                      Icons.add,
                                      color: ColorsManager.colorWhite,
                                    ),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (product.isOnSale ?? false)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: ColorsManager.primaryColor,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(16),
                              bottomRight: Radius.circular(16),
                            ),
                          ),
                          child: Text(
                            'On Sale',
                            style: TextStyleManager.regular12
                                .copyWith(color: ColorsManager.colorWhite),
                          ),
                        )
                    ],
                  );
                }),
          );
        }
        return ProductHomeWidgetShammer();
      },
    );
  }
}

class ProductHomeWidgetShammer extends StatelessWidget {
  const ProductHomeWidgetShammer({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 5,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                childAspectRatio: 0.8,
                crossAxisSpacing: 16,
                mainAxisSpacing: 30,
                crossAxisCount: 2),
            itemBuilder: (context, index) {
              return Stack(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        color: ColorsManager.colorWhite,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: ColorsManager.greyColor.withAlpha(100),
                            spreadRadius: 3,
                            blurRadius: 10,
                            offset: const Offset(0, 20),
                          ),
                        ]),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Skeleton.leaf(
                            enabled: true,
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: ColorsManager.greyColor.withAlpha(50),
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                        verticalSpace(12),
                        Text(
                          r'Apple 2024 MacBook Pro (14-inch, Apple M4 chip with 10-core CPU and 10-core GPU, 16GB Unified Memoy, 512GB) - Space Black ; Arabic/English Keyboard',
                          style: TextStyleManager.medium14,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        verticalSpace(18),
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      '\$ 1,999',
                                      style: TextStyleManager.bold16,
                                    ),
                                    horizontalSpace(5),
                                    Skeleton.leaf(
                                      child: Text(
                                        '\$ 2,999',
                                        style:
                                            TextStyleManager.regular12.copyWith(
                                          decoration:
                                              TextDecoration.lineThrough,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                verticalSpace(4),
                                Text('in stock',
                                    style: TextStyleManager.regular14.copyWith(
                                        color: ColorsManager.primaryColor))
                              ],
                            ),
                            Spacer(),
                            Skeleton.leaf(
                              child: IconButton(
                                style: IconButton.styleFrom(
                                  backgroundColor: ColorsManager.primaryColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(8)),
                                  ),
                                ),
                                onPressed: () {},
                                icon: Icon(
                                  Icons.add,
                                  color: ColorsManager.greyColor.withAlpha(50),
                                ),
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }),
      ),
    );
  }
}
