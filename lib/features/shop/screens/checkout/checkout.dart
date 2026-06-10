import 'package:T_store_app/common/widgets/appbar/appbar.dart';
import 'package:T_store_app/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:T_store_app/common/widgets/products/cart/coupon_widget.dart';
import 'package:T_store_app/common/widgets/success_screen/success_screen.dart';
import 'package:T_store_app/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:T_store_app/features/shop/screens/checkout/widgets/billing_amount_section.dart';
import 'package:T_store_app/features/shop/screens/checkout/widgets/billing_payment_section.dart';
import 'package:T_store_app/navigation_menu.dart';
import 'package:T_store_app/utils/constants/colors.dart';
import 'package:T_store_app/utils/constants/image_strings.dart';
import 'package:T_store_app/utils/constants/sizes.dart';
import 'package:T_store_app/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);

    return Scaffold(
      appBar: TAppBar(
        showBackArrow: true,
        title: Text(
          'Order Review',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              ///items in cart
              Tcartitems(showAddRemoveButton: false),
              SizedBox(
                height: TSizes.spaceBtwSections,
              ),

              ///Coupon TextField
              TcouponCode(),
              SizedBox(
                height: TSizes.spaceBtwSections,
              ),

              ///Billing Section
              TRoundedContainer(
                showBorder: true,
                padding: EdgeInsets.all(TSizes.md),
                backGroundColor: dark ? TColors.black : TColors.white,
                child: Column(
                  children: [
                    ///Pricing
                    TbillingAmountSection(),
                    SizedBox(
                      height: TSizes.spaceBtwItems,
                    ),

                    ///Divider
                    Divider(),
                    SizedBox(
                      height: TSizes.spaceBtwItems,
                    ),

                    ///Payment Method
                    TBillingPaymentSection(),
                    SizedBox(
                      height: TSizes.spaceBtwItems,
                    ),

                    ///Address
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: ElevatedButton(
            onPressed: () => Get.to(() => SuccessScreen(
                  image: TImages.successfulPaymentIcon,
                  title: 'Payment Success',
                  subtitle: 'Your item will be shipped soon!',
                  onPressed: () => Get.offAll(() => NavigationMenu()),
                )),
            child: Text('Checkout\$256.0')),
      ),
    );
  }
}
