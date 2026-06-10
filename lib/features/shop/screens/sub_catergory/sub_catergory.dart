import 'package:T_store_app/common/widgets/appbar/appbar.dart';
import 'package:T_store_app/common/widgets/images/rounded_images.dart';
import 'package:T_store_app/common/widgets/products/product_cards/product_card_horizontal.dart';
import 'package:T_store_app/common/widgets/texts/section_heading.dart';
import 'package:T_store_app/utils/constants/image_strings.dart';
import 'package:T_store_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class SubCatergoriesScreen extends StatelessWidget {
  const SubCatergoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(
        title: Text('Sports'),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              ///Banner
              TRoundedImage(
                width: double.infinity,
                imageUrl: TImages.banner3,
                applyImageRadius: true,
              ),
              SizedBox(
                height: TSizes.spaceBtwSections,
              ),

              //// Sub Catargories
              Column(
                children: [
                  ///heading
                  TSectionHeading(
                    title: 'Sports shirts',
                    onPressed: () {},
                  ),
                  SizedBox(
                    height: TSizes.spaceBtwItems / 2,
                  ),

                  SizedBox(
                    height: 120,
                    child: ListView.separated(
                      itemCount:4 ,
                      scrollDirection: Axis.horizontal ,
                      separatorBuilder: (context, index) =>SizedBox(width: TSizes.spaceBtwItems,), 
                        itemBuilder: (context, index) =>
                            TProductCardHorizontal()),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
