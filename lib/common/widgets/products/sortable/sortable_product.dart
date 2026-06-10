import 'package:T_store_app/common/widgets/layouts/grid_layout.dart';
import 'package:T_store_app/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:T_store_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class TSortableProduducts extends StatelessWidget {
  const TSortableProduducts({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ///Droppdown
        DropdownButtonFormField(
          decoration: InputDecoration(prefixIcon: Icon(Iconsax.sort)),
          items: [
            'Name',
            'Higher Price',
            'Lower Price',
            'Newest',
            'Popupality'
          ]
              .map((option) =>
                  DropdownMenuItem(value: option, child: Text(option)))
              .toList(),
          onChanged: (value) {},
        ),
        SizedBox(
          height: TSizes.spaceBtwSections,
        ),
    
        ///Products
        TGridLayout(itemCount:8, itemBuilder:(_,index) =>TProductCardVertical())
      ],
    );
  }
}