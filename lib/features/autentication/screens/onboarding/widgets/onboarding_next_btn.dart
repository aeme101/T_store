import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:T_store_app/features/autentication/controllers.onboarding/onboarding_controller.dart';
import 'package:T_store_app/utils/constants/colors.dart';
import 'package:T_store_app/utils/constants/sizes.dart';
import 'package:T_store_app/utils/device/device_utility.dart';
import 'package:T_store_app/utils/helpers/helper_functions.dart';

class OnboardingNextBtn extends StatelessWidget {
  const OnboardingNextBtn({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    final controller = OnboardingController.instance;

    return Positioned(
      right: TSizes.defaultSpace,
      bottom: TDeviceUtils.getBottomNavigationBarHeight(),
      child: ElevatedButton(
        onPressed: () => controller.nextPage(),
        style: ElevatedButton.styleFrom(
          shape: CircleBorder(), 
          backgroundColor: dark ? TColors.primary : Colors.black
        ),
        child: Icon(Iconsax.arrow_right_3)
    ));
  }
}
