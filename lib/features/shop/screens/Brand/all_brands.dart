import 'package:T_store_app/common/widgets/appbar/appbar.dart';
import 'package:T_store_app/common/widgets/brands/brands_card.dart';
import 'package:T_store_app/common/widgets/layouts/grid_layout.dart';
import 'package:T_store_app/common/widgets/texts/section_heading.dart';
import 'package:T_store_app/features/shop/screens/Brand/brand_products.dart';
import 'package:T_store_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class AllBrandsScreen extends StatelessWidget {
  const AllBrandsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: TAppBar(
          title: Text('Brand'),
          showBackArrow: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(TSizes.spaceBtwItems),
            child: Column(
              children: [
                ///Heading
                TSectionHeading(
                  title: 'Brands',
                  showActionButton: false,
                ),
                SizedBox(
                  height: TSizes.spaceBtwItems,
                ),

                /// Brands
                TGridLayout(
                  itemCount: 10,
                  mainAxisExtent: 80,
                  itemBuilder: (context, index) => TBrandCard(
                    showBorder: true,
                    onTap: () => Get.to(() => BrandProducts()),
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
