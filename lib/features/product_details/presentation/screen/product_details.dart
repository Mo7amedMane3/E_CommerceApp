import 'package:ecommerce_app/core/resources/assets_manager.dart';
import 'package:ecommerce_app/core/resources/color_manager.dart';
import 'package:ecommerce_app/core/resources/styles_manager.dart';
import 'package:ecommerce_app/core/widget/custom_elevated_button.dart';
import 'package:ecommerce_app/features/product_details/presentation/bloc/product_details_states.dart';
import 'package:ecommerce_app/features/product_details/presentation/widgets/product_color.dart';
import 'package:ecommerce_app/features/product_details/presentation/widgets/product_description.dart';
import 'package:ecommerce_app/features/product_details/presentation/widgets/product_item.dart';
import 'package:ecommerce_app/features/product_details/presentation/widgets/product_label.dart';
import 'package:ecommerce_app/features/product_details/presentation/widgets/product_rating.dart';
import 'package:ecommerce_app/features/product_details/presentation/widgets/product_size.dart';
import 'package:ecommerce_app/features/product_details/presentation/widgets/product_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../di.dart' show getIt;
import '../../../products_screen/data/models/product_response.dart';
import '../bloc/product_details_bloc.dart' show ProductDetailsBloc;
import '../bloc/product_details_events.dart' show AddToCartEvent;

class ProductDetails extends StatelessWidget {
  Data product;

  ProductDetails({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ProductDetailsBloc>(),
      child: BlocConsumer<ProductDetailsBloc, ProductDetailsState>(
        listener: (context, state) {

        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: Text(
                'Product Details',
                style: getMediumStyle(color: ColorManager.appBarTitleColor)
                    .copyWith(fontSize: 20.sp),
              ),
              actions: [
                IconButton(
                    onPressed: () {},
                    icon: ImageIcon(
                      AssetImage(IconsAssets.icSearch),
                      color: ColorManager.primary,
                    )),
                IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.shopping_cart_outlined,
                      color: ColorManager.primary,
                    )),
              ],
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 50.h),
                child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  ProductSlider(
                    items: product.images
                        ?.map((e) => ProductItem(imageUrl: e))
                        .toList() ?? [],
                    initialIndex: 0,

                  ),
                  SizedBox(
                    height: 24.h,
                  ),
                  const ProductLabel(
                      productName: 'Nike Air Jordon',
                      productPrice: 'EGP 3,500'),
                  SizedBox(
                    height: 16.h,
                  ),
                  const ProductRating(
                      productBuyers: '3,230', productRating: '4.8 (7,500)'),
                  SizedBox(
                    height: 16.h,
                  ),
                  const ProductDescription(
                      productDescription:
                      'Nike is a multinational corporation that designs, develops, and sells athletic footwear ,apparel, and accessories'),
                  ProductSize(
                    size: const [35, 38, 39, 40],
                    onSelected: () {},
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Text('Color',
                      style: getMediumStyle(
                          color: ColorManager.appBarTitleColor)
                          .copyWith(fontSize: 18.sp)),
                  ProductColor(color: const [
                    Colors.red,
                    Colors.blueAccent,
                    Colors.green,
                    Colors.yellow,
                  ], onSelected: () {}),
                  SizedBox(
                    height: 48.h,
                  ),
                  Row(
                    children: [
                      Column(
                        children: [
                          Text(
                            'Total price',
                            style: getMediumStyle(
                                color: ColorManager.primary.withOpacity(.6))
                                .copyWith(fontSize: 18.sp),
                          ),
                          SizedBox(
                            height: 12.h,
                          ),
                          Text('EGP 3,500',
                              style:
                              getMediumStyle(
                                  color: ColorManager.appBarTitleColor)
                                  .copyWith(fontSize: 18.sp))
                        ],
                      ),
                      SizedBox(
                        width: 33.w,
                      ),
                      Expanded(
                        child: CustomElevatedButton(
                          label: 'Add to cart',
                          onTap: () {
                            context.read<ProductDetailsBloc>().add(
                                AddToCartEvent(product.id.toString()));
                          },
                          prefixIcon: Icon(
                            Icons.add_shopping_cart_outlined,
                            color: ColorManager.white,
                          ),
                        ),
                      )
                    ],
                  )
                ]),
              ),
            ),
          );
        },
      ),
    );
  }
}
