import 'dart:io';

import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:a_p_r_c/core/utils/ui_utils.dart';
import 'package:a_p_r_c/feature/add_product/data/cubit/add_product_cubit.dart';
import 'package:a_p_r_c/feature/add_product/data/cubit/add_product_state.dart';
import 'package:a_p_r_c/feature/add_product/data/model/installation_data.dart';
import 'package:a_p_r_c/feature/add_product/data/model/maintance_data.dart';
import 'package:a_p_r_c/feature/add_product/presentation/widgets/core_information_section.dart';
import 'package:a_p_r_c/feature/add_product/presentation/widgets/installation_section.dart';
import 'package:a_p_r_c/feature/add_product/presentation/widgets/maintance_section.dart';
import 'package:a_p_r_c/feature/add_product/presentation/widgets/physical_attributes_section.dart';
import 'package:a_p_r_c/feature/add_product/presentation/widgets/product_images_uploader.dart';
import 'package:a_p_r_c/feature/main_layout/products/data/model/installation_model.dart';
import 'package:a_p_r_c/feature/main_layout/products/data/model/maintance_model.dart';
import 'package:a_p_r_c/feature/main_layout/products/data/model/product_model.dart';
import 'package:a_p_r_c/feature/product_material_list/data/model/product_material_model.dart';
import 'package:a_p_r_c/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';

class AddProduct extends StatefulWidget {
  final ProductModel? product;

  const AddProduct({super.key, this.product});

  bool get isEdit => product != null;

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  final _productNumberController = TextEditingController();
  final _categoryController = TextEditingController();
  final _productNameController = TextEditingController();
  final _descriptionController = TextEditingController();

  final _materialController = TextEditingController();
  final _primaryColorController = TextEditingController();

  final _sizeController = TextEditingController();
  final _quantityController = TextEditingController(text: "1");
  final _productDateController = TextEditingController();
  DateTime? _productDate;
  List<ProductMaterialModel> _materialList = [];
  List<String> _materialColumns = [];
  String _materialTableName = '';
  final List<InstallationData> _installations = [];

  final List<MaintenanceData> _maintenances = [];
  final ImagePicker _picker = ImagePicker();
  String? _mainImagePath;
  bool _removeMainImage = false;
  final List<String> _additionalImages = [];

  //final List<String> selectedColors = [];
  Color? _selectedColor;

  final Map<String, Color> _colorNamesMap = {
    "red": Colors.red,
    "pink": Colors.pink,
    "purple": Colors.purple,
    "deep purple": Colors.deepPurple,
    "indigo": Colors.indigo,
    "blue": Colors.blue,
    "light blue": Colors.lightBlue,
    "cyan": Colors.cyan,
    "teal": Colors.teal,
    "green": Colors.green,
    "light green": Colors.lightGreen,
    "lime": Colors.lime,
    "yellow": Colors.yellow,
    "amber": Colors.amber,
    "orange": Colors.orange,
    "deep orange": Colors.deepOrange,
    "brown": Colors.brown,
    "grey": Colors.grey,
    "blue grey": Colors.blueGrey,
    "black": Colors.black,
    "white": Colors.white,
  };

  String _getColorName(Color color) {
    for (var entry in _colorNamesMap.entries) {
      if (entry.value.value == color.value) {
        final name = entry.key
            .split(' ')
            .map(
              (word) => word.substring(0, 1).toUpperCase() + word.substring(1),
            )
            .join(' ');
        final hex =
            '#${color.value.toRadixString(16).substring(2, 8).toUpperCase()}';
        return "$name | $hex";
      }
    }
    final hex =
        '#${color.value.toRadixString(16).substring(2, 8).toUpperCase()}';
    return hex;
  }

