import 'package:T_store_app/common/widgets/texts/brand_title_text.dart';
import 'package:T_store_app/utils/constants/colors.dart';
import 'package:T_store_app/utils/constants/enums.dart';
import 'package:T_store_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class TBrandTitlewithVerifyIcon extends StatelessWidget {
  const TBrandTitlewithVerifyIcon({
    super.key,
    this.textColor,
    this.maxLines = 1,
    this.iconColor = TColors.primary,
    required this.titleText,
    this.textAlign = TextAlign.center,
    this.brandTextSize = TextSizes.small
    
  });

  final String titleText;
  final int maxLines;
  final Color? textColor, iconColor;
  final TextAlign? textAlign;
  final TextSizes brandTextSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: TBrandTitleText(
            title: titleText,
            color: textColor, 
            maxLines: maxLines,
            textAlign: textAlign,
            brandTextSize: brandTextSize

          ),
        ),
        const SizedBox(
          width: TSizes.xs,
        ),
        const Icon(
          Iconsax.verify5,
          color: TColors.primary,
          size: TSizes.iconXs,
        ),
      ],
    );
  }
}


