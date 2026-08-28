import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @m_Store.
  ///
  /// In en, this message translates to:
  /// **'M Store'**
  String get m_Store;

  /// No description provided for @iNITIALIZING.
  ///
  /// In en, this message translates to:
  /// **'INITIALIZING'**
  String get iNITIALIZING;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @enterYourPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter Your Phone Number'**
  String get enterYourPhoneNumber;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @enterYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get enterYourEmail;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @enterYourName.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get enterYourName;

  /// No description provided for @rememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get rememberMe;

  /// No description provided for @forgetPassword.
  ///
  /// In en, this message translates to:
  /// **'Forget Password'**
  String get forgetPassword;

  /// No description provided for @forget_password_.
  ///
  /// In en, this message translates to:
  /// **'Forget Password ?'**
  String get forget_password_;

  /// No description provided for @pleaseEnterYourEmailToReceiveAConfirmationCodeToSetANewPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email to receive a confirmation code to set a new password'**
  String get pleaseEnterYourEmailToReceiveAConfirmationCodeToSetANewPassword;

  /// No description provided for @orContinueWith.
  ///
  /// In en, this message translates to:
  /// **'Or continue with'**
  String get orContinueWith;

  /// No description provided for @dontHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAnAccount;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @sign_up.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get sign_up;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @welcome_back_Please_sign_in_to_access_your_collection.
  ///
  /// In en, this message translates to:
  /// **'Welcome back. Please sign in to access your collection.'**
  String get welcome_back_Please_sign_in_to_access_your_collection;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @welcome_.
  ///
  /// In en, this message translates to:
  /// **'Welcome!'**
  String get welcome_;

  /// No description provided for @welcome_back.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcome_back;

  /// No description provided for @login_with_Google.
  ///
  /// In en, this message translates to:
  /// **'Login with Google'**
  String get login_with_Google;

  /// No description provided for @please_enter_your_email_to_receive_a_confirmation_code_to_set_a_new_password.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email to receive a confirmation code to set a new password'**
  String get please_enter_your_email_to_receive_a_confirmation_code_to_set_a_new_password;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @lE.
  ///
  /// In en, this message translates to:
  /// **'LE'**
  String get lE;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saved_Successfully.
  ///
  /// In en, this message translates to:
  /// **'Saved Successfully'**
  String get saved_Successfully;

  /// No description provided for @general_settings.
  ///
  /// In en, this message translates to:
  /// **'General Settings'**
  String get general_settings;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @account_Security.
  ///
  /// In en, this message translates to:
  /// **'Account & Security'**
  String get account_Security;

  /// No description provided for @log_out.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get log_out;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @are_you_sure_you_want_to_log_out.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out'**
  String get are_you_sure_you_want_to_log_out;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @this_field_is_required.
  ///
  /// In en, this message translates to:
  /// **'this field is required'**
  String get this_field_is_required;

  /// No description provided for @name_must_be_at_least_characters.
  ///
  /// In en, this message translates to:
  /// **'Name must be at least 3 characters'**
  String get name_must_be_at_least_characters;

  /// No description provided for @enter_a_valid_email.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get enter_a_valid_email;

  /// No description provided for @enter_a_valid_phone_number.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number'**
  String get enter_a_valid_phone_number;

  /// No description provided for @password_must_contain_at_least_characters.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least 8 characters'**
  String get password_must_contain_at_least_characters;

  /// No description provided for @passwords_do_not_match.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwords_do_not_match;

  /// No description provided for @join_MSTORE_and_simplify_the_way_you_organize_your_products_and_manage_your_inventory.
  ///
  /// In en, this message translates to:
  /// **'Join M STORE and simplify the way you organize your products and manage your inventory.'**
  String get join_MSTORE_and_simplify_the_way_you_organize_your_products_and_manage_your_inventory;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @spareParts.
  ///
  /// In en, this message translates to:
  /// **'Spare Parts'**
  String get spareParts;

  /// No description provided for @sales.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get sales;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available;

  /// No description provided for @sold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get sold;

  /// No description provided for @capital.
  ///
  /// In en, this message translates to:
  /// **'Capital'**
  String get capital;

  /// No description provided for @profit.
  ///
  /// In en, this message translates to:
  /// **'Profit'**
  String get profit;

  /// No description provided for @revenue.
  ///
  /// In en, this message translates to:
  /// **'Revenue'**
  String get revenue;

  /// No description provided for @last.
  ///
  /// In en, this message translates to:
  /// **'Last'**
  String get last;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get days;

  /// No description provided for @topCategories.
  ///
  /// In en, this message translates to:
  /// **'Top Categories'**
  String get topCategories;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get seeAll;

  /// No description provided for @buy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get buy;

  /// No description provided for @sell.
  ///
  /// In en, this message translates to:
  /// **'Sell'**
  String get sell;

  /// No description provided for @productInventory.
  ///
  /// In en, this message translates to:
  /// **'Product Inventory'**
  String get productInventory;

  /// No description provided for @manage_and_organize_your_store_spare_parts.
  ///
  /// In en, this message translates to:
  /// **'Manage and organize your store spare parts.'**
  String get manage_and_organize_your_store_spare_parts;

  /// No description provided for @your_Inventory_is_Empty.
  ///
  /// In en, this message translates to:
  /// **'Your Inventory is Empty'**
  String get your_Inventory_is_Empty;

  /// No description provided for @start_building_your_inventory_by_adding_your_first_spare_part.
  ///
  /// In en, this message translates to:
  /// **'Start building your inventory by adding your first spare part.'**
  String get start_building_your_inventory_by_adding_your_first_spare_part;

  /// No description provided for @inStock.
  ///
  /// In en, this message translates to:
  /// **'In Stock'**
  String get inStock;

  /// No description provided for @buyerInformation.
  ///
  /// In en, this message translates to:
  /// **'Buyer Information'**
  String get buyerInformation;

  /// No description provided for @buyer.
  ///
  /// In en, this message translates to:
  /// **'Buyer'**
  String get buyer;

  /// No description provided for @buyerName.
  ///
  /// In en, this message translates to:
  /// **'Buyer Name'**
  String get buyerName;

  /// No description provided for @enter_buyer_name.
  ///
  /// In en, this message translates to:
  /// **'Enter buyer name'**
  String get enter_buyer_name;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @enter_buyer_address.
  ///
  /// In en, this message translates to:
  /// **'Enter buyer address'**
  String get enter_buyer_address;

  /// No description provided for @enter_buyer_phone_number.
  ///
  /// In en, this message translates to:
  /// **'Enter buyer phone number'**
  String get enter_buyer_phone_number;

  /// No description provided for @coreIdentity.
  ///
  /// In en, this message translates to:
  /// **'Core Identity'**
  String get coreIdentity;

  /// No description provided for @sparePartNumber.
  ///
  /// In en, this message translates to:
  /// **'Spare Part Number'**
  String get sparePartNumber;

  /// No description provided for @enter_spare_part_number.
  ///
  /// In en, this message translates to:
  /// **'Enter spare part number'**
  String get enter_spare_part_number;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @enter_category.
  ///
  /// In en, this message translates to:
  /// **'Enter category'**
  String get enter_category;

  /// No description provided for @sparePartName.
  ///
  /// In en, this message translates to:
  /// **'Spare Part Name'**
  String get sparePartName;

  /// No description provided for @enter_spare_part_name.
  ///
  /// In en, this message translates to:
  /// **'Enter spare part name'**
  String get enter_spare_part_name;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @enter_description.
  ///
  /// In en, this message translates to:
  /// **'Enter description'**
  String get enter_description;

  /// No description provided for @physicalAttributes.
  ///
  /// In en, this message translates to:
  /// **'Physical Attributes'**
  String get physicalAttributes;

  /// No description provided for @material.
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get material;

  /// No description provided for @enter_material.
  ///
  /// In en, this message translates to:
  /// **'Enter material'**
  String get enter_material;

  /// No description provided for @primaryColor.
  ///
  /// In en, this message translates to:
  /// **'Primary Color'**
  String get primaryColor;

  /// No description provided for @enter_color.
  ///
  /// In en, this message translates to:
  /// **'Enter color'**
  String get enter_color;

  /// No description provided for @size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get size;

  /// No description provided for @dimensions.
  ///
  /// In en, this message translates to:
  /// **'Dimensions'**
  String get dimensions;

  /// No description provided for @enter_size.
  ///
  /// In en, this message translates to:
  /// **'Enter size'**
  String get enter_size;

  /// No description provided for @initialQuantity.
  ///
  /// In en, this message translates to:
  /// **'Initial Quantity'**
  String get initialQuantity;

  /// No description provided for @enter_quantity.
  ///
  /// In en, this message translates to:
  /// **'Enter quantity'**
  String get enter_quantity;

  /// No description provided for @purchasePrice.
  ///
  /// In en, this message translates to:
  /// **'Purchase Price'**
  String get purchasePrice;

  /// No description provided for @sellingPrice.
  ///
  /// In en, this message translates to:
  /// **'Selling Price'**
  String get sellingPrice;

  /// No description provided for @sparePartImagery.
  ///
  /// In en, this message translates to:
  /// **'Spare Part Imagery'**
  String get sparePartImagery;

  /// No description provided for @upload_Main_Image.
  ///
  /// In en, this message translates to:
  /// **'Upload Main Image'**
  String get upload_Main_Image;

  /// No description provided for @pricing.
  ///
  /// In en, this message translates to:
  /// **'pricing'**
  String get pricing;

  /// No description provided for @addSparePart.
  ///
  /// In en, this message translates to:
  /// **'Add Spare Part'**
  String get addSparePart;

  /// No description provided for @search_by_ID_Name_or_Category.
  ///
  /// In en, this message translates to:
  /// **'Search by ID, Name, or Category'**
  String get search_by_ID_Name_or_Category;

  /// No description provided for @iD.
  ///
  /// In en, this message translates to:
  /// **'ID'**
  String get iD;

  /// No description provided for @enter_valid_number.
  ///
  /// In en, this message translates to:
  /// **'Enter valid number'**
  String get enter_valid_number;

  /// No description provided for @sparePartDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Spare Part Deleted Successfully'**
  String get sparePartDeletedSuccessfully;

  /// No description provided for @sparePartsDetails.
  ///
  /// In en, this message translates to:
  /// **'Spare Parts Details'**
  String get sparePartsDetails;

  /// No description provided for @quantity_is_greater_than_available_quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity is greater than available quantity'**
  String get quantity_is_greater_than_available_quantity;

  /// No description provided for @deleteSparePart.
  ///
  /// In en, this message translates to:
  /// **'Delete Spare Part'**
  String get deleteSparePart;

  /// No description provided for @are_you_sure_you_want_to_delete_this_spare_part_.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this spare part?'**
  String get are_you_sure_you_want_to_delete_this_spare_part_;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @sellProduct.
  ///
  /// In en, this message translates to:
  /// **'Sell Product'**
  String get sellProduct;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @retailPrice.
  ///
  /// In en, this message translates to:
  /// **'Retail Price'**
  String get retailPrice;

  /// No description provided for @color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @units.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get units;

  /// No description provided for @modified.
  ///
  /// In en, this message translates to:
  /// **'Modified'**
  String get modified;

  /// No description provided for @availableQuantity.
  ///
  /// In en, this message translates to:
  /// **'Available Quantity'**
  String get availableQuantity;

  /// No description provided for @please_select_a_main_image.
  ///
  /// In en, this message translates to:
  /// **'Please select a main image'**
  String get please_select_a_main_image;

  /// No description provided for @main_image_is_missing_from_cache_please_re_pick_it.
  ///
  /// In en, this message translates to:
  /// **'Main image is missing from cache, please re-pick it'**
  String get main_image_is_missing_from_cache_please_re_pick_it;

  /// No description provided for @added.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get added;

  /// No description provided for @spare_part_added_successfully.
  ///
  /// In en, this message translates to:
  /// **'Spare part added successfully'**
  String get spare_part_added_successfully;

  /// No description provided for @editSpareParts.
  ///
  /// In en, this message translates to:
  /// **'Edit Spare Parts'**
  String get editSpareParts;

  /// No description provided for @updateSpareParts.
  ///
  /// In en, this message translates to:
  /// **'Update Spare Parts'**
  String get updateSpareParts;

  /// No description provided for @selectPrimaryColor.
  ///
  /// In en, this message translates to:
  /// **'Select Primary Color'**
  String get selectPrimaryColor;

  /// No description provided for @profileUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Profile Updated Successfully'**
  String get profileUpdatedSuccessfully;

  /// No description provided for @take_A_Photo.
  ///
  /// In en, this message translates to:
  /// **'Take A Photo'**
  String get take_A_Photo;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose From Gallery'**
  String get chooseFromGallery;

  /// No description provided for @birthday.
  ///
  /// In en, this message translates to:
  /// **'Birthday'**
  String get birthday;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @selectGender.
  ///
  /// In en, this message translates to:
  /// **'Select Gender'**
  String get selectGender;

  /// No description provided for @qTY.
  ///
  /// In en, this message translates to:
  /// **'QTY'**
  String get qTY;

  /// No description provided for @enter_your_password.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enter_your_password;

  /// No description provided for @product_not_found.
  ///
  /// In en, this message translates to:
  /// **'Product not found'**
  String get product_not_found;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @spare_part_updated_successfully.
  ///
  /// In en, this message translates to:
  /// **'Spare part updated successfully'**
  String get spare_part_updated_successfully;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @choose_your_preferred_language_for_the_app_interface.
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred language for the app interface'**
  String get choose_your_preferred_language_for_the_app_interface;

  /// No description provided for @soldProducts.
  ///
  /// In en, this message translates to:
  /// **'Sold Products'**
  String get soldProducts;

  /// No description provided for @search_by_ID_Name_Buyers_or_Category.
  ///
  /// In en, this message translates to:
  /// **'Search by ID, Name, Buyers, or Category'**
  String get search_by_ID_Name_Buyers_or_Category;

  /// No description provided for @noSoldProducts.
  ///
  /// In en, this message translates to:
  /// **'No Sold Products'**
  String get noSoldProducts;

  /// No description provided for @no_matching_spare_parts_found.
  ///
  /// In en, this message translates to:
  /// **'No matching spare parts found'**
  String get no_matching_spare_parts_found;

  /// No description provided for @select_your_birthday.
  ///
  /// In en, this message translates to:
  /// **'Select your birthday'**
  String get select_your_birthday;

  /// No description provided for @something_went_wrong_Please_try_again.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get something_went_wrong_Please_try_again;

  /// No description provided for @this_email_is_already_in_use.
  ///
  /// In en, this message translates to:
  /// **'This email is already in use.'**
  String get this_email_is_already_in_use;

  /// No description provided for @please_enter_a_valid_email_address.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address.'**
  String get please_enter_a_valid_email_address;

  /// No description provided for @password_is_too_weak.
  ///
  /// In en, this message translates to:
  /// **'Password is too weak.'**
  String get password_is_too_weak;

  /// No description provided for @no_account_found_with_this_email.
  ///
  /// In en, this message translates to:
  /// **'No account found with this email.'**
  String get no_account_found_with_this_email;

  /// No description provided for @incorrect_email_or_password.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password.'**
  String get incorrect_email_or_password;

  /// No description provided for @please_check_your_internet_connection.
  ///
  /// In en, this message translates to:
  /// **'Please check your internet connection.'**
  String get please_check_your_internet_connection;

  /// No description provided for @too_many_attempts_Please_try_again_later.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please try again later.'**
  String get too_many_attempts_Please_try_again_later;

  /// No description provided for @google_sign_in_was_cancelled.
  ///
  /// In en, this message translates to:
  /// **'Google sign in was cancelled.'**
  String get google_sign_in_was_cancelled;

  /// No description provided for @password_reset_email_sent_successfully.
  ///
  /// In en, this message translates to:
  /// **'Password reset email sent successfully.'**
  String get password_reset_email_sent_successfully;

  /// No description provided for @login_successfully.
  ///
  /// In en, this message translates to:
  /// **'login successfully'**
  String get login_successfully;

  /// No description provided for @account_created_successfully.
  ///
  /// In en, this message translates to:
  /// **'Account created successfully.'**
  String get account_created_successfully;

  /// No description provided for @sold_QTY.
  ///
  /// In en, this message translates to:
  /// **'Sold QTY'**
  String get sold_QTY;

  /// No description provided for @totalPrice.
  ///
  /// In en, this message translates to:
  /// **'Total Price'**
  String get totalPrice;

  /// No description provided for @productsPrice.
  ///
  /// In en, this message translates to:
  /// **'Products Price'**
  String get productsPrice;

  /// No description provided for @inventoryValue.
  ///
  /// In en, this message translates to:
  /// **'Inventory Value'**
  String get inventoryValue;

  /// No description provided for @noImageAvailable.
  ///
  /// In en, this message translates to:
  /// **'No Image Available'**
  String get noImageAvailable;

  /// No description provided for @remaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get remaining;

  /// No description provided for @tap_to_upload_image.
  ///
  /// In en, this message translates to:
  /// **'Tap to upload an image'**
  String get tap_to_upload_image;

  /// No description provided for @uploadImage.
  ///
  /// In en, this message translates to:
  /// **'Upload Image'**
  String get uploadImage;

  /// No description provided for @availableItems.
  ///
  /// In en, this message translates to:
  /// **'Available Items'**
  String get availableItems;

  /// No description provided for @soldItems.
  ///
  /// In en, this message translates to:
  /// **'Sold Items'**
  String get soldItems;

  /// No description provided for @password_changed_successfully.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully'**
  String get password_changed_successfully;

  /// No description provided for @account_deleted_successfully.
  ///
  /// In en, this message translates to:
  /// **'Account deleted successfully'**
  String get account_deleted_successfully;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @update_your_account_password.
  ///
  /// In en, this message translates to:
  /// **'Update your account password'**
  String get update_your_account_password;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @permanently_delete_your_account.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete your account'**
  String get permanently_delete_your_account;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @updatePassword.
  ///
  /// In en, this message translates to:
  /// **'Update Password'**
  String get updatePassword;

  /// No description provided for @this_action_is_permanent_Enter_your_password_to_continue.
  ///
  /// In en, this message translates to:
  /// **'This action is permanent. Enter your password to continue.'**
  String get this_action_is_permanent_Enter_your_password_to_continue;

  /// No description provided for @password_must_contain_letters_and_numbers.
  ///
  /// In en, this message translates to:
  /// **'Password must contain letters and numbers'**
  String get password_must_contain_letters_and_numbers;

  /// No description provided for @verifyEmail.
  ///
  /// In en, this message translates to:
  /// **'Verify Email'**
  String get verifyEmail;

  /// No description provided for @send_verification_email.
  ///
  /// In en, this message translates to:
  /// **'Send verification email'**
  String get send_verification_email;

  /// No description provided for @backup_Restore.
  ///
  /// In en, this message translates to:
  /// **'Backup & Restore'**
  String get backup_Restore;

  /// No description provided for @backup_completed_successfully.
  ///
  /// In en, this message translates to:
  /// **'Backup completed successfully'**
  String get backup_completed_successfully;

  /// No description provided for @restore_completed_successfully.
  ///
  /// In en, this message translates to:
  /// **'Restore completed successfully'**
  String get restore_completed_successfully;

  /// No description provided for @no_backup_created_yet.
  ///
  /// In en, this message translates to:
  /// **'No backup created yet'**
  String get no_backup_created_yet;

  /// No description provided for @last_backup.
  ///
  /// In en, this message translates to:
  /// **'Last backup'**
  String get last_backup;

  /// No description provided for @backupLocation.
  ///
  /// In en, this message translates to:
  /// **'Backup Location'**
  String get backupLocation;

  /// No description provided for @googleDrive.
  ///
  /// In en, this message translates to:
  /// **'Google Drive'**
  String get googleDrive;

  /// No description provided for @localDevice.
  ///
  /// In en, this message translates to:
  /// **'Local Device'**
  String get localDevice;

  /// No description provided for @createBackup.
  ///
  /// In en, this message translates to:
  /// **'Create Backup'**
  String get createBackup;

  /// No description provided for @restoreBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore Backup'**
  String get restoreBackup;

  /// No description provided for @operation_cancelled.
  ///
  /// In en, this message translates to:
  /// **'Operation cancelled'**
  String get operation_cancelled;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @account_verified_successfully_with_Google.
  ///
  /// In en, this message translates to:
  /// **'Account verified successfully with Google'**
  String get account_verified_successfully_with_Google;

  /// No description provided for @verify_with_Google.
  ///
  /// In en, this message translates to:
  /// **'Verify with Google'**
  String get verify_with_Google;

  /// No description provided for @lin_your_Google_account_to_verify_this_email_immediately.
  ///
  /// In en, this message translates to:
  /// **'Link your Google account to verify this email immediately'**
  String get lin_your_Google_account_to_verify_this_email_immediately;

  /// No description provided for @emailVerified.
  ///
  /// In en, this message translates to:
  /// **'Email Verified'**
  String get emailVerified;

  /// No description provided for @emailNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Email Not Verified'**
  String get emailNotVerified;

  /// No description provided for @email_does_not_match.
  ///
  /// In en, this message translates to:
  /// **'Email does not match.'**
  String get email_does_not_match;

  /// No description provided for @verification_cancelled.
  ///
  /// In en, this message translates to:
  /// **'Verification cancelled.'**
  String get verification_cancelled;

  /// No description provided for @failed_to_link_Google_account.
  ///
  /// In en, this message translates to:
  /// **'Failed to link Google account.'**
  String get failed_to_link_Google_account;

  /// No description provided for @something_went_wrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get something_went_wrong;

  /// No description provided for @user_not_found.
  ///
  /// In en, this message translates to:
  /// **'User not found'**
  String get user_not_found;

  /// No description provided for @password_is_required.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get password_is_required;

  /// No description provided for @authentication_failed.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed'**
  String get authentication_failed;

  /// No description provided for @noEmailProvided.
  ///
  /// In en, this message translates to:
  /// **'No Email Provided'**
  String get noEmailProvided;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @installed.
  ///
  /// In en, this message translates to:
  /// **'Installed'**
  String get installed;

  /// No description provided for @maintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get maintenance;

  /// No description provided for @newProduct.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newProduct;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @installationCount.
  ///
  /// In en, this message translates to:
  /// **'Installations'**
  String get installationCount;

  /// No description provided for @maintenanceCount.
  ///
  /// In en, this message translates to:
  /// **'Maintenances'**
  String get maintenanceCount;

  /// No description provided for @supervisor.
  ///
  /// In en, this message translates to:
  /// **'Supervisor'**
  String get supervisor;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @search_by_ID_Name_Category_Supervisor_or_Location.
  ///
  /// In en, this message translates to:
  /// **'Search by ID, Name, Category, Supervisor or Location'**
  String get search_by_ID_Name_Category_Supervisor_or_Location;

  /// No description provided for @installedSpareParts.
  ///
  /// In en, this message translates to:
  /// **'Installed Spare Parts'**
  String get installedSpareParts;

  /// No description provided for @noInstalledSpareParts.
  ///
  /// In en, this message translates to:
  /// **'No installed Spare Parts'**
  String get noInstalledSpareParts;

  /// No description provided for @installedQuantity.
  ///
  /// In en, this message translates to:
  /// **'Installed Quantity'**
  String get installedQuantity;

  /// No description provided for @installation_and_maintenance_quantities_cannot_exceed_the_total_quantity.
  ///
  /// In en, this message translates to:
  /// **'Installation and maintenance quantities cannot exceed the total quantity.'**
  String get installation_and_maintenance_quantities_cannot_exceed_the_total_quantity;

  /// No description provided for @basicInformation.
  ///
  /// In en, this message translates to:
  /// **'Basic Information'**
  String get basicInformation;

  /// No description provided for @supervisorName.
  ///
  /// In en, this message translates to:
  /// **'Supervisor Name'**
  String get supervisorName;

  /// No description provided for @enterSupervisorName.
  ///
  /// In en, this message translates to:
  /// **'Enter Supervisor Name'**
  String get enterSupervisorName;

  /// No description provided for @enterLocation.
  ///
  /// In en, this message translates to:
  /// **'Enter Location'**
  String get enterLocation;

  /// No description provided for @installationDate.
  ///
  /// In en, this message translates to:
  /// **'Installation Date'**
  String get installationDate;

  /// No description provided for @installation.
  ///
  /// In en, this message translates to:
  /// **'Installation'**
  String get installation;

  /// No description provided for @maintenanceDate.
  ///
  /// In en, this message translates to:
  /// **'Maintenance Date'**
  String get maintenanceDate;

  /// No description provided for @write_maintenance_notes.
  ///
  /// In en, this message translates to:
  /// **'Write maintenance notes'**
  String get write_maintenance_notes;

  /// No description provided for @sparePartDate.
  ///
  /// In en, this message translates to:
  /// **'Spare Part Date'**
  String get sparePartDate;

  /// No description provided for @technicalSpecs.
  ///
  /// In en, this message translates to:
  /// **'Technical Specs'**
  String get technicalSpecs;

  /// No description provided for @maintenanceQuantity.
  ///
  /// In en, this message translates to:
  /// **'Maintenance Quantity'**
  String get maintenanceQuantity;

  /// No description provided for @noMaintenanceSpareParts.
  ///
  /// In en, this message translates to:
  /// **'No Maintenance Spare Parts'**
  String get noMaintenanceSpareParts;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @maintenanceSpareParts.
  ///
  /// In en, this message translates to:
  /// **'Maintenance Spare Parts'**
  String get maintenanceSpareParts;

  /// No description provided for @jobTitle.
  ///
  /// In en, this message translates to:
  /// **'Job Title'**
  String get jobTitle;

  /// No description provided for @enterYourJobTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter Your Job Title'**
  String get enterYourJobTitle;

  /// No description provided for @sparePartUnits.
  ///
  /// In en, this message translates to:
  /// **'Parts'**
  String get sparePartUnits;

  /// No description provided for @sparePartsInventory.
  ///
  /// In en, this message translates to:
  /// **'Spare Parts Inventory'**
  String get sparePartsInventory;

  /// No description provided for @no_spare_parts_found.
  ///
  /// In en, this message translates to:
  /// **'No spare parts found'**
  String get no_spare_parts_found;

  /// No description provided for @used.
  ///
  /// In en, this message translates to:
  /// **'Used'**
  String get used;

  /// No description provided for @mONEL.
  ///
  /// In en, this message translates to:
  /// **'MONEL'**
  String get mONEL;

  /// No description provided for @aDD_MONEL.
  ///
  /// In en, this message translates to:
  /// **'ADD MONEL'**
  String get aDD_MONEL;

  /// No description provided for @no_.
  ///
  /// In en, this message translates to:
  /// **'No.'**
  String get no_;

  /// No description provided for @tagName.
  ///
  /// In en, this message translates to:
  /// **'Tag Name'**
  String get tagName;

  /// No description provided for @aBB.
  ///
  /// In en, this message translates to:
  /// **'ABB'**
  String get aBB;

  /// No description provided for @spriano.
  ///
  /// In en, this message translates to:
  /// **'Spriano'**
  String get spriano;

  /// No description provided for @rose.
  ///
  /// In en, this message translates to:
  /// **'Rose'**
  String get rose;

  /// No description provided for @yokogawa.
  ///
  /// In en, this message translates to:
  /// **'Yokogawa'**
  String get yokogawa;

  /// No description provided for @count.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get count;

  /// No description provided for @totalCount.
  ///
  /// In en, this message translates to:
  /// **'Total Count'**
  String get totalCount;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @quantityTransmitters.
  ///
  /// In en, this message translates to:
  /// **'Quantity Transmitters'**
  String get quantityTransmitters;

  /// No description provided for @material_list_saved_successfully.
  ///
  /// In en, this message translates to:
  /// **'Material list saved successfully'**
  String get material_list_saved_successfully;

  /// No description provided for @fingerprintLogin.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint Login'**
  String get fingerprintLogin;

  /// No description provided for @secure_access_with_your_fingerprint.
  ///
  /// In en, this message translates to:
  /// **'Secure access with your fingerprint'**
  String get secure_access_with_your_fingerprint;

  /// No description provided for @biometric_authentication_is_disabled_for_this_account.
  ///
  /// In en, this message translates to:
  /// **'Biometric authentication is disabled for this account'**
  String get biometric_authentication_is_disabled_for_this_account;

  /// No description provided for @please_login_once_using_email.
  ///
  /// In en, this message translates to:
  /// **'Please login once using email'**
  String get please_login_once_using_email;

  /// No description provided for @addNewColumn.
  ///
  /// In en, this message translates to:
  /// **'Add New Column'**
  String get addNewColumn;

  /// No description provided for @supplierName.
  ///
  /// In en, this message translates to:
  /// **'Supplier Name'**
  String get supplierName;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @editTableName.
  ///
  /// In en, this message translates to:
  /// **'Edit Table Name'**
  String get editTableName;

  /// No description provided for @addSparePartDetails.
  ///
  /// In en, this message translates to:
  /// **'Add Spare Part Details'**
  String get addSparePartDetails;

  /// No description provided for @renameColumn.
  ///
  /// In en, this message translates to:
  /// **'Rename Column'**
  String get renameColumn;

  /// No description provided for @editName.
  ///
  /// In en, this message translates to:
  /// **'Edit Name'**
  String get editName;

  /// No description provided for @deleteColumn.
  ///
  /// In en, this message translates to:
  /// **'Delete Column'**
  String get deleteColumn;

  /// No description provided for @vendor.
  ///
  /// In en, this message translates to:
  /// **'Vendor'**
  String get vendor;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return AppLocalizationsAr();
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
