import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:new_store_app/data/logic/cubit/product_cubit.dart';
import 'package:new_store_app/data/model/product_model.dart';
import 'package:new_store_app/service/api_service.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../widgets/product_card.dart';
import '../widgets/category_chip.dart';
import 'details_screen.dart';
import '../widgets/promo_banner.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedCategory = 0;

  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductCubit>().getProducts();
    });
  }

  final List<String> _categories = [
    'All',
    'Jackets',
    'Jeans',
    'Shoes',
    'Shirts',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCFCFC),
      body: RefreshIndicator(
        displacement: 20,
        backgroundColor: Color(0xff061023),
        color: Color(0xff061023),
        onRefresh: () => context.read<ProductCubit>().getProducts(),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                // App Bar
                SliverToBoxAdapter(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Welcome Back!',
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: Color(0xff4F5663),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Falcon Thought',
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff061023),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        width: 40.w,
                        height: 40.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,

                          //borderRadius: BorderRadius.circular(25.r),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            'assets/bag.svg',
                            width: 24,
                            height: 24,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 16.h)),
                // Search Bar
                SliverToBoxAdapter(
                  child: SearchBar(
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(60.r),
                      ),
                    ),
                    padding: WidgetStatePropertyAll(EdgeInsets.all(8)),
                    hintStyle: WidgetStatePropertyAll(
                      TextStyle(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff4F5663),
                      ),
                    ),
                    backgroundColor: WidgetStatePropertyAll(Color(0xffF6F6F6)),
                    elevation: WidgetStatePropertyAll(0),
                    leading: Icon(Icons.search, color: Color(0xff4F5663)),
                    hintText: 'What are you looking for ...',
                    onChanged: (value) {},
                  ),
                ),

                SliverToBoxAdapter(child: SizedBox(height: 32.h)),

                // Promo Banner
                SliverToBoxAdapter(
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return Text('Promo Banner Tapped');
                          },
                        ),
                      );
                    },
                    child: PromoBanner(),
                  ),
                ),

                SliverToBoxAdapter(child: SizedBox(height: 16.h)),

                // Categories
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 32.h,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _categories.length,
                      separatorBuilder: (context, index) =>
                          SizedBox(width: 8.w),
                      itemBuilder: (context, index) {
                        return CategoryChip(
                          label: _categories[index],
                          isSelected: _selectedCategory == index,
                          onTap: () {
                            setState(() {
                              _selectedCategory = index;
                            });
                          },
                        );
                      },
                    ),
                  ),
                ),

                SliverToBoxAdapter(child: SizedBox(height: 16.h)),

                // Products Grid
                BlocBuilder<ProductCubit, ProductState>(
                  builder: (context, state) {
                    return SliverGrid(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 15.w,
                        mainAxisSpacing: 16.h,
                        childAspectRatio: 160 / 260,
                      ),

                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          if (state is ProductLoading) {
                            return Skeletonizer(
                              containersColor: Colors.grey,
                              enabled: true,
                              child: ProductCard(
                                product: Product(
                                  id: 0,
                                  title: '',
                                  price: 0,
                                  image: 'https://via.placeholder.com/150',
                                  description: '',
                                ),
                                isFavorite: false,
                                onFavoriteTap: () {},
                              ),
                            );
                          }
                          if (state is ProductSuccess) {
                            final product = state.products[index];
                            return ProductCard(
                              product: product,
                              isFavorite: false,
                              onFavoriteTap: () {},
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        DetailsScreen(product: product),
                                  ),
                                );
                              },
                            );
                          }
                          return const SizedBox.shrink();
                        },
                        childCount: state is ProductSuccess
                            ? state.products.length
                            : state is ProductLoading
                            ? 6
                            : 0,
                      ),
                    );
                  },
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 24)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
