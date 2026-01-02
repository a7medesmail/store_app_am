import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app_am/core/theme/colors.dart';
import 'package:store_app_am/core/theme/text_style.dart';
import 'package:store_app_am/core/util/cubit/home_cubit.dart';
import 'package:store_app_am/core/util/cubit/home_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    HomeCubit cubit = HomeCubit.get(context);
    return BlocBuilder<HomeCubit, HomeState>(buildWhen: (previous, current) {
      return current is ChangeBottomNavState;
    }, builder: (context, state) {
      return Scaffold(
        backgroundColor: const Color(0xFFEEEEEE).withAlpha(200),
        appBar: cubit.currentIndex == 1
            ? null
            : AppBar(
                elevation: 0,
                actions: [
                  Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: cubit.currentIndex == 0
                          ? IconButton(
                              icon: Icon(Icons.notifications_active_outlined,
                                  color: ColorsManager.textColor),
                              onPressed: () {},
                            )
                          : null),
                ],
                backgroundColor: Colors.transparent,
                title: Text(cubit.titles[cubit.currentIndex],
                    style: TextStyleManager.extraLight18),
                centerTitle: true,
                leading: cubit.currentIndex == 0
                    ? IconButton(
                        icon: Icon(
                          Icons.menu,
                          color: ColorsManager.textColor,
                        ),
                        onPressed: () {
                          // Handle menu action
                        },
                      )
                    : null,
              ),
        body: cubit.screens[cubit.currentIndex],
        bottomNavigationBar: Theme(
          data: Theme.of(context).copyWith(
              highlightColor: ColorsManager.greyColor.withAlpha(50),
              splashFactory: NoSplash.splashFactory),
          child: BottomNavigationBar(
            elevation: 0,
            backgroundColor: Colors.transparent,
            currentIndex: cubit.currentIndex,
            showSelectedLabels: true,
            showUnselectedLabels: true,
            type: BottomNavigationBarType.fixed,
            onTap: (index) {
              cubit.changeBottomNav(index);
            },
            unselectedItemColor: ColorsManager.greyColor,
            selectedItemColor: ColorsManager.primaryColor,
            selectedLabelStyle: TextStyleManager.medium10
                .copyWith(color: ColorsManager.primaryColor),
            unselectedLabelStyle: TextStyleManager.medium10
                .copyWith(color: ColorsManager.greyColor),
            items: [
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.all(10.0),
                  child: const Icon(Icons.home_outlined),
                ),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.all(10.0),
                  child: const Icon(Icons.saved_search_outlined),
                ),
                label: 'Explore',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.all(10.0),
                  child: const Icon(Icons.shopping_cart_outlined),
                ),
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.all(10.0),
                  child: const Icon(Icons.person_2_outlined),
                ),
                label: 'Profile',
              ),
            ],
          ),
        ),
      );
    });
  }
}
