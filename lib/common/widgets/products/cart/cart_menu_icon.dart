
import 'package:T_store_app/features/shop/screens/cart/cart.dart';
import 'package:T_store_app/utils/constants/colors.dart';
import 'package:T_store_app/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:iconsax/iconsax.dart';


class TCartCounterIcon extends StatelessWidget {
  const TCartCounterIcon({
    super.key,
      this.iconColor,
      required this.onPressed
  });
  final Color? iconColor;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    
    return Stack(
     children: [
        IconButton(onPressed:()=> Get.to(() => const CartScreen()), icon: Icon(Iconsax.shopping_bag, color: iconColor ?? (dark ? TColors.white : TColors.black))),
        Positioned(
         right: 0,
          child: Container(
           width: 18,
           height: 18,
           decoration: BoxDecoration(
             color: dark ? TColors.white.withAlpha(250) : TColors.black.withAlpha(250),
            borderRadius: BorderRadius.circular(100),
           ),
           child: Center(child: Text('14', style: dark ? Theme.of(context).textTheme.labelLarge!.apply(color: TColors.black, fontSizeFactor: 0.8) : Theme.of(context).textTheme.labelLarge!.apply(color: TColors.white, fontSizeFactor: 0.8))),
          ),
        )
     ],
    );
  }
}

