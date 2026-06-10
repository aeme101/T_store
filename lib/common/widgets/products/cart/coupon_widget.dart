import 'package:T_store_app/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:T_store_app/utils/constants/colors.dart';
import 'package:T_store_app/utils/constants/sizes.dart';
import 'package:T_store_app/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class TcouponCode extends StatelessWidget {
  const TcouponCode({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);

    return TRoundedContainer(
      showBorder: true,
      backGroundColor: dark ? TColors.dark : TColors.white,
      padding: EdgeInsets.only(
          top: TSizes.sm,
          bottom: TSizes.sm,
          right: TSizes.sm,
          left: TSizes.md),
      child: Row(
        children: [
          Flexible(
            child: TextFormField(
              decoration: InputDecoration(
                hintText: 'Have a prome code? Enter here',
                focusedBorder: InputBorder.none,
              ),
            ),
          ),
    
          ///Button
          SizedBox(
            width: 80,
          ),
          ElevatedButton(onPressed: () {}, 
          style: ElevatedButton.styleFrom(
            foregroundColor: dark? TColors.white.withValues(alpha: 0.5) :TColors.dark.withValues(alpha: 0.5),
            backgroundColor: Colors.grey.withValues(alpha: 0.2),
            side: BorderSide(color: Colors.grey.withValues(alpha: 0.1)),
          ),
          child: Text('Apply'))
        ],
      ),
    );
  }
}
