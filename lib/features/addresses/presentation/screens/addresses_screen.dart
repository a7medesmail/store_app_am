import 'package:flutter/material.dart';
import 'package:store_app_am/core/theme/text_style.dart';
import 'package:store_app_am/core/util/constans/routes.dart';
import 'package:store_app_am/core/util/extensions/context_extention.dart';

class AddressesScreen extends StatelessWidget {
  const AddressesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 16),
        child: InkWell(
          onTap: () 
          {
            context.push( Routes.mapScreen);
          },
          child: Row(
            children: [
            Icon(Icons.add),
            Text('Add New Address',style: TextStyleManager.extraLight14,),
            Spacer(),
            Icon(Icons.arrow_forward_ios_rounded),
          ]),
        ),
      ),
    );
  }
}