import 'package:T_store_app/common/styles/spacing_styles.dart';
import 'package:T_store_app/features/autentication/screens/login/login.dart';
import 'package:T_store_app/utils/constants/sizes.dart';
import 'package:T_store_app/utils/constants/text_strings.dart';
import 'package:T_store_app/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key, this.image, this.title, this.subtitle, required this.onPressed});
  final image, title, subtitle;
  final VoidCallback onPressed; 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: TSpacingStyle.paddingWithAppBarHeight * 2, 
          child: Column(
            children: [
              // IMAGE
              Image(image: 
                AssetImage(image), 
                width: THelperFunctions.screenWidth() * 0.6,
              ),
              const SizedBox(height: TSizes.spaceBtwSections,),

              // Title and subtitle
              Text(title, style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center,),
              const SizedBox(height: TSizes.spaceBtwItems,),
              Text(subtitle, style: Theme.of(context).textTheme.labelMedium, textAlign: TextAlign.center,),
               const SizedBox(height: TSizes.spaceBtwSections,),

              
               // button
              SizedBox(width: double.infinity, child: ElevatedButton(onPressed: ()=> Get.to(()=> LoginScreen()), child: const Text(TTexts.tContinue)),),
            ],
          ),
      ),
      ),
    );
  }
}