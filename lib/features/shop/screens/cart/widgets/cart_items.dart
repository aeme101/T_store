import 'package:T_store_app/common/widgets/products/cart/add_remove_button.dart';
import 'package:T_store_app/common/widgets/products/cart/cart_item.dart';
import 'package:T_store_app/common/widgets/texts/product_price_text.dart';
import 'package:T_store_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class Tcartitems extends StatelessWidget {
  const Tcartitems({
    super.key,
    this.showAddRemoveButton = true,
  });

  final bool showAddRemoveButton;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      separatorBuilder: (_, __) => SizedBox(
        height: TSizes.spaceBtwSections,
      ),
      itemCount: 2,
      itemBuilder: (_, index) => Column(
        children: [
          Tcartitem(),
          if (showAddRemoveButton)
            SizedBox(
              height: TSizes.spaceBtwItems,
            ),
          if (showAddRemoveButton)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: 70,
                    ),

                    ///Add Remove Button
                    TproductQuantitywithAddRemoveButton(),
                  ],
                ),
                TProductPriceText(priceText: '256')
              ],
            )
        ],
      ),
    );
  }
}
