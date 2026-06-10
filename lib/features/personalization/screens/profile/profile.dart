import 'package:flutter/material.dart';
import 'package:T_store_app/common/widgets/appbar/appbar.dart';
import 'package:T_store_app/common/widgets/images/circular_image.dart';
import 'package:T_store_app/common/widgets/texts/section_heading.dart';
import 'package:T_store_app/features/personalization/screens/profile/widgets/profile_menu.dart';
import 'package:T_store_app/utils/constants/image_strings.dart';
import 'package:T_store_app/utils/constants/sizes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(
        showBackArrow: true,
        title: Text('Profile', style: Theme.of(context).textTheme.headlineMedium,),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile picture
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    TCircularImage(image: TImages.user, width: 80, height: 80),
                    TextButton(onPressed: (){}, child: const Text("Change profile picture")),
                  ],
                ),
              ),

              //DETAILS
              const SizedBox(height: TSizes.spaceBtwItems / 2,),
              const Divider(),
              const SizedBox(height: TSizes.spaceBtwItems),


              const TSectionHeading(title: "Profile Information", showActionButton: false,),
              const SizedBox(height: TSizes.spaceBtwItems),
              TProfileMenu(onPressed: () {  }, title: 'Name', value: 'Go_Aeme',),
              TProfileMenu(onPressed: () {  }, title: 'Username', value: 'aeme101',),

              // Heading Personal Info
              const SizedBox(height: TSizes.spaceBtwItems / 2,),
              const Divider(),
              const SizedBox(height: TSizes.spaceBtwItems),


              const TSectionHeading(title: 'Personal Information', showActionButton: false,),
              const SizedBox(height: TSizes.spaceBtwItems),



              TProfileMenu(onPressed: () {  }, title: 'User ID', value: '43298',),
              TProfileMenu(onPressed: () {  }, title: 'Email', value: 'afolayaneniolamary@gmail.com',),
              TProfileMenu(onPressed: () {  }, title: 'Phone Number', value: '+234 916 516 3050',),
              TProfileMenu(onPressed: () {  }, title: 'Gender', value: 'Female',),
              TProfileMenu(onPressed: () {  }, title: 'Date of Birth', value: '10 October, 1999',),

              const Divider(),
              const SizedBox(height: TSizes.spaceBtwItems),


              Center(
                child: TextButton(
                  onPressed: (){}, 
                  child: const Text("Close Account", style: TextStyle(color: Colors.red),)
                
                ),
              )


            ],
          ),
        ),
      )
    );
  }
}

