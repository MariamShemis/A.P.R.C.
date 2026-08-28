import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:a_p_r_c/core/routes/app_routes.dart';
import 'package:a_p_r_c/core/services/firebase_auth_services.dart';
import 'package:a_p_r_c/core/services/products_firebase_service.dart';
import 'package:a_p_r_c/core/widgets/app_search_field.dart';
import 'package:a_p_r_c/feature/main_layout/products/data/model/product_model.dart';
import 'package:a_p_r_c/feature/main_layout/products/presentation/widgets/empty_products_card.dart';
import 'package:a_p_r_c/feature/main_layout/products/presentation/widgets/fixed_right_scroll_bar.dart';
import 'package:a_p_r_c/feature/main_layout/products/presentation/widgets/product_card.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductsTab extends StatefulWidget {
  const ProductsTab({super.key});

  @override
  State<ProductsTab> createState() => _ProductsTabState();
}

class _ProductsTabState extends State<ProductsTab> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _productsScrollController = ScrollController();
  String _search = "";

  ProductFilter _filter = ProductFilter.all;

  @override
  void dispose() {
    _searchController.dispose();
    _productsScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.addProduct);
        },
        child: Icon(Icons.add),
      ),
      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    appLocalizations.sparePartsInventory,
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 26.sp,
                      color: ColorManager.blackText,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Expanded(
                child: StreamBuilder(
                  stream: ProductsFirebaseServices.productsStream(
                    FirebaseAuthServices.currentUserId()!,
                  ),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    final products = snapshot.data!.docs.toList();

                    products.sort((a, b) {
                      final first = int.tryParse(a.data().productNumber) ?? 0;
                      final second = int.tryParse(b.data().productNumber) ?? 0;

                      return first.compareTo(second);
                    });
                    final filteredProducts = products.where((doc) {
                      final product = doc.data();

                      // final matchesSearch = product.searchableText.contains(
                      //   _search,
                      // );
                      final matchesSearch = product.matchesProductQuery(_search);

                      final matchesFilter = switch (_filter) {
                        ProductFilter.all => true,
                        ProductFilter.available => !product.isInstalled,
                        ProductFilter.installed => product.isInstalled,
                        ProductFilter.maintenance => product.hasMaintenance,
                        ProductFilter.newProduct => product.isNew,
                      };

                      return matchesSearch && matchesFilter;
                    }).toList();
                    if (products.isEmpty) {
                      return Column(
                        children: [
                          SizedBox(height: 40.h),
                          const EmptyProductsCard(),
                        ],
                      );
                    }
                    return Column(
                      children: [
                        SizedBox(height: 10.h),
                        AppSearchField(
                          controller: _searchController,
                          hintText: "${appLocalizations.search_by_ID_Name_or_Category}...",
                          onChanged: (value) {
                            setState(() {
                              _search = value.trim().toLowerCase();
                            });
                          },
                        ),
                        SizedBox(height: 10.h),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _filterChip(
                                title: appLocalizations.all,
                                selected: _filter == ProductFilter.all,
                                onTap: () {
                                  setState(() {
                                    _filter = ProductFilter.all;
                                  });
                                },
                              ),
                              SizedBox(width: 5.w),
                              _filterChip(
                                title: appLocalizations.available,
                                selected: _filter == ProductFilter.available,
                                onTap: () {
                                  setState(() {
                                    _filter = ProductFilter.available;
                                  });
                                },
                              ),
                              SizedBox(width: 5.w),
                              _filterChip(
                                title: appLocalizations.installed,
                                selected: _filter == ProductFilter.installed,
                                onTap: () {
                                  setState(() {
                                    _filter = ProductFilter.installed;
                                  });
                                },
                              ),
                              SizedBox(width: 5.w),
                              _filterChip(
                                title: appLocalizations.maintenance,
                                selected: _filter == ProductFilter.maintenance,
                                onTap: () {
                                  setState(() {
                                    _filter = ProductFilter.maintenance;
                                  });
                                },
                              ),
                              SizedBox(width: 5.w),
                              _filterChip(
                                title: appLocalizations.newProduct,
                                selected: _filter == ProductFilter.newProduct,
                                onTap: () {
                                  setState(() {
                                    _filter = ProductFilter.newProduct;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 5.h),
                        Expanded(
                          child: filteredProducts.isEmpty
                              ? Center(
                                  child: Text(
                                    appLocalizations.no_spare_parts_found,
                                    style: GoogleFonts.manrope(
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w600,
                                      color: ColorManager.greyDark,
                                    ),
                                  ),
                                )
                              : FixedRightScrollbar(
                                  controller: _productsScrollController,
                                  child: ListView.builder(
                                    controller: _productsScrollController,
                                    physics:
                                        const AlwaysScrollableScrollPhysics(
                                          parent: BouncingScrollPhysics(),
                                        ),
                                    padding: REdgeInsets.only(
                                      right: 12,
                                      top: 10,
                                      bottom: 20,
                                    ),
                                    itemCount: filteredProducts.length,
                                    itemBuilder: (context, index) {
                                      final currentProduct =
                                          filteredProducts[index].data();

                                      return ProductCard(
                                        product: currentProduct,
                                        onTap: () {
                                          Navigator.pushNamed(
                                            context,
                                            AppRoutes.productDetails,
                                            arguments: currentProduct,
                                          );
                                        },
                                      );
                                    },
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
        ),
      ),
    );
  }

  Widget _filterChip({
    required String title,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: REdgeInsets.symmetric(horizontal: 22, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? ColorManager.secondary : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          title,
          style: GoogleFonts.manrope(
            fontSize: 13.sp,
            color: selected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
