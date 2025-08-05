import 'package:clothstore/pages/cartpage/model/cartdata.dart';
import 'package:clothstore/pages/cartpage/viewmodel/cartdata_model.dart';
import 'package:clothstore/pages/cartpage/views/cart_page.dart';
import 'package:clothstore/pages/detailpage/viewmodel/productdetail_model.dart';
import 'package:clothstore/themes/app_colors.dart';
import 'package:clothstore/themes/app_text_styles.dart';
import 'package:clothstore/utils/size_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class ProductDetailPage extends StatefulWidget {
  final String productId;
  const ProductDetailPage({super.key, required this.productId});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int selectedImageIndex = 0;
  int selectedColorIndex = 0;
  int selectedSizeIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductdetailModel>(
        context,
        listen: false,
      ).fetchDetails(widget.productId);
    });
  }

  Color getColorFromName(String colorName) {
    switch (colorName.toLowerCase()) {
      case 'red':
        return Colors.red;
      case 'blue':
        return Colors.blue;
      case 'green':
        return Colors.green;
      case 'yellow':
        return Colors.yellow;
      case 'black':
        return Colors.black;
      case 'white':
        return Colors.white;
      case 'orange':
        return Colors.orange;
      case 'purple':
        return Colors.purple;
      case 'pink':
        return Colors.pink;
      case 'brown':
        return Colors.brown;
      case 'maroon':
        return const Color(0xFF800000);
      case 'grey':
      case 'gray':
        return Colors.grey;
      case 'light grey':
      case 'light gray':
        return const Color(0xFFD3D3D3);
      case 'off white':
        return const Color(0xFFF8F8F8);
      default:
        return Colors.grey; // fallback
    }
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); // Initialize responsive config
    return Scaffold(
      extendBodyBehindAppBar: true,

      // Appbar --> arrow, Cart Icon, Profile Icon
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.screenWidth * 0.04,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(color: AppColors.transparent),

                // // Noise texture overlay
                // Positioned.fill(
                //   child: Image.asset(
                //     'assets/images/grain_texture.png',
                //     fit: BoxFit.cover,
                //     color: AppColors.background.withValues(alpha: 0.1),
                //     colorBlendMode: BlendMode.overlay,
                //   ),
                // ),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          style: ButtonStyle(
                            padding: WidgetStateProperty.all(
                              const EdgeInsets.all(0),
                            ),
                          ),
                          icon: SvgPicture.asset(
                            'assets/icons/cart.svg',
                            height: 40, // You can adjust size
                            width: 40,
                          ),
                          onPressed: () {
                            // Navigate to cart page
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CartPage(),
                              ),
                            );
                          },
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
                          onPressed: () {
                            // Navigate to profile page
                            // Navigator.pushNamed(context, '/profile');
                          },
                        ),
                      ],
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
            child: Consumer<ProductdetailModel>(
              builder: (context, viewModel, _) {
                if (viewModel.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (viewModel.details.isEmpty) {
                  return const Center(child: Text('No products available'));
                }
                final product = viewModel.details[0];

                // 3. Show big image using selectedImageIndex
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: SizeConfig.screenHeight * 0.66,
                      width: SizeConfig.screenWidth,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.fillbutton),
                        image: DecorationImage(
                          image: NetworkImage(
                            product.image[selectedImageIndex],
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: SizeConfig.screenHeight * 0.04),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.screenWidth * 0.04,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: SizeConfig.screenHeight * 0.1,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: product.image.length,
                              itemBuilder: (context, index) {
                                final imageUrl = product.image[index];
                                final isSelected = index == selectedImageIndex;
                                return Padding(
                                  padding: EdgeInsets.only(
                                    right: SizeConfig.blockWidth * 4,
                                  ),
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        selectedImageIndex =
                                            index; // 2. Update index
                                      });
                                    },
                                    child: Opacity(
                                      opacity:
                                          isSelected
                                              ? 1.0
                                              : 0.5, // 4. Highlight
                                      child: Container(
                                        height: SizeConfig.screenHeight * 0.1,
                                        width: SizeConfig.screenWidth * 0.15,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color:
                                                isSelected
                                                    ? AppColors.fillbutton
                                                    : AppColors.fillbutton,
                                            width: 1,
                                          ),
                                          image: DecorationImage(
                                            image: NetworkImage(imageUrl),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          SizedBox(height: SizeConfig.screenHeight * 0.03),
                          // Product name and favorite icon
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                product.name.toUpperCase(),
                                style: AppTextStyles.headlineSmall.copyWith(
                                  fontSize: 14,
                                ),
                              ),

                              GestureDetector(
                                onTap: () {},
                                child: Container(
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
                              ),
                            ],
                          ),

                          SizedBox(height: SizeConfig.screenHeight * 0.03),

                          // Price
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'MRP incl. of all taxes',
                                style: AppTextStyles.price.copyWith(
                                  fontSize: 13,
                                  color: AppColors.secondary,
                                  wordSpacing: 2.5,
                                ),
                              ),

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
                                  Text(
                                    '${product.price}',
                                    style: AppTextStyles.price,
                                  ),
                                ],
                              ),
                            ],
                          ),

                          SizedBox(height: SizeConfig.screenHeight * 0.03),

                          // description
                          Text(
                            product.description,
                            style: AppTextStyles.headlineSmall.copyWith(
                              fontSize: 10,
                              height: 1.3,
                              wordSpacing: 1,
                            ),
                          ),

                          SizedBox(height: SizeConfig.screenHeight * 0.03),

                          // color
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Color',
                                style: AppTextStyles.labelMedium.copyWith(
                                  letterSpacing: 2,
                                  color: AppColors.secondary,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              SizedBox(height: SizeConfig.screenHeight * 0.01),
                              // Colors
                              SizedBox(
                                height: 37,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: product.color.length,
                                  itemBuilder: (context, index) {
                                    final colorName = product.color[index];
                                    final isSelected =
                                        index == selectedColorIndex;
                                    final color = getColorFromName(colorName);
                                    return GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          selectedColorIndex = index;
                                        });
                                      },
                                      child: Container(
                                        height: SizeConfig.screenHeight * 0.02,
                                        width: SizeConfig.screenWidth * 0.09,
                                        margin: EdgeInsets.only(right: 25),
                                        decoration: BoxDecoration(
                                          color: color,
                                          border: Border.all(
                                            color: AppColors.borderbutton,

                                            width: isSelected ? 1 : 0,
                                          ),
                                        ),
                                        child:
                                            isSelected
                                                ? Center(
                                                  child: Icon(
                                                    Icons.check,
                                                    color: AppColors.fillbutton,
                                                    size: 20,
                                                  ),
                                                )
                                                : null,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: SizeConfig.screenHeight * 0.04),

                          // sizes
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Size',
                                style: AppTextStyles.labelMedium.copyWith(
                                  letterSpacing: 2,
                                  color: AppColors.secondary,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              SizedBox(height: SizeConfig.screenHeight * 0.01),
                              SizedBox(
                                height: 40,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: product.sizes.length,
                                  itemBuilder: (context, index) {
                                    final size = product.sizes[index];
                                    final isSelected =
                                        index == selectedSizeIndex;
                                    return GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          selectedSizeIndex = index;
                                        });
                                      },
                                      child: Container(
                                        height: SizeConfig.screenHeight * 0.05,
                                        width: SizeConfig.screenWidth * 0.11,
                                        margin: EdgeInsets.only(
                                          right: SizeConfig.screenWidth * 0.05,
                                        ),
                                        padding: EdgeInsets.symmetric(
                                          horizontal:
                                              SizeConfig.screenWidth * 0.02,
                                        ),
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color:
                                              isSelected
                                                  ? AppColors.regular
                                                  : Colors.transparent,
                                          border: Border.all(
                                            color: AppColors.borderbutton,
                                            width: isSelected ? 2 : 1,
                                          ),
                                        ),
                                        child: Text(
                                          size,
                                          style: AppTextStyles.labelMedium,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              SizedBox(height: SizeConfig.screenHeight * 0.02),
                              Row(
                                children: [
                                  GestureDetector(
                                    child: Text(
                                      'FIND YOUR SIZE | ',
                                      style: AppTextStyles.filterButton
                                          .copyWith(
                                            color: AppColors.tertiary,
                                            letterSpacing: 1,
                                          ),
                                    ),
                                  ),
                                  GestureDetector(
                                    child: Text(
                                      'MEASUREMENTS GUIDE ',
                                      style: AppTextStyles.filterButton
                                          .copyWith(
                                            color: AppColors.tertiary,
                                            letterSpacing: 1,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          SizedBox(height: SizeConfig.screenHeight * 0.03),
                        ],
                      ),
                    ),
                    // add to cart button
                    GestureDetector(
                      onTap: () {
                        final product = viewModel.details[0];
                        final cartItem = CartData(
                          id: product.id,
                          name: product.name,
                          price: product.price,
                          image: product.image[selectedImageIndex],
                          color: product.color[selectedColorIndex],
                          size: product.sizes[selectedSizeIndex],
                          quantity: 1,
                          material: product.material,
                          category: product.category,
                        );
                        Provider.of<CartDataModel>(
                          context,
                          listen: false,
                        ).addToCart(cartItem);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Added to cart!')),
                        );
                      },
                      child: Container(
                        alignment: Alignment.center,

                        width: SizeConfig.screenWidth,
                        height: SizeConfig.screenHeight * 0.08,
                        decoration: BoxDecoration(color: AppColors.fillbutton),
                        child: Text(
                          'ADD TO CART',
                          style: AppTextStyles.pageButton,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
