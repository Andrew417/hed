import 'package:bookia/components/appBar/app_bar_with_back.dart';
import 'package:bookia/components/buttons/black_button.dart';
import 'package:bookia/core/constants/app_images.dart';
import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:bookia/features/home/data/models/book_product_response/product.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class BookDescriptionScreen extends StatelessWidget {
  const BookDescriptionScreen({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWithBack(
        actionWidget: IconButton(
          onPressed: () {},
          icon: SvgPicture.asset(AppImages.wishlistSvg),
        ),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    Hero(
                      tag: product.key ?? '',
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(10),
                        child: SizedBox(
                          height: 280,
                          child: CachedNetworkImage(
                            imageUrl: product.image ?? '',
                          ),
                        ),
                      ),
                    ),

                    Gap(10),
                    Text(
                      product.name ?? '',
                      style: TextStyles.getSize26(fontSize: 30),
                    ),
                    Gap(5),
                    Text(
                      product.category ?? "",
                      style: TextStyles.getSize16(color: AppColors.primary),
                    ),
                  ],
                ),
              ),

              Gap(10),
              Text(
                product.description ?? '',
                style: TextStyles.getSize18(),
                textAlign: TextAlign.justify,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("\$${product.price}", style: TextStyles.getSize24()),
              Gap(40),
              Expanded(
                child: BlackButton(
                  height: 55,
                  width: 30,
                  borderRadius: 8,
                  text: 'Add to Cart',
                  style: TextStyles.getSize18(color: AppColors.white),
                  onPressed: () {},
                  // onPressed: () {
                  // cubit.addToCart(product.id ?? 0);
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
