import 'package:T_store_app/common/widgets/images/circular_image.dart';
import 'package:T_store_app/utils/constants/colors.dart';
import 'package:T_store_app/utils/constants/image_strings.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class TUserProfileTile extends StatelessWidget {
  const TUserProfileTile({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: TCircularImage(
        image: TImages.user, 
        width: 50, 
        height: 50,
        padding: 0,
        
      ),
      title: Text("Go_Aeme", style:Theme.of(context).textTheme.headlineSmall!.apply(color: TColors.white)),
      subtitle: Text("afolayaneniolamary@gmail.com", style:Theme.of(context).textTheme.labelMedium!.apply(color: TColors.white)),
      trailing: IconButton(onPressed: onPressed, icon: const Icon(Iconsax.edit, color: TColors.white,)),
      
    
    );
  }
}