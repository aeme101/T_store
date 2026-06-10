import 'package:T_store_app/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:T_store_app/common/widgets/images/circular_image.dart';
import 'package:T_store_app/common/widgets/texts/brand_title_with_verify_icon.dart';
import 'package:T_store_app/utils/constants/colors.dart';
import 'package:T_store_app/utils/constants/enums.dart';
import 'package:T_store_app/utils/constants/image_strings.dart';
import 'package:T_store_app/utils/constants/sizes.dart';
import 'package:T_store_app/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class TBrandCard extends StatelessWidget {
  const TBrandCard({super.key, this.onTap, required this.showBorder});

  final bool showBorder;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);

    return GestureDetector(
      onTap: onTap,
      child: TRoundedContainer(
        padding: EdgeInsets.all(TSizes.sm),
        showBorder: showBorder,
        backGroundColor: Colors.transparent,
        child: Row(
          children: [
            // Icon
            Flexible(
              child: TCircularImage(
                isNetworkImage: false,
                image: TImages.clothIcon,
                backgroundColor: Colors.transparent,
                overlayColor: isDark? 
                     TColors.white
                    : TColors.black,
              ),
            ),
            const SizedBox(
              width: TSizes.spaceBtwItems / 2,
            ),

            // text
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TBrandTitlewithVerifyIcon(
                    titleText: 'Nike',
                    brandTextSize: TextSizes.large,
                  ),
                  Text(
                    "256 products in stock right now",
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
