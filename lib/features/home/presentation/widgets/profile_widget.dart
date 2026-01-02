import 'package:flutter/material.dart';
import 'package:store_app_am/core/util/constans/routes.dart';
import 'package:store_app_am/core/util/extensions/context_extention.dart';
import 'package:store_app_am/features/home/presentation/widgets/profile_widget/profile_item_widget.dart';

class ProfileWidget extends StatelessWidget {
  const ProfileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: SafeArea(
        child:Column(
          children: [
            ProfileItemWidget(
              icon: Icons.person,
              onTap: () {},
              text: 'Profile',
            
            ),ProfileItemWidget(
              icon: Icons.location_city_outlined,
              onTap: () {
                context.push(Routes.addressesScreen);
              },
              text: 'Addresses',
            
            ),ProfileItemWidget(
              icon: Icons.shopping_cart_outlined,
              onTap: () {},
              text: 'Cart',
            
            ),ProfileItemWidget(
              icon: Icons.shopping_bag_outlined,
              onTap: () {},
              text: 'Orders',
            
            ),ProfileItemWidget(
              icon: Icons.language_outlined,
              onTap: () {},
              text: 'Language',
            
            ),ProfileItemWidget(
              icon: Icons.notifications_active_outlined,
              onTap: () {},
              text: 'Notifications',
            
            ),
          ],
        ),
      ),
      
    );
  }
}
