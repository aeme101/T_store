import 'package:T_store_app/features/shop/screens/sub_catergory/sub_catergory.dart';
import 'package:flutter/material.dart';
import 'package:T_store_app/common/widgets/image_text_widget/vertical_image.dart';
import 'package:T_store_app/utils/constants/image_strings.dart';
import 'package:get/route_manager.dart';
import 'package:get/utils.dart';

class THomeCategories extends StatelessWidget {
  const THomeCategories({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: 6,
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index){
          return TVerticalImageText(image: TImages.shoeIcon, title: "Shoes", onTap: ()=> Get.to(() => SubCatergoriesScreen()),);
        }
      ),
    );
  }
}

