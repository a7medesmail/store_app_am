import 'package:flutter/material.dart';
import 'package:store_app_am/core/theme/colors.dart';
import 'package:store_app_am/core/theme/text_style.dart';
import 'package:store_app_am/core/util/constans/spacing.dart';

// ignore: must_be_immutable
class ProfileItemWidget extends StatelessWidget {
   const ProfileItemWidget({super.key,required this.icon,required this.text,required this.onTap});
final IconData icon;
final String text;
final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return  Column(
      mainAxisSize: MainAxisSize.min,
          children: [
             InkWell(
                onTap: onTap,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 12.0,),
                  child: Row(
                    children: [
                    Icon(icon,size: 24,),
                    horizontalSpace(16),
                   
                    Text(text,style: TextStyleManager.extraLight14,),
                    Spacer(),
                    IconButton(icon: Icon(Icons.arrow_forward_ios_rounded,size: 18,),onPressed: () {
                      
                    },)
                  ]),
                ),
              ),
            
            Divider(
                    thickness: 1,
                    color: ColorsManager.greyColor.withAlpha(50),
                  ),
          ],
        );
  }
}