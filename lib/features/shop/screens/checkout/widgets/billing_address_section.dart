import 'package:T_store_app/common/widgets/texts/section_heading.dart';
import 'package:T_store_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class TbillingAddressSection extends StatelessWidget {
  const TbillingAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       TSectionHeading(
          title: 'Shipping Address',
          buttonTitle: 'change',
          onPressed: () {},
        ),
        Text('Coding with T', style: Theme.of(context).textTheme.bodyLarge,),
  SizedBox(height: TSizes.spaceBtwItems/2,),
        Row(
          children: [
            Icon(Icons.phone, color: Colors.grey, size: 16,),
            SizedBox( width: TSizes.spaceBtwItems,),
            Text('+234-916-5163050', style: Theme.of(context).textTheme.bodyMedium),

          ],
        ),
        SizedBox(height: TSizes.spaceBtwItems/2,),

        Row(
          children: [
            Icon(Icons.location_history, color: Colors.grey, size: 16,),
            SizedBox( width: TSizes.spaceBtwItems,),
            Expanded(child: Text('South Liana, Maine 87695, USA', style: Theme.of(context).textTheme.bodyMedium, softWrap: true,)),

          ],
        ),
        SizedBox(height: TSizes.spaceBtwItems/2,),

      ],
    );
  }
}