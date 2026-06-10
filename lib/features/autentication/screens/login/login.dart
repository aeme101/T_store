import 'package:T_store_app/common/styles/spacing_styles.dart';
import 'package:T_store_app/common/widgets/login_signup/form_divider.dart';
import 'package:T_store_app/common/widgets/login_signup/social_btn.dart';
import 'package:T_store_app/features/autentication/screens/login/widgets/login_form.dart';
import 'package:T_store_app/features/autentication/screens/login/widgets/login_header.dart';
import 'package:T_store_app/utils/constants/sizes.dart';
import 'package:T_store_app/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: TSpacingStyle.paddingWithAppBarHeight,
          child: Column(
            children: [
              // logo, title and subtitle
              LoginHeader(),

              // FORM
              LoginForm(),

              // Divider
              TFormDivider(
                dividerText: TTexts.orSignInWith.capitalize!,
              ),
              const SizedBox(
                height: TSizes.spaceBtwSections,
              ),

              // fOOTER
              TSocialsBtn(),
            ],
          ),
        ),
      ),
    );
  }
}
