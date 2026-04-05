import 'package:ecommerce_app/core/resources/assets_manager.dart';
import 'package:ecommerce_app/core/resources/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/main_layout/favourite/presentation/bloc/wish_bloc.dart';

class HeartButton extends StatefulWidget {
  final void Function()? onTap;
  final String productId;
  const HeartButton({super.key, required this.onTap, required this.productId});

  @override
  State<HeartButton> createState() => _HeartButtonState();
}

class _HeartButtonState extends State<HeartButton> {
  String heartIcon = IconsAssets.icHeart;
  bool isClicked = false;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      // radius: 25,
      customBorder: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      onTap: () {
        BlocProvider.of<WishBloc>(context).add(AddProductToWishList(widget.productId??""));

        setState(() {
          isClicked = !isClicked;
          heartIcon =
              !isClicked ? IconsAssets.icHeart : IconsAssets.icClickedHeart;
          // widget.onTap?.call();
        });
      },
      child: Material(
        // borderRadius: BorderRadius.circular(2),
        color: ColorManager.white,
        elevation: 5,
        shape: const StadiumBorder(),
        shadowColor: ColorManager.black,
        child: Padding(
            padding: const EdgeInsets.all(6),
            child: ImageIcon(
              
              AssetImage(heartIcon),
              color: ColorManager.primary,
            )),
      ),
    );
  }
}
