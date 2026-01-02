import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:store_app_am/core/theme/colors.dart';
import 'package:store_app_am/core/theme/text_style.dart';
import 'package:store_app_am/core/util/constans/spacing.dart';
import 'package:store_app_am/core/util/cubit/home_cubit.dart';
import 'package:store_app_am/core/util/cubit/home_state.dart';
import 'package:store_app_am/core/util/extensions/context_extention.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) {
        return current is GetProductDetailsLoadingState ||
            current is GetProductDetailsSuccessState ||
            current is GetProductDetailsErrorState;
      },
      builder: (context, state) {
        HomeCubit cubit = HomeCubit.get(context);
        final productDetails = cubit.productsDetails;
        if (state is GetProductDetailsLoadingState) {
          return ProductDetailsWidgetShammer();
        }
        if (state is GetProductDetailsErrorState) {
          return SizedBox.shrink();
        }
        return Scaffold(
          appBar: AppBar(
            elevation: 0,
            automaticallyImplyLeading: false,
            backgroundColor: Colors.transparent,
            actions: [
              IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_sharp,
                  color: ColorsManager.blackColor,
                ),
                onPressed: () {
                  context.pop();
                },
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(
                  Icons.shopping_cart_outlined,
                  color: ColorsManager.blackColor,
                ),
                onPressed: () {
                  // Handle cart action
                },
              ),
            ],
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    height: 240,
                    width: double.infinity,
                    child: Image.network(
                      'https://corsproxy.io/?${productDetails!.product.image}',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                verticalSpace(8),
                Divider(
                  thickness: 1,
                  color: ColorsManager.greyColor.withAlpha(50),
                ),
                verticalSpace(8),
                Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Text(
                    productDetails.product.sku ?? '',
                    style: TextStyleManager.extraLight16.copyWith(
                      color: ColorsManager.greyColor,
                    ),
                  ),
                ),
                verticalSpace(4),
                Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Text(
                    productDetails.product.name ?? 'Not found',
                    style: TextStyleManager.medium18,
                  ),
                ),
                verticalSpace(8),
                Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Text(
                    '\$ ${NumberFormat('#,##0').format(double.parse(productDetails.product.effectivePrice ?? '0'))}',
                    style: TextStyleManager.bold16.copyWith(
                      color: ColorsManager.primaryColor,
                    ),
                  ),
                ),
                verticalSpace(4),
                Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Row(
                    children: [
                      Text(
                        'Availability: ',
                        style: TextStyleManager.regular16.copyWith(
                          color: ColorsManager.greyColor,
                        ),
                      ),
                      Text(
                        (productDetails.product.stockQuantity ?? 0) > 0
                            ? 'In Stock (${productDetails.product.stockQuantity ?? 0})'
                            : 'Out of Stock',
                        style: TextStyleManager.extraLight16.copyWith(
                          color: ColorsManager.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                verticalSpace(30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          alignment: Alignment.center,
                          padding: EdgeInsets.fromLTRB(60, 12, 60, 12),
                          decoration: BoxDecoration(
                            color: ColorsManager.primaryColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Buy Now',
                            style: TextStyleManager.extraLight16
                                .copyWith(color: ColorsManager.colorWhite),
                          ),
                        ),
                      ),
                      horizontalSpace(14),
                      Expanded(
                        child: Container(
                          alignment: Alignment.center,
                          padding: EdgeInsets.fromLTRB(60, 12, 60, 12),
                          decoration: BoxDecoration(
                            color: ColorsManager.greyColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Add to Cart',
                            style: TextStyleManager.extraLight16
                                .copyWith(color: ColorsManager.blackColor),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                verticalSpace(30),
                Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Text(
                    'Description',
                    style: TextStyleManager.extraLight16,
                  ),
                ),
                verticalSpace(6),
                Padding(
                  padding: EdgeInsetsGeometry.fromLTRB(32, 0, 32, 0),
                  child: Text(
                    productDetails.product.description ?? '',
                    style: TextStyleManager.light14
                        .copyWith(color: ColorsManager.greyColor),
                  ),
                ),
                verticalSpace(50),
              ],
            ),
          ),
        );
      },
    );
  }
}

class ProductDetailsWidgetShammer extends StatelessWidget {
  const ProductDetailsWidgetShammer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_sharp,
              color: ColorsManager.blackColor,
            ),
            onPressed: () {
              context.pop();
            },
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(
              Icons.shopping_cart_outlined,
              color: ColorsManager.blackColor,
            ),
            onPressed: () {
              // Handle cart action
            },
          ),
        ],
      ),
      body: Skeletonizer(
        enabled: true,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                    height: 240,
                    width: double.infinity,
                    child: Skeleton.leaf(
                      child: Container(
                        decoration: BoxDecoration(
                          color: ColorsManager.greyColor.withAlpha(50),
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    )),
              ),
              verticalSpace(8),
              Divider(
                thickness: 1,
                color: ColorsManager.greyColor.withAlpha(50),
              ),
              verticalSpace(8),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Text(
                  'Apple',
                  style: TextStyleManager.extraLight16.copyWith(
                    color: ColorsManager.greyColor,
                  ),
                ),
              ),
              verticalSpace(4),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Text(
                  'iPhone 14 Pro Max',
                  style: TextStyleManager.medium18,
                ),
              ),
              verticalSpace(8),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Text(
                  '\$1,199.00',
                  style: TextStyleManager.bold16.copyWith(
                    color: ColorsManager.primaryColor,
                  ),
                ),
              ),
              verticalSpace(4),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  children: [
                    Text(
                      'Availability: ',
                      style: TextStyleManager.regular16.copyWith(
                        color: ColorsManager.greyColor,
                      ),
                    ),
                    Text(
                      'In Stock (10)',
                      style: TextStyleManager.extraLight16.copyWith(
                        color: ColorsManager.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              verticalSpace(30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Container(
                        alignment: Alignment.center,
                        padding: EdgeInsets.fromLTRB(60, 12, 60, 12),
                        decoration: BoxDecoration(
                          color: ColorsManager.greyColor.withAlpha(50),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'Buy Now',
                          style: TextStyleManager.extraLight16
                              .copyWith(color: ColorsManager.colorWhite),
                        ),
                      ),
                    ),
                    horizontalSpace(14),
                    Expanded(
                      child: Container(
                        alignment: Alignment.center,
                        padding: EdgeInsets.fromLTRB(60, 12, 60, 12),
                        decoration: BoxDecoration(
                          color: ColorsManager.greyColor.withAlpha(50),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'Add to Cart',
                          style: TextStyleManager.extraLight16
                              .copyWith(color: ColorsManager.blackColor),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              verticalSpace(30),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Text(
                  'Description',
                  style: TextStyleManager.extraLight16,
                ),
              ),
              verticalSpace(6),
              Padding(
                padding: EdgeInsetsGeometry.fromLTRB(32, 0, 32, 0),
                child: Text(
                  'The iPhone 14 Pro Max is the latest flagship smartphone from Apple, featuring a stunning 6.7-inch Super Retina XDR display, A16 Bionic chip for lightning-fast performance, and an advanced camera system with ProRAW and ProRes video capabilities. It offers up to 1TB of storage, 5G connectivity, and a sleek design with Ceramic Shield front cover for enhanced durability.',
                  style: TextStyleManager.light14
                      .copyWith(color: ColorsManager.greyColor),
                ),
              ),
              verticalSpace(50),
            ],
          ),
        ),
      ),
    );
  }
}
