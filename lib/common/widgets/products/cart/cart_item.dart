import 'package:T_store_app/common/widgets/images/rounded_images.dart';
import 'package:T_store_app/common/widgets/texts/brand_title_with_verify_icon.dart';
import 'package:T_store_app/common/widgets/texts/product_title_text.dart';
import 'package:T_store_app/utils/constants/colors.dart';
import 'package:T_store_app/utils/constants/image_strings.dart';
import 'package:T_store_app/utils/constants/sizes.dart';
import 'package:T_store_app/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class Tcartitem extends StatelessWidget {
  const Tcartitem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        //image
        TRoundedImage(
          imageUrl: TImages.productImage1,
          width: 60,
          height: 60,
          padding: EdgeInsets.all(TSizes.sm),
          backgroundColor: THelperFunctions.isDarkMode(context)
              ? TColors.darkGrey
              : TColors.light,
        ),
        const SizedBox(width: TSizes.spaceBtwItems),
        ///Title, price,&sizes
        
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TBrandTitlewithVerifyIcon(titleText: 'Nike'),
              const Flexible(child:TProductTitleText(title: 'Black Sports shoes', maxLines: 1,)),
              ///Attributes
              
           Text.rich(
            TextSpan(
              children: [
                TextSpan(text: 'Color', style: Theme.of(context).textTheme.bodySmall),
                 TextSpan(text: 'Green', style: Theme.of(context).textTheme.bodyLarge),
                  TextSpan(text: 'Size', style: Theme.of(context).textTheme.bodySmall),
                 TextSpan(text: 'UK 08', style: Theme.of(context).textTheme.bodyLarge),
              ]
          
              )
           )
            ],
          ),
        )
      ],
    );
  }
}
