import 'package:flutter/material.dart';
import 'package:T_store_app/common/widgets/layouts/grid_layout.dart';
import 'package:T_store_app/common/widgets/brands/brand_showcase.dart';
import 'package:T_store_app/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:T_store_app/common/widgets/texts/section_heading.dart';
import 'package:T_store_app/utils/constants/image_strings.dart';
import 'package:T_store_app/utils/constants/sizes.dart';

class TCategoryWidget extends StatelessWidget {
  const TCategoryWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              // Brands
              TBrandShowcase(images: [
              TImages.productImage3, TImages.productImage2, TImages.productImage1
            ],),
              TBrandShowcase(images: [
              TImages.productImage3, TImages.productImage2, TImages.productImage1
            ],),
      
            // Products
            TSectionHeading(title: "You might like", onPressed: () {},),
            const SizedBox(height: TSizes.spaceBtwItems,),
      
            TGridLayout(
              itemCount: 4, 
              itemBuilder: (_, index) => TProductCardVertical()
            ),
            const SizedBox(height: TSizes.spaceBtwItems,),

          ],
        ),
      ),]
    );
  }
}

