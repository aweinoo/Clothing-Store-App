import 'package:clothstore/pages/cartpage/views/cart_page.dart';
import 'package:clothstore/pages/detailpage/views/detail_page.dart';
import 'package:clothstore/pages/homepage/viewmodel/gendercollection_model.dart';
import 'package:clothstore/pages/homepage/viewmodel/newcollection_model.dart';
import 'package:clothstore/themes/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:clothstore/utils/size_config.dart';
import 'package:clothstore/themes/app_colors.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    _horizontalscrollController.addListener(_horizontalscrollListener);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<NewCollectionModel>(context, listen: false).fetchProducts();
      Provider.of<GenderCollectionModel>(
        context,
        listen: false,
      ).fetchGProducts();
    });
  }

  final ScrollController _verticalscrollController = ScrollController();
  final ScrollController _horizontalscrollController = ScrollController();
  final double scrollAmount = 350;
  bool isAtStart = true;
  bool isAtEnd = false;
  int count = 1;
  String selectedGender = 'all';

  void _horizontalscrollListener() {
    setState(() {
      isAtStart = _horizontalscrollController.offset <= 0;
      isAtEnd =
          _horizontalscrollController.offset >=
          _horizontalscrollController.position.maxScrollExtent;
    });
  }

  void _scrollLeft() {
    final newPosition = _horizontalscrollController.offset - scrollAmount;
    if (newPosition <= 0) {
      _horizontalscrollController.animateTo(
        0,
        duration: Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    } else {
      _horizontalscrollController.animateTo(
        newPosition,
        duration: Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    }
  }

  void _scrollRight() {
    if (!isAtEnd) {
      _horizontalscrollController.animateTo(
        _horizontalscrollController.offset + scrollAmount,
        duration: Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    }
  }

  // Update your _count logic:
  void _count() {
    setState(() {
      if (count < 5) {
        count += 1;
      }
    });
  }

  void _less() {
    setState(() {
      count -= 4;
    });
  }

  @override
  void dispose() {
    _horizontalscrollController.removeListener(_horizontalscrollListener);
    _verticalscrollController.dispose();
    _horizontalscrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); // Initialize responsive config

    return Scaffold(
      extendBodyBehindAppBar: true,

      // Appbar --> Drawer, Logo, Cart Icon, Profile Icon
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
                children: [
                  SizedBox(height: 30),
                  Center(
                    child: SvgPicture.asset(
                      'assets/icons/logo.svg',
                      height: 70, // You can adjust size
                      width: 70,
                    ),
                  ),
                  SizedBox(height: 70),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Home", style: AppTextStyles.headlineLarge),
                      SvgPicture.asset('assets/icons/arrow.svg', height: 11),
                    ],
                  ),
                  SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Collection", style: AppTextStyles.headlineLarge),
                      SvgPicture.asset('assets/icons/arrow.svg', height: 11),
                    ],
                  ),
                  SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("New", style: AppTextStyles.headlineLarge),
                      SvgPicture.asset('assets/icons/arrow.svg', height: 11),
                    ],
                  ),
                ],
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
            controller: _verticalscrollController,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.screenWidth * 0.05,
                // vertical: SizeConfig.screenHeight * 0.01,
              ),
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: SizeConfig.screenHeight * 0.10),

                    // Gender Category
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: SizeConfig.screenHeight * 0.01,
                      children: [
                        Text('MEN', style: AppTextStyles.headlineMedium),
                        Text('WOMEN', style: AppTextStyles.headlineMedium),
                        Text('KIDS', style: AppTextStyles.headlineMedium),
                      ],
                    ),

                    SizedBox(height: SizeConfig.screenHeight * 0.03),

                    // Search Bar
                    Container(
                      height: 40,
                      padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.screenWidth * 0.04,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.fillbutton,
                        borderRadius: BorderRadius.circular(5),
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

                    SizedBox(height: SizeConfig.screenHeight * 0.06),

                    // New Collection
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Headline
                        Text(
                          'NEW COLLECTION',
                          style: AppTextStyles.headlineExtraLarge,
                        ),

                        SizedBox(height: SizeConfig.screenHeight * 0.01),
                        // Summer 2024
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 10,

                          children: [
                            Text('Summer', style: AppTextStyles.displayMedium),
                            Text('2024', style: AppTextStyles.displayMedium),
                          ],
                        ),

                        SizedBox(height: SizeConfig.screenHeight * 0.08),

                        // Gallery Slider
                        SizedBox(
                          height: SizeConfig.screenHeight * 0.35,
                          child: Consumer<NewCollectionModel>(
                            builder: (context, viewModel, _) {
                              if (viewModel.isLoading) {
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              }

                              if (viewModel.products.isEmpty) {
                                return const Center(
                                  child: Text('No products available'),
                                );
                              }

                              return ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount:
                                    viewModel.products.length > 10
                                        ? 10
                                        : viewModel.products.length,
                                itemBuilder: (context, index) {
                                  final product = viewModel.products[index];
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
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            height:
                                                SizeConfig.screenHeight * 0.25,
                                            width:
                                                SizeConfig.screenWidth * 0.40,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: AppColors.fillbutton,
                                              ),
                                              image: DecorationImage(
                                                image: NetworkImage(
                                                  product.imageUrl,
                                                ),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 10),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Text(
                                                product.material,
                                                style: AppTextStyles.labelSmall,
                                              ),
                                              const SizedBox(width: 5),
                                              Text(
                                                product.category,
                                                style: AppTextStyles.labelSmall,
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 5),
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              SizedBox(
                                                width: 120,
                                                child: Text(
                                                  product.name,
                                                  style:
                                                      AppTextStyles.labelMedium,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  softWrap: true,
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  SvgPicture.asset(
                                                    'assets/icons/dollar.svg',
                                                    colorFilter:
                                                        ColorFilter.mode(
                                                          AppColors.primary,
                                                          BlendMode.srcIn,
                                                        ),
                                                    height:
                                                        SizeConfig
                                                            .screenHeight *
                                                        0.018,
                                                    width:
                                                        SizeConfig.screenWidth *
                                                        0.018,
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
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),

                        // Go To Shop ---> Button
                        Container(
                          // color: AppColors.warning,
                          child: TextButton(
                            style: ButtonStyle(
                              padding: WidgetStateProperty.all(
                                const EdgeInsets.all(0),
                              ),
                            ),
                            onPressed: () {},
                            child: Container(
                              height: 45,
                              width: 190,
                              decoration: BoxDecoration(
                                color: AppColors.fillbutton,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Text(
                                    'Go To Shop',
                                    style: AppTextStyles.pageButton,
                                  ),
                                  SvgPicture.asset(
                                    'assets/icons/arrow.svg',
                                    height: 11,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: SizeConfig.screenHeight * 0.09),

                    // New this week
                    Column(
                      children: [
                        // New This Week and Notification
                        Row(
                          children: [
                            Text(
                              'NEW \nTHIS WEEK',
                              style: AppTextStyles.headlineExtraLarge,
                            ),
                            Text('(50)', style: AppTextStyles.infoButton),
                          ],
                        ),

                        SizedBox(height: 20),

                        // See All and right arrow icon
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            style: ButtonStyle(
                              padding: WidgetStateProperty.all(
                                const EdgeInsets.all(0),
                              ),
                            ),
                            onPressed: () {},
                            child: SizedBox(
                              height: 30,
                              width: 100,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Text(
                                    'See All',
                                    style: AppTextStyles.labelSmall.copyWith(
                                      fontSize: 12,
                                    ),
                                  ),
                                  SvgPicture.asset(
                                    'assets/icons/arrow.svg',
                                    colorFilter: ColorFilter.mode(
                                      AppColors.tertiary,
                                      BlendMode.srcIn,
                                    ),
                                    height: 10,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        // Gallery Slider this week
                        SizedBox(
                          height: SizeConfig.screenHeight * 0.525,
                          child: Consumer<NewCollectionModel>(
                            builder: (context, viewModel, _) {
                              if (viewModel.isLoading) {
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              }

                              if (viewModel.products.isEmpty) {
                                return const Center(
                                  child: Text('No products available'),
                                );
                              }

                              return ListView.builder(
                                controller: _horizontalscrollController,
                                scrollDirection: Axis.horizontal,

                                itemCount:
                                    viewModel.products.length > 4
                                        ? 4
                                        : viewModel.products.length,
                                itemBuilder: (context, index) {
                                  final product = viewModel.products[index];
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
                                        right: SizeConfig.blockWidth * 6,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Stack(
                                            children: [
                                              Container(
                                                height:
                                                    SizeConfig.screenHeight *
                                                    0.45,
                                                width:
                                                    SizeConfig.screenWidth *
                                                    0.80,
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color: AppColors.fillbutton,
                                                  ),
                                                  image: DecorationImage(
                                                    image: NetworkImage(
                                                      product.imageUrl,
                                                    ),
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ),
                                              // Plus button (top right corner, you can adjust position)
                                              Positioned(
                                                bottom: 1.26,
                                                right: 0,
                                                left: 0,
                                                child: Material(
                                                  color: Colors.transparent,

                                                  child: InkWell(
                                                    onTap: () {
                                                      // Add to cart logic here
                                                    },
                                                    child: Center(
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                          color:
                                                              AppColors
                                                                  .addbutton,
                                                          // shape: BoxShape.circle,
                                                        ),
                                                        padding:
                                                            const EdgeInsets.all(
                                                              10,
                                                            ),
                                                        child: SvgPicture.asset(
                                                          'assets/icons/add.svg',
                                                          colorFilter:
                                                              ColorFilter.mode(
                                                                AppColors
                                                                    .tertiary,
                                                                BlendMode.srcIn,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 10),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Text(
                                                product.material,
                                                style: AppTextStyles.labelSmall
                                                    .copyWith(
                                                      color: AppColors.tertiary,
                                                      fontSize: 12,
                                                    ),
                                              ),
                                              const SizedBox(width: 5),
                                              Text(
                                                product.category,
                                                style: AppTextStyles.labelSmall
                                                    .copyWith(
                                                      color: AppColors.tertiary,
                                                      fontSize: 12,
                                                    ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 5),
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              SizedBox(
                                                width:
                                                    SizeConfig.screenWidth *
                                                    0.5,
                                                child: Text(
                                                  product.name,
                                                  style:
                                                      AppTextStyles.labelMedium,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  softWrap: true,
                                                ),
                                              ),
                                              SizedBox(
                                                width:
                                                    SizeConfig.screenWidth *
                                                    0.21,
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  SvgPicture.asset(
                                                    'assets/icons/dollar.svg',
                                                    colorFilter:
                                                        ColorFilter.mode(
                                                          AppColors.primary,
                                                          BlendMode.srcIn,
                                                        ),
                                                    height:
                                                        SizeConfig
                                                            .screenHeight *
                                                        0.018,
                                                    width:
                                                        SizeConfig.screenWidth *
                                                        0.018,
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
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),

                        SizedBox(height: SizeConfig.screenHeight * 0.05),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 10,
                          children: [
                            Container(
                              width: SizeConfig.blockWidth * 11,
                              height: SizeConfig.blockHeight * 6,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color:
                                      isAtStart
                                          ? AppColors.borderbutton.withValues(
                                            alpha: 0.7,
                                          )
                                          : AppColors.iconbutton,
                                  width: 1,
                                ),
                              ),
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                alignment: Alignment.center,
                                onPressed: isAtStart ? null : _scrollLeft,
                                icon: Padding(
                                  padding: EdgeInsets.only(
                                    left: SizeConfig.screenWidth * 0.025,
                                  ), // <-- Add left padding
                                  child: Icon(Icons.arrow_back_ios),
                                ),
                                color:
                                    isAtStart
                                        ? AppColors.borderbutton.withValues(
                                          alpha: 0.7,
                                        )
                                        : AppColors.iconbutton,
                                iconSize: 20,
                              ),
                            ),
                            Container(
                              width: SizeConfig.blockWidth * 11,
                              height: SizeConfig.blockHeight * 6,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color:
                                      isAtEnd
                                          ? AppColors.borderbutton.withValues(
                                            alpha: 0.7,
                                          )
                                          : AppColors.iconbutton,
                                  width: 1,
                                ),
                              ),
                              child: IconButton(
                                splashRadius: 1,
                                onPressed: isAtEnd ? null : _scrollRight,
                                icon: Icon(Icons.arrow_forward_ios),
                                color:
                                    isAtEnd
                                        ? AppColors.borderbutton.withValues(
                                          alpha: 0.7,
                                        )
                                        : AppColors.iconbutton,
                                iconSize: 20,
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: SizeConfig.screenHeight * 0.05),
                      ],
                    ),

                    SizedBox(height: SizeConfig.screenHeight * 0.05),

                    // XIV Collections
                    Column(
                      children: [
                        Text(
                          'XIV \nCOLLECTIONS \n24-25',
                          style: AppTextStyles.headlineExtraLarge,
                        ),

                        SizedBox(height: SizeConfig.screenHeight * 0.07),

                        Row(
                          spacing: 45,
                          children: [
                            GestureDetector(
                              onTap: () {
                                Provider.of<GenderCollectionModel>(
                                  context,
                                  listen: false,
                                ).fetchGProducts('all');
                                setState(() => selectedGender = 'all');
                              },
                              child: Text(
                                '(ALL)',
                                style: AppTextStyles.headlineSmall.copyWith(
                                  color:
                                      selectedGender == 'all'
                                          ? null
                                          : AppColors.tertiary,
                                  fontWeight:
                                      selectedGender == 'all'
                                          ? null
                                          : FontWeight.w500,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Provider.of<GenderCollectionModel>(
                                  context,
                                  listen: false,
                                ).fetchGProducts('men');
                                setState(() => selectedGender = 'men');
                              },
                              child: Text(
                                'Men',
                                style: AppTextStyles.headlineSmall.copyWith(
                                  color:
                                      selectedGender == 'men'
                                          ? null
                                          : AppColors.tertiary,
                                  fontWeight:
                                      selectedGender == 'men'
                                          ? null
                                          : FontWeight.w500,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Provider.of<GenderCollectionModel>(
                                  context,
                                  listen: false,
                                ).fetchGProducts('women');
                                setState(() => selectedGender = 'women');
                              },
                              child: Text(
                                'Women',
                                style: AppTextStyles.headlineSmall.copyWith(
                                  color:
                                      selectedGender == 'women'
                                          ? null
                                          : AppColors.tertiary,
                                  fontWeight:
                                      selectedGender == 'women'
                                          ? null
                                          : FontWeight.w500,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Provider.of<GenderCollectionModel>(
                                  context,
                                  listen: false,
                                ).fetchGProducts('kids');
                                setState(() => selectedGender = 'kids');
                              },
                              child: Text(
                                'KID',
                                style: AppTextStyles.headlineSmall.copyWith(
                                  color:
                                      selectedGender == 'kids'
                                          ? null
                                          : AppColors.tertiary,
                                  fontWeight:
                                      selectedGender == 'kids'
                                          ? null
                                          : FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),

                        Divider(
                          color: AppColors.light,
                          thickness: 1.5,
                          indent: 0,
                          endIndent: 0,
                        ),

                        SizedBox(height: SizeConfig.screenHeight * 0.03),

                        // Product Gallery
                        SizedBox(
                          height:
                              count > 1
                                  ? (SizeConfig.screenHeight * 0.66) *
                                      (count / 1)
                                  : SizeConfig.screenHeight * 0.66,
                          child: Consumer<GenderCollectionModel>(
                            builder: (context, viewModel, _) {
                              if (viewModel.isLoading) {
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              }

                              if (viewModel.gproducts.isEmpty) {
                                return const Center(
                                  child: Text('No products available'),
                                );
                              }

                              return ListView.builder(
                                physics: NeverScrollableScrollPhysics(),
                                itemCount:
                                    viewModel.gproducts.length > count
                                        ? count
                                        : viewModel.gproducts.length,
                                itemBuilder: (context, index) {
                                  final product = viewModel.gproducts[index];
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
                                        bottom: SizeConfig.blockWidth * 10,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Stack(
                                            children: [
                                              Container(
                                                height:
                                                    SizeConfig.screenHeight *
                                                    0.55,
                                                width:
                                                    SizeConfig.screenWidth *
                                                    0.90,
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color: AppColors.fillbutton,
                                                  ),
                                                  image: DecorationImage(
                                                    image: NetworkImage(
                                                      product.imageUrl,
                                                    ),
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ),
                                              // Plus button
                                              Positioned(
                                                bottom: 1.26,
                                                right: 0,
                                                left: 0,
                                                child: Material(
                                                  color: Colors.transparent,

                                                  child: InkWell(
                                                    onTap: () {
                                                      // Add to cart logic here
                                                    },
                                                    child: Center(
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                          color:
                                                              AppColors
                                                                  .addbutton,
                                                          // shape: BoxShape.circle,
                                                        ),
                                                        padding:
                                                            const EdgeInsets.all(
                                                              10,
                                                            ),
                                                        child: SvgPicture.asset(
                                                          'assets/icons/add.svg',
                                                          colorFilter:
                                                              ColorFilter.mode(
                                                                AppColors
                                                                    .tertiary,
                                                                BlendMode.srcIn,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 10),

                                          // Product Material and category
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Text(
                                                product.material,
                                                style: AppTextStyles.labelSmall
                                                    .copyWith(
                                                      color: AppColors.tertiary,
                                                      fontSize: 12,
                                                    ),
                                              ),
                                              const SizedBox(width: 5),
                                              Text(
                                                product.category,
                                                style: AppTextStyles.labelSmall
                                                    .copyWith(
                                                      color: AppColors.tertiary,
                                                      fontSize: 12,
                                                    ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 5),

                                          // Product Name and Price
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              SizedBox(
                                                width:
                                                    SizeConfig.screenWidth *
                                                    0.5,
                                                child: Text(
                                                  product.name,
                                                  style:
                                                      AppTextStyles.labelMedium,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  softWrap: true,
                                                ),
                                              ),
                                              SizedBox(
                                                width:
                                                    SizeConfig.screenWidth *
                                                    0.31,
                                              ),

                                              // Price
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  SvgPicture.asset(
                                                    'assets/icons/dollar.svg',
                                                    colorFilter:
                                                        ColorFilter.mode(
                                                          AppColors.primary,
                                                          BlendMode.srcIn,
                                                        ),
                                                    height:
                                                        SizeConfig
                                                            .screenHeight *
                                                        0.018,
                                                    width:
                                                        SizeConfig.screenWidth *
                                                        0.018,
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
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),

                        // More option
                        GestureDetector(
                          onTap: count < 5 ? _count : _less,
                          child:
                              count < 5
                                  ? Column(
                                    children: [
                                      Text(
                                        'More',
                                        style: AppTextStyles.labelMedium
                                            .copyWith(
                                              color: AppColors.tertiary,
                                            ),
                                      ),
                                      Icon(
                                        Icons.keyboard_arrow_down,
                                        color: AppColors.tertiary,
                                      ),
                                    ],
                                  )
                                  : Column(
                                    children: [
                                      Icon(
                                        Icons.keyboard_arrow_up,
                                        color: AppColors.tertiary,
                                      ),
                                      Text(
                                        'Less',
                                        style: AppTextStyles.labelMedium
                                            .copyWith(
                                              color: AppColors.tertiary,
                                            ),
                                      ),
                                    ],
                                  ),
                        ),
                      ],
                    ),

                    SizedBox(height: SizeConfig.screenHeight * 0.05),

                    // Bottom Section
                    Column(
                      children: [
                        Text(
                          'OUR APPROACH TO FASHION DESIGN',
                          style: AppTextStyles.headlineMediumLarge,
                          textAlign: TextAlign.center,
                        ),

                        SizedBox(height: SizeConfig.screenHeight * 0.05),

                        SizedBox(
                          width: SizeConfig.screenWidth * 0.8,
                          child: Text(
                            'At elegant vogue , we blend creativity with craftsmanship to create fashion that transcends trends and stands the test of time each design is meticulously crafted, ensuring the highest quality exqulsite finish',
                            style: AppTextStyles.headlineMedium.copyWith(
                              height: 1.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),

                        SizedBox(height: SizeConfig.screenHeight * 0.05),

                        SizedBox(
                          height: SizeConfig.screenHeight * 0.50,
                          child: Consumer<NewCollectionModel>(
                            builder: (context, viewModel, _) {
                              if (viewModel.isLoading) {
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              }

                              if (viewModel.products.isEmpty) {
                                return const Center(
                                  child: Text('No products available'),
                                );
                              }

                              return ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount:
                                    viewModel.products.length > 10
                                        ? 10
                                        : viewModel.products.length,
                                itemBuilder: (context, index) {
                                  final product = viewModel.products[index];
                                  // For a staggered effect: odd index items have top padding, even index have bottom padding
                                  final bool isOdd = index % 2 == 1;
                                  return Padding(
                                    padding: EdgeInsets.only(
                                      right: SizeConfig.blockWidth * 5,
                                      top: isOdd ? 50 : 0,
                                      bottom: isOdd ? 0 : 50,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          height:
                                              SizeConfig.screenHeight * 0.35,
                                          width: SizeConfig.screenWidth * 0.45,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: AppColors.fillbutton,
                                            ),
                                            image: DecorationImage(
                                              image: NetworkImage(
                                                product.imageUrl,
                                              ),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),

                        // More option
                        GestureDetector(
                          onTap: () {
                            _verticalscrollController.animateTo(
                              0, // top position
                              duration: const Duration(seconds: 2),
                              curve: Curves.easeInOut,
                            );
                          },
                          child: Column(
                            children: [
                              Icon(
                                Icons.keyboard_arrow_up,
                                color: AppColors.tertiary,
                              ),
                              Text(
                                'Return to top',
                                style: AppTextStyles.labelMedium.copyWith(
                                  color: AppColors.tertiary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 20,
              width: double.infinity,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
