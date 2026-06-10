import 'package:T_store_app/common/widgets/login_signup/form_divider.dart';
import 'package:T_store_app/common/widgets/login_signup/social_btn.dart';
import 'package:T_store_app/features/autentication/screens/signup/widgets/signup_form.dart';
import 'package:T_store_app/utils/constants/sizes.dart';
import 'package:T_store_app/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(TTexts.signupTitle, style: Theme.of(context).textTheme.headlineMedium,),
              const SizedBox(height: TSizes.spaceBtwSections,),

              // Form
              TSignupForm(),
              const SizedBox(height: TSizes.spaceBtwSections,),
              
              // Divider
              TFormDivider(dividerText: TTexts.orSignUpWith.capitalize!),
              const SizedBox(height: TSizes.spaceBtwSections,),

              // Social Buttons
              const TSocialsBtn(),
            ],
          ),
        ),
      ),
    );
  }
}

