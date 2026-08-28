import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:a_p_r_c/core/services/firebase_auth_services.dart';
import 'package:a_p_r_c/core/services/products_firebase_service.dart';
import 'package:a_p_r_c/core/utils/ui_utils.dart';
import 'package:a_p_r_c/feature/add_product/data/cubit/add_product_cubit.dart';
import 'package:a_p_r_c/feature/add_product/presentation/view/add_product.dart';
import 'package:a_p_r_c/feature/main_layout/products/data/model/product_model.dart';
import 'package:a_p_r_c/feature/product_details/data/cubit/product_details_cubit.dart';
import 'package:a_p_r_c/feature/product_details/data/cubit/product_details_state.dart';
import 'package:a_p_r_c/feature/product_details/presentation/widgets/installation_info_card.dart';
import 'package:a_p_r_c/feature/product_details/presentation/widgets/maintenance_info_card.dart';
import 'package:a_p_r_c/feature/product_details/presentation/widgets/product_action_buttons.dart';
import 'package:a_p_r_c/feature/product_details/presentation/widgets/product_header_section.dart';
import 'package:a_p_r_c/feature/product_details/presentation/widgets/product_images_preview.dart';
import 'package:a_p_r_c/feature/product_details/presentation/widgets/product_info_card.dart';
import 'package:a_p_r_c/feature/product_details/presentation/widgets/product_material_list_preview.dart';
import 'package:a_p_r_c/feature/product_material_list/presentation/view/product_material_list_screen.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductDetails extends StatefulWidget {
  final ProductModel product;

  const ProductDetails({super.key, required this.product});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      precacheImage(
        CachedNetworkImageProvider(widget.product.mainImage),
        context,
      );

      for (final image in widget.product.images) {
        precacheImage(CachedNetworkImageProvider(image), context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    return BlocConsumer<ProductDetailsCubit, ProductDetailsState>(
      listener: (context, state) {
        if (state is ProductDetailsLoading) {
          UiUtils.showLoading(context, isDismissible: false);
        }
        if (state is ProductDetailsDeleted) {
          UiUtils.hideLoading(context);
          UiUtils.showToast(
            "${appLocalizations.sparePartDeletedSuccessfully}.",
          );
          Navigator.pop(context);
        }
        if (state is ProductDetailsError) {
          UiUtils.hideLoading(context);
          UiUtils.showError(context, state.message);
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Text(appLocalizations.sparePartsDetails),
            leading: IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back_ios_new_rounded),
            ),
          ),
          body: StreamBuilder<ProductModel>(
            stream: ProductsFirebaseServices.productStream(
              FirebaseAuthServices.currentUserId()!,
              widget.product.id,
            ),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }
              final currentProduct = snapshot.data!;

              return SingleChildScrollView(
                padding: REdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ProductImagesPreview(product: currentProduct),
                    SizedBox(height: 24.h),
                    ProductHeaderSection(product: currentProduct),
                    SizedBox(height: 24.h),
                    ProductInfoCard(product: currentProduct),
                    if (currentProduct.materialList.isNotEmpty) ...[
                      SizedBox(height: 20.h),
                      ProductMaterialListPreview(
                        product: currentProduct,
                      ),
                    ],
                    SizedBox(height: 20.h),
                    if (currentProduct.installations.isNotEmpty) ...[
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: currentProduct.installations.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(bottom: 16.h),
                            child: InstallationInfoCard(
                              installation: currentProduct.installations[index],
                              installationNumber: index + 1,
                            ),
                          );
                        },
                      ),
                      //SizedBox(height: 8.h),
                    ],
                    if (currentProduct.maintenances.isNotEmpty) ...[
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: currentProduct.maintenances.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(bottom: 16.h),
                            child: MaintenanceInfoCard(
                              maintenance: currentProduct.maintenances[index],
                              maintenanceNumber: index + 1,
                            ),
                          );
                        },
                      ),
                      //SizedBox(height: 8.h),
                    ],
                    ProductActionButtons(
                      onEdit: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BlocProvider.value(
                              value: AddProductCubit.get(context),
                              child: AddProduct(product: currentProduct),
                            ),
                          ),
                        );
                      },
                      onDelete: () {
                        showDialog(
                          context: context,
                          builder: (_) {
                            return AlertDialog(
                              title: Text(appLocalizations.deleteSparePart),
                              content: Text(
                                appLocalizations
                                    .are_you_sure_you_want_to_delete_this_spare_part_,
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  child: Text(appLocalizations.cancel),
                                ),
                                state is ProductDetailsLoading
                                    ? CircularProgressIndicator(
                                        color: ColorManager.primaryColor,
                                      )
                                    : TextButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                          ProductDetailsCubit.get(
                                            context,
                                          ).deleteProduct(currentProduct.id);
                                        },
                                        child: Text(
                                          appLocalizations.delete,
                                          style: TextStyle(
                                            color: ColorManager.red,
                                          ),
                                        ),
                                      ),
                              ],
                            );
                          },
                        );
                      },
                      onMaterialList: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProductMaterialListScreen(
                              product: currentProduct,
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 40.h),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
