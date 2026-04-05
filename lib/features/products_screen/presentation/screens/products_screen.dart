import 'package:ecommerce_app/core/resources/values_manager.dart';
import 'package:ecommerce_app/features/main_layout/favourite/presentation/bloc/wish_bloc.dart';
import 'package:ecommerce_app/features/products_screen/presentation/widgets/custom_product_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';

import '../../../../core/resources/assets_manager.dart';
import '../../../../core/widget/home_screen_app_bar.dart';
import '../../../../di.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../../main_layout/categories/data/models/sub_category_model.dart';
import '../Bloc/product_bloc.dart';
import '../Bloc/product_event.dart';
import '../Bloc/product_state.dart';

class ProductsScreen extends StatelessWidget {
  String catId;

  ProductsScreen({super.key, required this.catId});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return MultiBlocProvider(
  providers: [
    BlocProvider(
      create: (context) => getIt<ProductBloc>()..add(GetProductsEvent(catId)),
),
    BlocProvider(
      create: (context) => getIt<WishBloc>(),
    ),
  ],
  child: BlocConsumer<ProductBloc, ProductState>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
            appBar:  HomeScreenAppBar(automaticallyImplyLeading: true,cartNumper: 0,

            ),
            body: Padding(
              padding: const EdgeInsets.all(AppPadding.p16),
              child: Column(
                children: [
                  Expanded(
                    child: GridView.builder(
                      itemCount: state.productResponse?.data?.length ?? 0,
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 7 / 10,
                      ),
                      itemBuilder: (context, index) {
                        return CustomProductWidget(
                          product: state.productResponse!.data![index],
                          image:  state.productResponse?.data?[index].imageCover??"",
                          title:
                          state.productResponse?.data?[index].title ?? "",
                          price:
                          state.productResponse?.data?[index].price
                              ?.toDouble() ??
                              0.0,
                          rating:
                          state.productResponse?.data?[index].ratingsAverage
                              ?.toDouble() ??
                              0.0,
                          discountPercentage: 10,
                          height: height,
                          width: width,
                          description:
                          state.productResponse?.data?[index].description ??
                              "",
                        );
                      },
                      scrollDirection: Axis.vertical,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
);
  }
}