  void _openColorPickerDialog() {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            appLocalizations.selectPrimaryColor,
            style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: MaterialPicker(
              pickerColor: _selectedColor ?? Colors.blue,
              onColorChanged: (Color color) {
                setState(() {
                  _selectedColor = color;
                  _primaryColorController.text = _getColorName(color);
                });
                Navigator.of(context).pop();
              },
            ),
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();

    if (widget.isEdit) {
      final product = widget.product!;

      _productNumberController.text = product.productNumber;
      _categoryController.text = product.category;
      _productNameController.text = product.productName;
      _descriptionController.text = product.description;

      _materialController.text = product.material;
      _primaryColorController.text = product.color;
      _materialList = product.materialList
          .map((e) => ProductMaterialModel.fromJson(e.toJson()))
          .toList();
      _materialColumns = List<String>.from(
        product.materialColumns ?? [],
      );
      _materialTableName = product.materialTableName ?? '';
      if (product.color.isNotEmpty) {
        _onColorTextChanged(product.color);
      }
      _sizeController.text = product.dimensions;
      _quantityController.text = product.quantity.toString();

      _productDate = product.productDate;

      if (product.productDate != null) {
        _productDateController.text = DateFormat(
          "MM/dd/yyyy",
        ).format(product.productDate!);
      }
      _mainImagePath = product.mainImage;

      _additionalImages.addAll(product.images);

      if (product.installations.isNotEmpty) {
        for (final installation in product.installations) {
          _installations.add(
            InstallationData(
              id: installation.id,
              installationDate: installation.installationDate,
              supervisorController: TextEditingController(
                text: installation.supervisor,
              ),
              locationController: TextEditingController(
                text: installation.location,
              ),
              quantityController: TextEditingController(
                text: installation.quantity.toString(),
              ),
              dateController: TextEditingController(
                text: installation.installationDate != null
                    ? DateFormat(
                        "MM/dd/yyyy",
                      ).format(installation.installationDate!)
                    : "",
              ),
            ),
          );
        }
      }

      if (product.maintenances.isNotEmpty) {
        for (final maintenance in product.maintenances) {
          _maintenances.add(
            MaintenanceData(
              id: maintenance.id,
              maintenanceDate: maintenance.maintenanceDate,
              supervisorController: TextEditingController(
                text: maintenance.supervisor,
              ),
              locationController: TextEditingController(
                text: maintenance.location,
              ),
              quantityController: TextEditingController(
                text: maintenance.quantity.toString(),
              ),
              dateController: TextEditingController(
                text: maintenance.maintenanceDate != null
                    ? DateFormat(
                        "MM/dd/yyyy",
                      ).format(maintenance.maintenanceDate!)
                    : "",
              ),
              notesController: TextEditingController(text: maintenance.notes),
            ),
          );
        }
      }
    }
  }

  Future<void> selectDate({
    required BuildContext context,
    required TextEditingController controller,
    DateTime? initialDate,
    ValueChanged<DateTime>? onSelected,
  }) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: ColorManager.primaryColor,
              onPrimary: Colors.white,
              onSurface: ColorManager.blackText,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      controller.text = DateFormat("MM/dd/yyyy").format(pickedDate);
      onSelected?.call(pickedDate);

