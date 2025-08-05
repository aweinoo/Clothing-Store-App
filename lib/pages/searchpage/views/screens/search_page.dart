import 'package:clothstore/pages/cartpage/views/cart_page.dart';
import 'package:clothstore/themes/app_colors.dart';
import 'package:clothstore/themes/app_text_styles.dart';
import 'package:clothstore/utils/size_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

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
                    Builder(
                      builder:
                          (context) => IconButton(
                            icon: SvgPicture.asset(
                              'assets/icons/menu.svg',
                              height: 18, // You can adjust size
                              width: 28,
                              colorFilter: ColorFilter.mode(
                                AppColors.primary,
                                BlendMode.srcIn,
                              ), // Optional: apply color filter if SVG supports it
                            ),
                            onPressed: () => Scaffold.of(context).openDrawer(),
                          ),
                    ),
                    SvgPicture.asset(
                      'assets/icons/logo.svg',
                      height: 30, // You can adjust size
                      width: 30,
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
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CartPage(),
                              ),
                            );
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
      // Filter Drawer
      drawer: Drawer(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(5),
            bottomRight: Radius.circular(5),
          ),
        ),
        child: Stack(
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
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [],
              ),
            ),
          ],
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

                    // Home Text and Category
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Home /',
                              style: AppTextStyles.headlineSmall.copyWith(
                                color: AppColors.tertiary,
                              ),
                            ),
                            Text(
                              'Products',
                              style: AppTextStyles.headlineSmall,
                            ),
                          ],
                        ),

                        Text('PRODUCTS', style: AppTextStyles.headlineLarge),
                      ],
                    ),

                    SizedBox(height: SizeConfig.screenHeight * 0.025),

                    // Search Box
                    Container(
                      height: 45,
                      padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.screenWidth * 0.04,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.fillbutton,
                        borderRadius: BorderRadius.circular(0),
                      ),
                      child: Row(
                        children: [
                          // Svg search icon
                          SvgPicture.asset(
                            'assets/icons/search.svg',
                            height: 15,
                            width: 15,
                          ),
                          const SizedBox(width: 10),

                          // Expanded text input field
                          Expanded(
                            child: TextField(
                              textAlign: TextAlign.right,
                              style: const TextStyle(fontSize: 16),
                              decoration: InputDecoration(
                                hintText: 'Search',
                                hintStyle: AppTextStyles.searchButton,
                                border: InputBorder.none,
                                isDense: true,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: SizeConfig.screenHeight * 0.03),

                    // Filters Tab
                    GestureDetector(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        spacing: 9,
                        children: [
                          Text(
                            'Filters',
                            style: AppTextStyles.headlineMedium.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: 18,
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: AppColors.primary,
                            size: 15,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: SizeConfig.screenHeight * 0.025),

                    ListView.builder(
                      itemCount: 10,
                      itemBuilder: (context, index) {
                        return GestureDetector();
                      },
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
