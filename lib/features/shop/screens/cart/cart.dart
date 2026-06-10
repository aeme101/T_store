import 'package:T_store_app/common/widgets/appbar/appbar.dart';
import 'package:T_store_app/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:T_store_app/features/shop/screens/checkout/checkout.dart';
import 'package:T_store_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(
        showBackArrow: true,
        title: Text(
          'Cart',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: Padding(
          padding: EdgeInsetsGeometry.all(TSizes.defaultSpace),
          
          ///items in cart
          child: Tcartitems()),

          ///Checkout Button
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: ElevatedButton(onPressed: ()=> Get.to(()=> CheckoutScreen()), child: Text('Checkout\$256.0')),
      ),
    );
  }
}