      if (mounted) {
        setState(() {});
      }
    }
  }

  void _addInstallation() {
    final item = InstallationData(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
    );

    item.quantityController.addListener(() {
      setState(() {});
    });

    setState(() {
      _installations.add(item);
    });
  }

  void _removeInstallation(int index) {
    setState(() {
      _installations[index].dispose();
      _installations.removeAt(index);
    });
  }

  Future<String> _saveImagePermanently(XFile image) async {
    final directory = await getApplicationDocumentsDirectory();
    final fileName = '${DateTime.now().microsecondsSinceEpoch}_${image.name}';
    final savedFile = File('${directory.path}/$fileName');
    await File(image.path).copy(savedFile.path);
    return savedFile.path;
  }

  Future<void> _pickMainImage() async {
    final images = await _picker.pickMultiImage();

    if (images.isEmpty) return;

    final savedPaths = <String>[];

    for (final image in images.take(4)) {
      final path = await _saveImagePermanently(image);
      savedPaths.add(path);
    }

    if (!mounted) return;

    setState(() {
      _removeMainImage = false;
      _mainImagePath = savedPaths.first;

      for (int i = 1; i < savedPaths.length; i++) {
        if (i - 1 < _additionalImages.length) {
          _additionalImages[i - 1] = savedPaths[i];
        } else {
          _additionalImages.add(savedPaths[i]);
        }
      }
    });
  }

  Future<void> _pickAdditionalImage(int index) async {
    final image = await _picker.pickImage(source: ImageSource.gallery);
    if (image == null) return;
    final savedPath = await _saveImagePermanently(image);
    if (!mounted) return;
    setState(() {
      if (index < _additionalImages.length) {
        _additionalImages[index] = savedPath;
      } else {
        _additionalImages.add(savedPath);
      }
    });
  }

  void _addMaintenance() {
    setState(() {
      _maintenances.add(
        MaintenanceData(id: DateTime.now().millisecondsSinceEpoch.toString()),
      );
    });
  }

  void _removeMaintenance(int index) {
    setState(() {
      _maintenances[index].dispose();
      _maintenances.removeAt(index);
    });
  }

  void _onColorTextChanged(String value) {
    final cleanValue = value.trim().toLowerCase();

    if (cleanValue.isEmpty) {
      setState(() {
        _selectedColor = null;
      });
      return;
    }

    if (_colorNamesMap.containsKey(cleanValue)) {
      setState(() {
        _selectedColor = _colorNamesMap[cleanValue]!;
      });
    } else if (cleanValue.startsWith('#') &&
        (cleanValue.length == 7 || cleanValue.length == 9)) {
      final hexColor = cleanValue.replaceFirst('#', '');
      final parsedColor = int.tryParse(hexColor, radix: 16);
      if (parsedColor != null) {
        setState(() {
          _selectedColor = Color(
            hexColor.length == 6 ? (0xFF000000 + parsedColor) : parsedColor,
          );
        });
      }
    }
  }

  Future<void> _saveProduct() async {
    final appLocalizations = AppLocalizations.of(context)!;

    FocusScope.of(context).unfocus();
    final oldImages = _additionalImages
        .where((e) => e.startsWith('http'))
        .toList();

    final newImages = _additionalImages
        .where((e) => !e.startsWith('http') && e.isNotEmpty)
        .map((e) => File(e))
        .toList();

    final quantity = int.tryParse(_quantityController.text.trim()) ?? 1;
    final installations = _installations
        .where((e) => e.supervisorController.text.trim().isNotEmpty)
        .map(
          (e) => InstallationModel(
            id: e.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
            supervisor: e.supervisorController.text.trim(),
            location: e.locationController.text.trim(),
            quantity: int.tryParse(e.quantityController.text) ?? 1,
            installationDate: e.installationDate,
          ),
        )
        .toList();

    final maintenances = _maintenances
        .where((e) => e.supervisorController.text.trim().isNotEmpty)
        .map(
          (e) => MaintenanceModel(
            id: e.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
            supervisor: e.supervisorController.text.trim(),
            location: e.locationController.text.trim(),
            quantity: int.tryParse(e.quantityController.text) ?? 1,
            notes: e.notesController.text.trim(),
            maintenanceDate: e.maintenanceDate,
          ),
        )
        .toList();

    final installedQuantity = installations.fold<int>(
      0,
      (sum, item) => sum + item.quantity,
    );

    final maintenanceQuantity = maintenances.fold<int>(
      0,
      (sum, item) => sum + item.quantity,
    );
    final usedQuantity = installedQuantity + maintenanceQuantity;

    if (usedQuantity > quantity) {
      UiUtils.showError(
        context,
        appLocalizations
            .installation_and_maintenance_quantities_cannot_exceed_the_total_quantity,
      );
      return;
    }

    final product = ProductModel(
      id: widget.product?.id ?? '',
      productNumber: _productNumberController.text.trim(),
      productName: _productNameController.text.trim(),
      description: _descriptionController.text.trim(),
      category: _categoryController.text.trim(),
      material: _materialController.text.trim(),
      color: _primaryColorController.text.trim(),
      dimensions: _sizeController.text.trim(),
      productDate: _productDate,
      quantity: quantity,
      installations: installations,
      maintenances: maintenances,
      mainImage: _mainImagePath ?? '',
      images: _additionalImages,
      createdAt: widget.product?.createdAt ?? DateTime.now(),
      updatedAt: widget.isEdit ? DateTime.now() : null,
      // materialList: widget.product?.materialList ?? [],
      // materialColumns: widget.product?.materialColumns,
      // materialTableName: widget.product?.materialTableName,
      materialList: _materialList,
      materialColumns: _materialColumns,
      materialTableName: _materialTableName,
    );
    File? mainImageFile;
    if (_mainImagePath != null &&
        !_mainImagePath!.startsWith('http') &&
        _mainImagePath!.isNotEmpty) {
      mainImageFile = File(_mainImagePath!);
    }

    if (widget.isEdit) {
      await AddProductCubit.get(context).updateProduct(
        product: product,
        mainImage: mainImageFile,
        images: newImages,
        oldImages: oldImages,
        removeMainImage: _removeMainImage,
      );
    } else {
      await AddProductCubit.get(context).addProduct(
        product: product,
        mainImage: mainImageFile,
        images: newImages,
      );
    }
  }

  @override
  void dispose() {
    _productNumberController.dispose();
    _categoryController.dispose();
    _productNameController.dispose();
    _descriptionController.dispose();

    _materialController.dispose();
    _primaryColorController.dispose();
    _sizeController.dispose();
    _quantityController.dispose();
    _productDateController.dispose();

    for (final item in _installations) {
      item.dispose();
    }

    for (final item in _maintenances) {
      item.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return BlocConsumer<AddProductCubit, AddProductState>(
      listener: (context, state) {
        if (state is AddProductLoadingState) {
          UiUtils.showLoading(context, isDismissible: false);
        }
        if (state is AddProductSuccessState) {
          UiUtils.hideLoading(context);
          UiUtils.showToast(
            widget.isEdit
                ? appLocalizations.spare_part_updated_successfully
                : appLocalizations.spare_part_added_successfully,
          );
          Navigator.pop(context);
        }
        if (state is AddProductErrorState) {
          UiUtils.hideLoading(context);
          UiUtils.showError(context, state.message);
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back_ios_new_rounded),
            ),
            title: Text(
              widget.isEdit
                  ? appLocalizations.editSpareParts
                  : appLocalizations.addSparePart,
            ),
          ),
          body: SingleChildScrollView(
            padding: REdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProductImagesUploader(
                  mainImagePath: _mainImagePath,
                  additionalImages: _additionalImages,
                  onPickMainImage: _pickMainImage,
                  onPickAdditionalImage: _pickAdditionalImage,
                  onRemoveMainImage: () {
                    setState(() {
                      _removeMainImage = true;
                      _mainImagePath = null;
                    });
                  },
                  onRemoveAdditionalImage: (index) {
                    setState(() {
                      _additionalImages.removeAt(index);
                    });
                  },
                ),
                SizedBox(height: 24.h),
                CoreInformationSection(
                  productNumberController: _productNumberController,
                  categoryController: _categoryController,
                  productNameController: _productNameController,
                  descriptionController: _descriptionController,
                ),
                SizedBox(height: 24.h),
                PhysicalAttributesSection(
                  materialController: _materialController,
                  primaryColorController: _primaryColorController,
                  sizeController: _sizeController,
                  quantityController: _quantityController,
                  //purchasePriceController: _purchasePriceController,
                  onDateTap: () {
                    selectDate(
                      context: context,
                      controller: _productDateController,
                      initialDate: _productDate,
                      onSelected: (date) {
                        _productDate = date;
                      },
                    );
                  },
                  onRemoveColor: () {
                    setState(() {
                      _selectedColor = null;
                      _primaryColorController.clear();
                    });
                  },
                  colorSuffixIcon: Padding(
                    padding: REdgeInsets.only(right: 16),
                    child: UnconstrainedBox(
                      child: GestureDetector(
                        onTap: _openColorPickerDialog,
                        child: Container(
                          width: 24.w,
                          height: 24.w,
                          decoration: BoxDecoration(
                            color: _selectedColor ?? Colors.transparent,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: ColorManager.grey,
                              width: 1.5,
                            ),
                          ),
                          child: _selectedColor == null
                              ? Icon(
                                  Icons.color_lens_outlined,
                                  size: 14.sp,
                                  color: ColorManager.greyDark,
                                )
                              : null,
                        ),
                      ),
                    ),
                  ),
                  onClearDate: () {
                    setState(() {
                      _productDate = null;
                      _productDateController.clear();
                    });
                  },
                  onChangedColor: _onColorTextChanged,
                  onColorTap: _openColorPickerDialog,
                  dateController: _productDateController,
                ),
                SizedBox(height: 24.h),
                InstallationSection(
                  installations: _installations,
                  onAddInstallation: _addInstallation,
                  onRemoveInstallation: _removeInstallation,
                  onSelectDate: (index) {
                    selectDate(
                      context: context,
                      controller: _installations[index].dateController,
                      initialDate: _installations[index].installationDate,
                      onSelected: (date) {
                        setState(() {
                          _installations[index].installationDate = date;
                        });
                      },
                    );
                  },
                  onClearDate: (index) {
                    setState(() {
                      _installations[index].installationDate = null;
                      _installations[index].dateController.clear();
                    });
                  },
                ),
                SizedBox(height: 20.h),
                MaintenanceSection(
                  maintenanceList: _maintenances,
                  onAddMaintenance: _addMaintenance,
                  onRemoveMaintenance: _removeMaintenance,
                  onSelectDate: (index) {
                    selectDate(
                      context: context,
                      controller: _maintenances[index].dateController,
                      initialDate: _maintenances[index].maintenanceDate,
                      onSelected: (date) {
                        setState(() {
                          _maintenances[index].maintenanceDate = date;
                        });
                      },
                    );
                  },
                  onClearDate: (index) {
                    setState(() {
                      _maintenances[index].maintenanceDate = null;
                      _maintenances[index].dateController.clear();
                    });
                  },
                ),
                SizedBox(height: 20.h),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _saveProduct,
                    child: Text(
                      widget.isEdit
                          ? appLocalizations.updateSpareParts
                          : appLocalizations.save,
                    ),
                  ),
                ),
                SizedBox(height: 50.h),
              ],
            ),
          ),
        );
      },
    );
  }
}
