import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app_am/core/util/constans/spacing.dart';
import 'package:store_app_am/core/util/cubit/home_cubit.dart';
import 'package:store_app_am/core/util/cubit/home_state.dart';
import 'package:store_app_am/features/home/presentation/widgets/home_widgets/banners_home_widgets.dart.dart';
import 'package:store_app_am/features/home/presentation/widgets/home_widgets/categories_home_widget.dart';
import 'package:store_app_am/features/home/presentation/widgets/home_widgets/product_home_widget.dart';

class HomeWidget extends StatelessWidget {
  const HomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BannersHomeWidgets(),
          CategoriesHomeWidget(),
          BlocBuilder<HomeCubit, HomeState>(
            buildWhen: (previous, current) {
              return current is GetCategoriesLoadingState ||
                  current is GetCategoriesSuccessState ||
                  current is GetCategoriesErrorState;
            },
            builder: (context, state) {
              if (state is GetCategoriesLoadingState) {
                return ProductHomeWidgetShammer();
              } else if (state is GetCategoriesErrorState) {
                return SizedBox.shrink();
              }
              return ProductHomeWidget();
            },
          ),
          verticalSpace(16),
        ],
      ),
    );
  }
}
