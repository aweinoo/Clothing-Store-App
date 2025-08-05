import 'dart:core';

import 'package:clothstore/themes/app_colors.dart';
import 'package:clothstore/themes/app_text_styles.dart';
import 'package:clothstore/utils/size_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ProductInfoWidget extends StatefulWidget {
  final String? imageUrl;
  final String? category;
  final String? price;
  final String? productName;
  final String? material;
  final List<String>? colors;
  final int? imageHeight;
  final int? imageWeight;
  final int? paddings;

  const ProductInfoWidget({
    super.key,
    this.imageUrl,
    this.category,
    this.price,
    this.productName,
    this.material,
    this.colors,
    this.imageHeight,
    this.imageWeight,
    this.paddings,
  });

  @override
  State<ProductInfoWidget> createState() => _ProductInfoWidgetState();
}

class _ProductInfoWidgetState extends State<ProductInfoWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: SizeConfig.blockWidth * 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: SizeConfig.screenHeight * 0.25,
            width: SizeConfig.screenWidth * 0.40,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.fillbutton),
              image: DecorationImage(
                image: NetworkImage(widget.imageUrl!),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(widget.material!, style: AppTextStyles.labelSmall),
              const SizedBox(width: 5),
              Text(widget.category!, style: AppTextStyles.labelSmall),
            ],
          ),
          const SizedBox(height: 5),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(
                width: 120,
                child: Text(
                  widget.productName!,
                  style: AppTextStyles.labelMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                ),
              ),
              const SizedBox(width: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SvgPicture.asset(
                    'assets/icons/dollar.svg',
                    colorFilter: ColorFilter.mode(
                      AppColors.primary,
                      BlendMode.srcIn,
                    ),
                    height: SizeConfig.screenHeight * 0.018,
                    width: SizeConfig.screenWidth * 0.018,
                  ),
                  const SizedBox(width: 2),
                  Text('${widget.price}', style: AppTextStyles.price),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
