import 'package:clothstore/pages/cartpage/viewmodel/cartdata_model.dart';
import 'package:clothstore/pages/detailpage/views/detail_page.dart';
import 'package:clothstore/utils/size_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:clothstore/themes/app_colors.dart';
import 'package:clothstore/themes/app_text_styles.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); // Initialize responsive config

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.screenWidth * 0.03,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(color: AppColors.background),

                // Noise texture overlay
                Positioned.fill(
                  child: Image.asset(
                    'assets/images/grain_texture.png',
                    fit: BoxFit.cover,
                    color: AppColors.background.withValues(alpha: 0.1),
                    colorBlendMode: BlendMode.overlay,
                  ),
                ),
                // Row for drawer and actions
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: SvgPicture.asset(
                        'assets/icons/left_arrow.svg',
                        height: 12, // You can adjust size
                        width: 12,
                      ),
                    ),
                    SvgPicture.asset(
                      'assets/icons/logo.svg',
                      height: 30, // You can adjust size
                      width: 30,
                    ),

                    IconButton(
                      style: ButtonStyle(
                        padding: WidgetStateProperty.all(
                          const EdgeInsets.all(0),
                        ),
                      ),
                      icon: SvgPicture.asset(
                        'assets/icons/profile.svg',
                        height: 40, // You can adjust size
                        width: 40,
                      ),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),

      body: Stack(
        children: [
          // Base white background
          Container(color: AppColors.background),

          // Noise texture overlay
          Positioned.fill(
            child: Image.asset(
              'assets/images/grain_texture.png',
              fit: BoxFit.cover,
              color: AppColors.background.withValues(alpha: 0.1),
              colorBlendMode: BlendMode.overlay,
            ),
          ),

          // Content
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.screenWidth * 0.05,
              ),
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: SizeConfig.screenHeight * 0.05),

                    // Category Section [Shopping bag / Favourites]
                    Row(
                      spacing: SizeConfig.screenWidth * 0.07,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Shopping bag Text
                        Text(
                          'SHOPPING BAG',
                          style: AppTextStyles.headlineSmall.copyWith(
                            color: AppColors.primary,
                          ),
                        ),

                        // Favourite Section
                        GestureDetector(
                          onTap: () {},
                          child: Row(
                            spacing: SizeConfig.screenWidth * 0.02,
                            children: [
                              Container(
                                height: 30,
                                width: 30,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: AppColors.regular,
                                ),
                                child: SvgPicture.asset(
                                  'assets/icons/favourite.svg',
                                  height: 10,
                                  width: 10,
                                  colorFilter: ColorFilter.mode(
                                    AppColors.primary,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                              Text(
                                'FAVOURITES',
                                style: AppTextStyles.headlineSmall.copyWith(
                                  color: Color(0xff8A8A8A),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: SizeConfig.screenHeight * 0.03),

                    SizedBox(
                      height: SizeConfig.screenHeight * 0.66,
                      width: SizeConfig.screenWidth * 0.64,
                      child: Consumer<CartDataModel>(
                        builder: (context, viewModel, _) {
                          if (viewModel.isLoading) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }

                          if (viewModel.cart.isEmpty) {
                            return const Center(
                              child: Text('No products available'),
                            );
                          }
                          return ListView.builder(
                            itemCount: viewModel.cart.length,
                            itemBuilder: (context, index) {
                              final product = viewModel.cart[index];
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (context) => ProductDetailPage(
                                            productId: product.id,
                                          ),
                                    ),
                                  );
                                },
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    right: SizeConfig.blockWidth * 2,
                                  ),
                                  child: Column(children: []),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
