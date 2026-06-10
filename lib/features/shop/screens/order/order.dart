import 'package:T_store_app/common/widgets/appbar/appbar.dart';
import 'package:T_store_app/features/shop/screens/order/widgets/orders_list.dart';
import 'package:T_store_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      ///appbar
      appBar: TAppBar(title: Text('My Orders', style: Theme.of(context).textTheme.headlineSmall), showBackArrow: true,),
      body: Padding(padding: EdgeInsets.all(TSizes.defaultSpace),
      
      /// oders
      child: TorderListItems(),
      
      ),
    );
  }
}