import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';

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
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi'),
  ];

  /// Application title
  ///
  /// In en, this message translates to:
  /// **'Health Management & AI Assistant'**
  String get appTitle;

  /// Display name of this language
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageName;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get commonConfirm;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @commonNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get commonNext;

  /// No description provided for @commonDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get commonLoading;

  /// No description provided for @commonError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get commonError;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @commonYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get commonYes;

  /// No description provided for @commonNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get commonNo;

  /// No description provided for @commonSuccess.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get commonSuccess;

  /// No description provided for @commonWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get commonWarning;

  /// No description provided for @commonSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get commonSearch;

  /// No description provided for @commonAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonAdd;

  /// No description provided for @commonUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get commonUpdate;

  /// No description provided for @commonSeeMore.
  ///
  /// In en, this message translates to:
  /// **'See more'**
  String get commonSeeMore;

  /// No description provided for @commonSeeLess.
  ///
  /// In en, this message translates to:
  /// **'See less'**
  String get commonSeeLess;

  /// Language setting row label in profile
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageVietnamese.
  ///
  /// In en, this message translates to:
  /// **'Vietnamese'**
  String get settingsLanguageVietnamese;

  /// No description provided for @settingsLanguageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settingsLanguageEnglish;

  /// No description provided for @settingsLanguageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the app display language'**
  String get settingsLanguageSubtitle;

  /// No description provided for @commonUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get commonUnknown;

  /// No description provided for @commonUnknownReason.
  ///
  /// In en, this message translates to:
  /// **'Unknown reason'**
  String get commonUnknownReason;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileSectionBiometrics.
  ///
  /// In en, this message translates to:
  /// **'Body metrics'**
  String get profileSectionBiometrics;

  /// No description provided for @profileSectionAdmin.
  ///
  /// In en, this message translates to:
  /// **'Administration'**
  String get profileSectionAdmin;

  /// No description provided for @profileAdminPage.
  ///
  /// In en, this message translates to:
  /// **'Admin page'**
  String get profileAdminPage;

  /// No description provided for @profileSectionHealthGoals.
  ///
  /// In en, this message translates to:
  /// **'Health & Goals'**
  String get profileSectionHealthGoals;

  /// No description provided for @profileHealthRecord.
  ///
  /// In en, this message translates to:
  /// **'Health profile (Weight & BMI)'**
  String get profileHealthRecord;

  /// No description provided for @profileGoalsActivity.
  ///
  /// In en, this message translates to:
  /// **'Goals & Activity level'**
  String get profileGoalsActivity;

  /// No description provided for @profilePredict.
  ///
  /// In en, this message translates to:
  /// **'Calorie burn prediction (AI/ML)'**
  String get profilePredict;

  /// No description provided for @profileSectionDevices.
  ///
  /// In en, this message translates to:
  /// **'Devices & Data'**
  String get profileSectionDevices;

  /// No description provided for @profileSyncGoogleFit.
  ///
  /// In en, this message translates to:
  /// **'Sync Google Fit now'**
  String get profileSyncGoogleFit;

  /// No description provided for @profileTestHealthConnect.
  ///
  /// In en, this message translates to:
  /// **'Check Health Connect (fallback)'**
  String get profileTestHealthConnect;

  /// No description provided for @profileSectionOptions.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get profileSectionOptions;

  /// No description provided for @profileDarkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get profileDarkMode;

  /// No description provided for @profileSectionAccount.
  ///
  /// In en, this message translates to:
  /// **'Account & Security'**
  String get profileSectionAccount;

  /// No description provided for @profileChangePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get profileChangePassword;

  /// No description provided for @profileSectionSupport.
  ///
  /// In en, this message translates to:
  /// **'Support & Info'**
  String get profileSectionSupport;

  /// No description provided for @profileUserGuide.
  ///
  /// In en, this message translates to:
  /// **'User guide'**
  String get profileUserGuide;

  /// No description provided for @profileTermsPolicy.
  ///
  /// In en, this message translates to:
  /// **'Terms & Policy'**
  String get profileTermsPolicy;

  /// No description provided for @profileFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send feedback'**
  String get profileFeedback;

  /// No description provided for @profileAppVersion.
  ///
  /// In en, this message translates to:
  /// **'App version'**
  String get profileAppVersion;

  /// No description provided for @profileSectionDanger.
  ///
  /// In en, this message translates to:
  /// **'Danger zone'**
  String get profileSectionDanger;

  /// No description provided for @profileDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get profileDeleteAccount;

  /// No description provided for @profileLogout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get profileLogout;

  /// No description provided for @profileGenderUndefined.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get profileGenderUndefined;

  /// No description provided for @profileGenderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get profileGenderMale;

  /// No description provided for @profileGenderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get profileGenderFemale;

  /// No description provided for @profileGenderOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get profileGenderOther;

  /// No description provided for @profileHeight.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get profileHeight;

  /// No description provided for @profileWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get profileWeight;

  /// No description provided for @profileAge.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get profileAge;

  /// No description provided for @profileAgeValue.
  ///
  /// In en, this message translates to:
  /// **'{age} yrs'**
  String profileAgeValue(int age);

  /// No description provided for @profileGender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get profileGender;

  /// No description provided for @profileBmi.
  ///
  /// In en, this message translates to:
  /// **'BMI index'**
  String get profileBmi;

  /// No description provided for @profileAvatarTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile photo'**
  String get profileAvatarTitle;

  /// No description provided for @profileAvatarSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose how to add your profile photo'**
  String get profileAvatarSubtitle;

  /// No description provided for @profileAvatarTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a new photo'**
  String get profileAvatarTakePhoto;

  /// No description provided for @profileAvatarFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get profileAvatarFromGallery;

  /// No description provided for @profileAvatarPickError.
  ///
  /// In en, this message translates to:
  /// **'Error picking image: {error}'**
  String profileAvatarPickError(Object error);

  /// No description provided for @profileEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get profileEditTitle;

  /// No description provided for @profileFieldDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get profileFieldDisplayName;

  /// No description provided for @profileFieldHeightCm.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get profileFieldHeightCm;

  /// No description provided for @profileFieldWeightKg.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get profileFieldWeightKg;

  /// No description provided for @profileFieldAge.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get profileFieldAge;

  /// No description provided for @profileValidateName.
  ///
  /// In en, this message translates to:
  /// **'Name must be at least 2 characters'**
  String get profileValidateName;

  /// No description provided for @profileValidateBody.
  ///
  /// In en, this message translates to:
  /// **'Height, weight and age must be greater than 0'**
  String get profileValidateBody;

  /// No description provided for @profileUpdateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully!'**
  String get profileUpdateSuccess;

  /// No description provided for @profileUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Update failed: {message}'**
  String profileUpdateFailed(Object message);

  /// No description provided for @profileSaveInfo.
  ///
  /// In en, this message translates to:
  /// **'Save info'**
  String get profileSaveInfo;

  /// No description provided for @profileSyncGoogleFitResult.
  ///
  /// In en, this message translates to:
  /// **'Google Fit sync: {steps} steps • {calories} kcal'**
  String profileSyncGoogleFitResult(Object steps, String calories);

  /// No description provided for @profileSyncHealthConnectResult.
  ///
  /// In en, this message translates to:
  /// **'Synced via Health Connect: {steps} steps • {calories} kcal'**
  String profileSyncHealthConnectResult(Object steps, String calories);

  /// No description provided for @profileReconnectGoogleFitResult.
  ///
  /// In en, this message translates to:
  /// **'Reconnected Google Fit: {steps} steps • {calories} kcal'**
  String profileReconnectGoogleFitResult(Object steps, String calories);

  /// No description provided for @profileGoogleFitExpiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Google Fit session expired'**
  String get profileGoogleFitExpiredTitle;

  /// No description provided for @profileGoogleFitExpiredContent.
  ///
  /// In en, this message translates to:
  /// **'Your Google Fit login has expired or has not been granted. Sign in again to keep syncing your steps & calories.'**
  String get profileGoogleFitExpiredContent;

  /// No description provided for @profileLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get profileLater;

  /// No description provided for @profileSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'Sign in again'**
  String get profileSignInAgain;

  /// No description provided for @profileReloginFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed: {error}'**
  String profileReloginFailed(Object error);

  /// No description provided for @profileHealthConnectTitle.
  ///
  /// In en, this message translates to:
  /// **'Check Health Connect'**
  String get profileHealthConnectTitle;

  /// No description provided for @profileHealthConnectSuccess.
  ///
  /// In en, this message translates to:
  /// **'Read successfully!\n\nSteps today: {steps}\nCalories burned: {calories} kcal\n\n(This is real data from Health Connect/HealthKit on your device — unrelated to Google Fit.)'**
  String profileHealthConnectSuccess(Object steps, String calories);

  /// No description provided for @profileHealthConnectFailFallback.
  ///
  /// In en, this message translates to:
  /// **'Could not read data, reason unknown.'**
  String get profileHealthConnectFailFallback;

  /// No description provided for @profileGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Goals & Activity level'**
  String get profileGoalTitle;

  /// No description provided for @profileGoalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Used to calculate your daily calorie intake target.'**
  String get profileGoalSubtitle;

  /// No description provided for @profileGoalLabel.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get profileGoalLabel;

  /// No description provided for @profileActivityLabel.
  ///
  /// In en, this message translates to:
  /// **'Activity level'**
  String get profileActivityLabel;

  /// No description provided for @profileGoalWeightLabel.
  ///
  /// In en, this message translates to:
  /// **'Target weight (kg)'**
  String get profileGoalWeightLabel;

  /// No description provided for @profileGoalWeightHint2.
  ///
  /// In en, this message translates to:
  /// **'To calculate progress % in the Stats chart. Leave blank if not set.'**
  String get profileGoalWeightHint2;

  /// No description provided for @profileGoalWeightHintExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. 60'**
  String get profileGoalWeightHintExample;

  /// No description provided for @profileGoalUpdated.
  ///
  /// In en, this message translates to:
  /// **'Goal updated!'**
  String get profileGoalUpdated;

  /// No description provided for @profileGoalErrorFallback.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get profileGoalErrorFallback;

  /// No description provided for @profileSaveGoal.
  ///
  /// In en, this message translates to:
  /// **'Save goal'**
  String get profileSaveGoal;

  /// No description provided for @profileDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account?'**
  String get profileDeleteTitle;

  /// No description provided for @profileDeleteContent.
  ///
  /// In en, this message translates to:
  /// **'All your data (meals, activities, metrics, AI conversations) will be permanently deleted and CANNOT be recovered. Are you sure?'**
  String get profileDeleteContent;

  /// No description provided for @profileDeletePermanently.
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get profileDeletePermanently;

  /// No description provided for @profileDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Delete failed'**
  String get profileDeleteFailed;

  /// No description provided for @profileChangePwTitle.
  ///
  /// In en, this message translates to:
  /// **'Change your password'**
  String get profileChangePwTitle;

  /// No description provided for @profileCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get profileCurrentPassword;

  /// No description provided for @profileNewPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get profileNewPassword;

  /// No description provided for @profilePwValidateEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter both current and new passwords'**
  String get profilePwValidateEmpty;

  /// No description provided for @profileChangePwSuccess.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully!'**
  String get profileChangePwSuccess;

  /// No description provided for @profileChangePwFailed.
  ///
  /// In en, this message translates to:
  /// **'Password change failed: {message}'**
  String profileChangePwFailed(Object message);

  /// No description provided for @profileConnectionError.
  ///
  /// In en, this message translates to:
  /// **'Connection error: {error}'**
  String profileConnectionError(Object error);

  /// No description provided for @profileFeedbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Send feedback'**
  String get profileFeedbackTitle;

  /// No description provided for @profileFeedbackSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your feedback helps us improve HealthAI every day.'**
  String get profileFeedbackSubtitle;

  /// No description provided for @profileFeedbackHint.
  ///
  /// In en, this message translates to:
  /// **'Your feedback...'**
  String get profileFeedbackHint;

  /// No description provided for @profileFeedbackValidateEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter your feedback'**
  String get profileFeedbackValidateEmpty;

  /// No description provided for @profileFeedbackThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your feedback! It has been recorded.'**
  String get profileFeedbackThanks;

  /// No description provided for @profileFeedbackFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to send feedback: {message}'**
  String profileFeedbackFailed(Object message);

  /// No description provided for @profileFeedbackSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send feedback'**
  String get profileFeedbackSubmit;

  /// No description provided for @loginPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginPassword;

  /// No description provided for @loginForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get loginForgotPassword;

  /// No description provided for @loginSignIn.
  ///
  /// In en, this message translates to:
  /// **'SIGN IN'**
  String get loginSignIn;

  /// No description provided for @loginOr.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get loginOr;

  /// No description provided for @loginContinueGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get loginContinueGoogle;

  /// No description provided for @loginNewUser.
  ///
  /// In en, this message translates to:
  /// **'New here?'**
  String get loginNewUser;

  /// No description provided for @loginRegisterNow.
  ///
  /// In en, this message translates to:
  /// **'Sign up now'**
  String get loginRegisterNow;

  /// No description provided for @loginGoogleError.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in error: {error}. Check the ClientID and Origin URL.'**
  String loginGoogleError(Object error);

  /// No description provided for @loginLoginError.
  ///
  /// In en, this message translates to:
  /// **'Login error'**
  String get loginLoginError;

  /// No description provided for @loginForgotPwTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot password'**
  String get loginForgotPwTitle;

  /// No description provided for @loginResetPwTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get loginResetPwTitle;

  /// No description provided for @loginForgotPwDesc.
  ///
  /// In en, this message translates to:
  /// **'Enter your account email and we will send an OTP to reset your password.'**
  String get loginForgotPwDesc;

  /// No description provided for @loginOtpSentDesc.
  ///
  /// In en, this message translates to:
  /// **'Enter the OTP sent to {email} and your new password.'**
  String loginOtpSentDesc(Object email);

  /// No description provided for @loginOtpLabel.
  ///
  /// In en, this message translates to:
  /// **'OTP code (6 digits)'**
  String get loginOtpLabel;

  /// No description provided for @loginNewPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get loginNewPassword;

  /// No description provided for @loginReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get loginReset;

  /// No description provided for @loginSendOtp.
  ///
  /// In en, this message translates to:
  /// **'Send OTP'**
  String get loginSendOtp;

  /// No description provided for @predictTitle.
  ///
  /// In en, this message translates to:
  /// **'Calorie Prediction'**
  String get predictTitle;

  /// No description provided for @predictHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Calorie burn prediction'**
  String get predictHeaderTitle;

  /// No description provided for @predictHeaderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your workout details for the AI to calculate'**
  String get predictHeaderSubtitle;

  /// No description provided for @predictPrefillNote.
  ///
  /// In en, this message translates to:
  /// **'Weight, height and age were auto-filled from your profile. Just pick an activity & duration (editable if needed).'**
  String get predictPrefillNote;

  /// No description provided for @predictWeightKg.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get predictWeightKg;

  /// No description provided for @predictHeightCm.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get predictHeightCm;

  /// No description provided for @predictAge.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get predictAge;

  /// No description provided for @predictDurationMin.
  ///
  /// In en, this message translates to:
  /// **'Duration (minutes)'**
  String get predictDurationMin;

  /// No description provided for @predictActivityType.
  ///
  /// In en, this message translates to:
  /// **'Activity type'**
  String get predictActivityType;

  /// No description provided for @predictRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get predictRequired;

  /// No description provided for @predictCalculate.
  ///
  /// In en, this message translates to:
  /// **'CALCULATE RESULT'**
  String get predictCalculate;

  /// No description provided for @predictResultLabel.
  ///
  /// In en, this message translates to:
  /// **'PREDICTION RESULT'**
  String get predictResultLabel;

  /// No description provided for @predictResultCaption.
  ///
  /// In en, this message translates to:
  /// **'Calories you will burn in this workout'**
  String get predictResultCaption;

  /// No description provided for @predictViewHistory.
  ///
  /// In en, this message translates to:
  /// **'VIEW PREDICTION HISTORY'**
  String get predictViewHistory;

  /// No description provided for @predictFailed.
  ///
  /// In en, this message translates to:
  /// **'Prediction failed'**
  String get predictFailed;

  /// No description provided for @predictActivityGym.
  ///
  /// In en, this message translates to:
  /// **'Gym'**
  String get predictActivityGym;

  /// No description provided for @predictActivityRunning.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get predictActivityRunning;

  /// No description provided for @predictActivityCycling.
  ///
  /// In en, this message translates to:
  /// **'Cycling'**
  String get predictActivityCycling;

  /// No description provided for @predictActivitySwimming.
  ///
  /// In en, this message translates to:
  /// **'Swimming'**
  String get predictActivitySwimming;

  /// No description provided for @predictActivityYoga.
  ///
  /// In en, this message translates to:
  /// **'Yoga'**
  String get predictActivityYoga;

  /// No description provided for @predictActivityClimbing.
  ///
  /// In en, this message translates to:
  /// **'Climbing'**
  String get predictActivityClimbing;

  /// No description provided for @predictActivityBriskWalk.
  ///
  /// In en, this message translates to:
  /// **'Brisk walking'**
  String get predictActivityBriskWalk;

  /// No description provided for @adminTitle.
  ///
  /// In en, this message translates to:
  /// **'Admin dashboard'**
  String get adminTitle;

  /// No description provided for @adminTabOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get adminTabOverview;

  /// No description provided for @adminTabUsers.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get adminTabUsers;

  /// No description provided for @adminTabFeedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get adminTabFeedback;

  /// No description provided for @adminTotalUsers.
  ///
  /// In en, this message translates to:
  /// **'Total users'**
  String get adminTotalUsers;

  /// No description provided for @adminNewUsersIn7Days.
  ///
  /// In en, this message translates to:
  /// **'+{count} new users in 7 days'**
  String adminNewUsersIn7Days(int count);

  /// No description provided for @adminMeals.
  ///
  /// In en, this message translates to:
  /// **'Meals'**
  String get adminMeals;

  /// No description provided for @adminWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get adminWorkouts;

  /// No description provided for @adminAiSessions.
  ///
  /// In en, this message translates to:
  /// **'AI chats'**
  String get adminAiSessions;

  /// No description provided for @adminChartAiSessions.
  ///
  /// In en, this message translates to:
  /// **'AI chats'**
  String get adminChartAiSessions;

  /// No description provided for @adminFeedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get adminFeedback;

  /// No description provided for @adminDataVolume.
  ///
  /// In en, this message translates to:
  /// **'Data volume in the system'**
  String get adminDataVolume;

  /// No description provided for @adminNoUsers.
  ///
  /// In en, this message translates to:
  /// **'No users yet'**
  String get adminNoUsers;

  /// No description provided for @adminNoFeedback.
  ///
  /// In en, this message translates to:
  /// **'No feedback yet'**
  String get adminNoFeedback;

  /// No description provided for @adminDeleteUserTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete user?'**
  String get adminDeleteUserTitle;

  /// No description provided for @adminDeleteUserConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\" and all of their data? This cannot be undone.'**
  String adminDeleteUserConfirm(Object name);

  /// No description provided for @adminUserDeleted.
  ///
  /// In en, this message translates to:
  /// **'User deleted'**
  String get adminUserDeleted;

  /// No description provided for @adminDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Delete failed'**
  String get adminDeleteFailed;

  /// No description provided for @mealHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Calorie Log History'**
  String get mealHistoryTitle;

  /// No description provided for @mealHistoryLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load history — the server may be restarting, please try again in a few minutes.'**
  String get mealHistoryLoadError;

  /// No description provided for @mealHistoryDeleted.
  ///
  /// In en, this message translates to:
  /// **'Meal removed from your log'**
  String get mealHistoryDeleted;

  /// No description provided for @mealHistoryDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Delete failed'**
  String get mealHistoryDeleteFailed;

  /// No description provided for @mealHistoryNoDataToday.
  ///
  /// In en, this message translates to:
  /// **'No data yet today'**
  String get mealHistoryNoDataToday;

  /// No description provided for @mealHistoryScoreExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get mealHistoryScoreExcellent;

  /// No description provided for @mealHistoryScoreGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get mealHistoryScoreGood;

  /// No description provided for @mealHistoryScoreFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get mealHistoryScoreFair;

  /// No description provided for @mealHistoryScoreNeedsImprovement.
  ///
  /// In en, this message translates to:
  /// **'Needs improvement'**
  String get mealHistoryScoreNeedsImprovement;

  /// No description provided for @mealHistoryHealthScoreToday.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Health Score'**
  String get mealHistoryHealthScoreToday;

  /// No description provided for @mealHistoryFiber.
  ///
  /// In en, this message translates to:
  /// **'Fiber'**
  String get mealHistoryFiber;

  /// No description provided for @mealHistoryNetCarbs.
  ///
  /// In en, this message translates to:
  /// **'Net Carbs'**
  String get mealHistoryNetCarbs;

  /// No description provided for @mealHistorySugar.
  ///
  /// In en, this message translates to:
  /// **'Sugar'**
  String get mealHistorySugar;

  /// No description provided for @mealHistorySodium.
  ///
  /// In en, this message translates to:
  /// **'Sodium'**
  String get mealHistorySodium;

  /// No description provided for @mealHistorySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search meals...'**
  String get mealHistorySearchHint;

  /// No description provided for @mealHistoryFilterByDate.
  ///
  /// In en, this message translates to:
  /// **'Filter by date'**
  String get mealHistoryFilterByDate;

  /// No description provided for @mealHistoryDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date: {date}'**
  String mealHistoryDateLabel(Object date);

  /// No description provided for @mealHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your log is empty!'**
  String get mealHistoryEmpty;

  /// No description provided for @mealHistoryNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matching results found'**
  String get mealHistoryNoResults;

  /// No description provided for @mealHistoryMealFallback.
  ///
  /// In en, this message translates to:
  /// **'Meal'**
  String get mealHistoryMealFallback;

  /// No description provided for @mealHistoryDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove this meal from your log?'**
  String get mealHistoryDeleteConfirm;

  /// No description provided for @chatTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Health Assistant'**
  String get chatTitle;

  /// No description provided for @chatHistoryTooltip.
  ///
  /// In en, this message translates to:
  /// **'Chat history'**
  String get chatHistoryTooltip;

  /// No description provided for @chatNewChat.
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get chatNewChat;

  /// No description provided for @chatClearTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear current chat'**
  String get chatClearTooltip;

  /// No description provided for @chatWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to the AI Health Assistant!'**
  String get chatWelcomeTitle;

  /// No description provided for @chatWelcomeDesc.
  ///
  /// In en, this message translates to:
  /// **'Ask me anything about health or nutrition, or type your workout (e.g. \"I ran for 30 minutes\") to log it to your diary.'**
  String get chatWelcomeDesc;

  /// No description provided for @chatHistoryHeader.
  ///
  /// In en, this message translates to:
  /// **'CHAT HISTORY'**
  String get chatHistoryHeader;

  /// No description provided for @chatNoSessions.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get chatNoSessions;

  /// No description provided for @chatDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete conversation'**
  String get chatDeleteTitle;

  /// No description provided for @chatDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this conversation?'**
  String get chatDeleteConfirm;

  /// No description provided for @chatSavedToDiary.
  ///
  /// In en, this message translates to:
  /// **'Saved to diary'**
  String get chatSavedToDiary;

  /// No description provided for @chatSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Saved {calories} kcal successfully!'**
  String chatSaveSuccess(Object calories);

  /// No description provided for @chatSaveError.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String chatSaveError(Object error);

  /// No description provided for @chatSaveCaloriesButton.
  ///
  /// In en, this message translates to:
  /// **'Save {calories} kcal burned'**
  String chatSaveCaloriesButton(String calories);

  /// No description provided for @chatAnalyzing.
  ///
  /// In en, this message translates to:
  /// **'Assistant is analyzing...'**
  String get chatAnalyzing;

  /// No description provided for @chatInputHint.
  ///
  /// In en, this message translates to:
  /// **'Ask about health, calories or log a workout (e.g. \"ran 30 minutes\")...'**
  String get chatInputHint;

  /// No description provided for @statsTitle.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statsTitle;

  /// No description provided for @statsNutritionThisWeek.
  ///
  /// In en, this message translates to:
  /// **'Nutrition this week'**
  String get statsNutritionThisWeek;

  /// No description provided for @statsDailyIntake.
  ///
  /// In en, this message translates to:
  /// **'Daily calorie intake'**
  String get statsDailyIntake;

  /// No description provided for @statsKcalPerDayAvg.
  ///
  /// In en, this message translates to:
  /// **'{value} kcal/day (avg)'**
  String statsKcalPerDayAvg(Object value);

  /// No description provided for @statsBodyMetrics.
  ///
  /// In en, this message translates to:
  /// **'Body metrics'**
  String get statsBodyMetrics;

  /// No description provided for @statsWeightTrend.
  ///
  /// In en, this message translates to:
  /// **'Weight trend'**
  String get statsWeightTrend;

  /// No description provided for @statsBmiTrend.
  ///
  /// In en, this message translates to:
  /// **'BMI trend'**
  String get statsBmiTrend;

  /// No description provided for @statsWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get statsWeight;

  /// No description provided for @statsHighlights.
  ///
  /// In en, this message translates to:
  /// **'Highlights'**
  String get statsHighlights;

  /// No description provided for @statsAvgIntakeThisWeek.
  ///
  /// In en, this message translates to:
  /// **'Avg Intake This Week'**
  String get statsAvgIntakeThisWeek;

  /// No description provided for @statsDailyAverage.
  ///
  /// In en, this message translates to:
  /// **'Daily average'**
  String get statsDailyAverage;

  /// No description provided for @statsMostBurned.
  ///
  /// In en, this message translates to:
  /// **'Most Burned'**
  String get statsMostBurned;

  /// No description provided for @statsNoData.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get statsNoData;

  /// No description provided for @statsWeeklyAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly AI analysis'**
  String get statsWeeklyAiTitle;

  /// No description provided for @statsWeeklyAiSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Personalized insights & advice from your 7-day data'**
  String get statsWeeklyAiSubtitle;

  /// No description provided for @statsCannotAnalyze.
  ///
  /// In en, this message translates to:
  /// **'Unable to analyze'**
  String get statsCannotAnalyze;

  /// No description provided for @statsWeeklyAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Weekly analysis'**
  String get statsWeeklyAnalysis;

  /// No description provided for @statsOutOf100.
  ///
  /// In en, this message translates to:
  /// **'/ 100 pts'**
  String get statsOutOf100;

  /// No description provided for @statsNextWeekAdvice.
  ///
  /// In en, this message translates to:
  /// **'Advice for next week'**
  String get statsNextWeekAdvice;

  /// No description provided for @statsSetGoalWeightHint.
  ///
  /// In en, this message translates to:
  /// **'Set a target weight in Profile → Goals & Activity level to see your progress %.'**
  String get statsSetGoalWeightHint;

  /// No description provided for @statsStatusExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get statsStatusExcellent;

  /// No description provided for @statsStatusGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get statsStatusGood;

  /// No description provided for @statsStatusFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get statsStatusFair;

  /// No description provided for @statsStatusStarting.
  ///
  /// In en, this message translates to:
  /// **'Just started'**
  String get statsStatusStarting;

  /// No description provided for @statsGoalKg.
  ///
  /// In en, this message translates to:
  /// **'Goal: {value}kg'**
  String statsGoalKg(Object value);

  /// No description provided for @homeDowMon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get homeDowMon;

  /// No description provided for @homeDowTue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get homeDowTue;

  /// No description provided for @homeDowWed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get homeDowWed;

  /// No description provided for @homeDowThu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get homeDowThu;

  /// No description provided for @homeDowFri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get homeDowFri;

  /// No description provided for @homeDowSat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get homeDowSat;

  /// No description provided for @homeDowSun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get homeDowSun;

  /// No description provided for @homeWeekdayMonday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get homeWeekdayMonday;

  /// No description provided for @homeWeekdayTuesday.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get homeWeekdayTuesday;

  /// No description provided for @homeWeekdayWednesday.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get homeWeekdayWednesday;

  /// No description provided for @homeWeekdayThursday.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get homeWeekdayThursday;

  /// No description provided for @homeWeekdayFriday.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get homeWeekdayFriday;

  /// No description provided for @homeWeekdaySaturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get homeWeekdaySaturday;

  /// No description provided for @homeWeekdaySunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get homeWeekdaySunday;

  /// No description provided for @homeCaloriesIn.
  ///
  /// In en, this message translates to:
  /// **'Calories in'**
  String get homeCaloriesIn;

  /// No description provided for @homeCaloriesBurned.
  ///
  /// In en, this message translates to:
  /// **'Calories burned'**
  String get homeCaloriesBurned;

  /// No description provided for @homeDayTarget.
  ///
  /// In en, this message translates to:
  /// **'Target that day'**
  String get homeDayTarget;

  /// No description provided for @homeWelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back 👋'**
  String get homeWelcomeBack;

  /// No description provided for @homeDefaultUser.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get homeDefaultUser;

  /// No description provided for @homeSyncTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sync data'**
  String get homeSyncTooltip;

  /// No description provided for @homeSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing data with the server and your wearable...'**
  String get homeSyncing;

  /// No description provided for @homeSyncSuccess.
  ///
  /// In en, this message translates to:
  /// **'Sync complete! Your calorie stats have been refreshed.'**
  String get homeSyncSuccess;

  /// No description provided for @homeSyncError.
  ///
  /// In en, this message translates to:
  /// **'Sync error: {error}'**
  String homeSyncError(Object error);

  /// No description provided for @homeTodayGoal.
  ///
  /// In en, this message translates to:
  /// **'Today\'s goal'**
  String get homeTodayGoal;

  /// No description provided for @homeKcalInToday.
  ///
  /// In en, this message translates to:
  /// **'kcal consumed today'**
  String get homeKcalInToday;

  /// No description provided for @homeBmiNone.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get homeBmiNone;

  /// No description provided for @homeBmiTitle.
  ///
  /// In en, this message translates to:
  /// **'Your BMI'**
  String get homeBmiTitle;

  /// No description provided for @homeBmiUnderweight.
  ///
  /// In en, this message translates to:
  /// **'Underweight'**
  String get homeBmiUnderweight;

  /// No description provided for @homeBmiNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get homeBmiNormal;

  /// No description provided for @homeBmiOverweightMild.
  ///
  /// In en, this message translates to:
  /// **'Slightly overweight'**
  String get homeBmiOverweightMild;

  /// No description provided for @homeBmiObese1.
  ///
  /// In en, this message translates to:
  /// **'Obese (class 1)'**
  String get homeBmiObese1;

  /// No description provided for @homeBmiObese2.
  ///
  /// In en, this message translates to:
  /// **'Obese (class 2)'**
  String get homeBmiObese2;

  /// No description provided for @homeBmiOverweight.
  ///
  /// In en, this message translates to:
  /// **'Overweight'**
  String get homeBmiOverweight;

  /// No description provided for @homeBmiObese.
  ///
  /// In en, this message translates to:
  /// **'Obese'**
  String get homeBmiObese;

  /// No description provided for @homeBmiNoHeightWeight.
  ///
  /// In en, this message translates to:
  /// **'Height/weight not set'**
  String get homeBmiNoHeightWeight;

  /// No description provided for @homeCaloriesBurnedToday.
  ///
  /// In en, this message translates to:
  /// **'Calories burned today'**
  String get homeCaloriesBurnedToday;

  /// No description provided for @homeBurnTarget.
  ///
  /// In en, this message translates to:
  /// **'Goal: {target} kcal/day'**
  String homeBurnTarget(int target);

  /// No description provided for @homeBurning.
  ///
  /// In en, this message translates to:
  /// **'On fire!'**
  String get homeBurning;

  /// No description provided for @homeWaterTitle.
  ///
  /// In en, this message translates to:
  /// **'Water intake today'**
  String get homeWaterTitle;

  /// No description provided for @homeWaterGoalReached.
  ///
  /// In en, this message translates to:
  /// **'You hit today\'s goal! 🎉'**
  String get homeWaterGoalReached;

  /// No description provided for @homeWaterRemaining.
  ///
  /// In en, this message translates to:
  /// **'{liters} L left to reach your goal.'**
  String homeWaterRemaining(String liters);

  /// No description provided for @homeUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get homeUndo;

  /// No description provided for @homeStepsTitle.
  ///
  /// In en, this message translates to:
  /// **'Steps today'**
  String get homeStepsTitle;

  /// No description provided for @homeWalk.
  ///
  /// In en, this message translates to:
  /// **'Walk'**
  String get homeWalk;

  /// No description provided for @homeStepsGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal: 10,000 steps'**
  String get homeStepsGoal;

  /// No description provided for @homeAiDiaryTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Nutrition Diary'**
  String get homeAiDiaryTitle;

  /// No description provided for @homeHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get homeHistory;

  /// No description provided for @homeFoodHint.
  ///
  /// In en, this message translates to:
  /// **'What did you eat today?'**
  String get homeFoodHint;

  /// No description provided for @homeTagBreakfast.
  ///
  /// In en, this message translates to:
  /// **'🥣 Breakfast'**
  String get homeTagBreakfast;

  /// No description provided for @homeTagLunch.
  ///
  /// In en, this message translates to:
  /// **'🥗 Lunch'**
  String get homeTagLunch;

  /// No description provided for @homeTagDinner.
  ///
  /// In en, this message translates to:
  /// **'🥩 Dinner'**
  String get homeTagDinner;

  /// No description provided for @homeTagSnack.
  ///
  /// In en, this message translates to:
  /// **'🍎 Snack'**
  String get homeTagSnack;

  /// No description provided for @homeAiWorkoutTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Workout Diary'**
  String get homeAiWorkoutTitle;

  /// No description provided for @homeWorkoutHint.
  ///
  /// In en, this message translates to:
  /// **'What workout did you do today?'**
  String get homeWorkoutHint;

  /// No description provided for @homeWTagWalk.
  ///
  /// In en, this message translates to:
  /// **'🏃 Walking'**
  String get homeWTagWalk;

  /// No description provided for @homeWTagCycling.
  ///
  /// In en, this message translates to:
  /// **'🚴 Cycling'**
  String get homeWTagCycling;

  /// No description provided for @homeWTagStrength.
  ///
  /// In en, this message translates to:
  /// **'💪 Strength'**
  String get homeWTagStrength;

  /// No description provided for @homeWTagSwim.
  ///
  /// In en, this message translates to:
  /// **'🏊 Swimming'**
  String get homeWTagSwim;

  /// No description provided for @homeWorkoutParseFail.
  ///
  /// In en, this message translates to:
  /// **'Could not analyze the activity. Please be specific, e.g. \"Run 30 minutes\"'**
  String get homeWorkoutParseFail;

  /// No description provided for @homeWorkoutAnalyzeError.
  ///
  /// In en, this message translates to:
  /// **'Workout analysis error: {error}'**
  String homeWorkoutAnalyzeError(Object error);

  /// No description provided for @homeWorkoutFallbackName.
  ///
  /// In en, this message translates to:
  /// **'Workout'**
  String get homeWorkoutFallbackName;

  /// No description provided for @homeGreatJob.
  ///
  /// In en, this message translates to:
  /// **'Great!'**
  String get homeGreatJob;

  /// No description provided for @homeConfirmWorkout.
  ///
  /// In en, this message translates to:
  /// **'Confirm workout'**
  String get homeConfirmWorkout;

  /// No description provided for @homeActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get homeActivity;

  /// No description provided for @homeDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get homeDuration;

  /// No description provided for @homeMinutesValue.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String homeMinutesValue(String minutes);

  /// No description provided for @homeCaloriesBurnedLabel.
  ///
  /// In en, this message translates to:
  /// **'Calories burned'**
  String get homeCaloriesBurnedLabel;

  /// No description provided for @homeWorkoutSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved {calories} kcal successfully!'**
  String homeWorkoutSaved(String calories);

  /// No description provided for @homeSaveError.
  ///
  /// In en, this message translates to:
  /// **'Save error: {error}'**
  String homeSaveError(Object error);

  /// No description provided for @homeSaveToDiary.
  ///
  /// In en, this message translates to:
  /// **'Save to diary'**
  String get homeSaveToDiary;

  /// No description provided for @homeIntakeTrend.
  ///
  /// In en, this message translates to:
  /// **'Calorie intake trend (last 7 days)'**
  String get homeIntakeTrend;

  /// No description provided for @homeNoChartData.
  ///
  /// In en, this message translates to:
  /// **'No chart data yet'**
  String get homeNoChartData;

  /// No description provided for @homeInVsBurn.
  ///
  /// In en, this message translates to:
  /// **'In vs Burn (kcal)'**
  String get homeInVsBurn;

  /// No description provided for @homeNoData.
  ///
  /// In en, this message translates to:
  /// **'No data yet'**
  String get homeNoData;

  /// No description provided for @homeUploadPhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Upload a photo for nutrition analysis'**
  String get homeUploadPhotoTitle;

  /// No description provided for @homeUploadPhotoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose how to add a food photo'**
  String get homeUploadPhotoSubtitle;

  /// No description provided for @homeTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a new photo'**
  String get homeTakePhoto;

  /// No description provided for @homePickFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get homePickFromGallery;

  /// No description provided for @homeImagePickError.
  ///
  /// In en, this message translates to:
  /// **'Error loading image: {error}'**
  String homeImagePickError(Object error);

  /// No description provided for @homeNotFoodWarning.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t recognize food in this image. Please try a clearer photo.'**
  String get homeNotFoodWarning;

  /// No description provided for @homeIngredientBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Ingredient breakdown'**
  String get homeIngredientBreakdown;

  /// No description provided for @homeMealSaved.
  ///
  /// In en, this message translates to:
  /// **'Meal saved successfully!'**
  String get homeMealSaved;

  /// No description provided for @homeMealSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Save failed, please try again: {message}'**
  String homeMealSaveFailed(Object message);

  /// No description provided for @homeWorkoutHistory.
  ///
  /// In en, this message translates to:
  /// **'Workout history'**
  String get homeWorkoutHistory;

  /// No description provided for @homeSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get homeSeeAll;

  /// No description provided for @homeNoWorkoutToday.
  ///
  /// In en, this message translates to:
  /// **'No workout history today'**
  String get homeNoWorkoutToday;

  /// No description provided for @homeWorkoutMinutesDate.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min • {date}'**
  String homeWorkoutMinutesDate(String minutes, String date);

  /// No description provided for @homeTourBmiTitle.
  ///
  /// In en, this message translates to:
  /// **'📊 Your BMI'**
  String get homeTourBmiTitle;

  /// No description provided for @homeTourBmiMsg.
  ///
  /// In en, this message translates to:
  /// **'BMI is calculated automatically from your weight & height, classified by Asian standards. Tap to view your status.'**
  String get homeTourBmiMsg;

  /// No description provided for @homeTourStepsTitle.
  ///
  /// In en, this message translates to:
  /// **'👟 Steps today'**
  String get homeTourStepsTitle;

  /// No description provided for @homeTourStepsMsg.
  ///
  /// In en, this message translates to:
  /// **'Steps sync automatically from Google Fit when you sign in with Google. Goal: 10,000 steps/day.'**
  String get homeTourStepsMsg;

  /// No description provided for @homeTourWaterTitle.
  ///
  /// In en, this message translates to:
  /// **'💧 Water intake today'**
  String get homeTourWaterTitle;

  /// No description provided for @homeTourWaterMsg.
  ///
  /// In en, this message translates to:
  /// **'Tap +250ml / +500ml to log water. Your goal is based on your weight.'**
  String get homeTourWaterMsg;

  /// No description provided for @homeTourAiDiaryTitle.
  ///
  /// In en, this message translates to:
  /// **'📝 AI Nutrition Diary'**
  String get homeTourAiDiaryTitle;

  /// No description provided for @homeTourAiDiaryMsg.
  ///
  /// In en, this message translates to:
  /// **'Type a dish name or upload a PHOTO, and AI will estimate the calories and nutrients.'**
  String get homeTourAiDiaryMsg;

  /// No description provided for @homeTourAiWorkoutTitle.
  ///
  /// In en, this message translates to:
  /// **'🏋️ AI Workout Diary'**
  String get homeTourAiWorkoutTitle;

  /// No description provided for @homeTourAiWorkoutMsg.
  ///
  /// In en, this message translates to:
  /// **'Type the activity you did (e.g. \"run 30 minutes\"), and AI will calculate the calories burned and save it to your stats.'**
  String get homeTourAiWorkoutMsg;

  /// No description provided for @homeTourChatbotTitle.
  ///
  /// In en, this message translates to:
  /// **'🤖 AI Health Assistant'**
  String get homeTourChatbotTitle;

  /// No description provided for @homeTourChatbotMsg.
  ///
  /// In en, this message translates to:
  /// **'A chat bubble to ask anything about health, nutrition and workouts anytime.'**
  String get homeTourChatbotMsg;

  /// No description provided for @homeTourMenuTitle.
  ///
  /// In en, this message translates to:
  /// **'📅 AI Nutrition Menu'**
  String get homeTourMenuTitle;

  /// No description provided for @homeTourMenuMsg.
  ///
  /// In en, this message translates to:
  /// **'Menu tab: let AI design a 7-day diet/vegetarian menu to your taste.'**
  String get homeTourMenuMsg;

  /// No description provided for @homeTourStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'📈 Stats'**
  String get homeTourStatsTitle;

  /// No description provided for @homeTourStatsMsg.
  ///
  /// In en, this message translates to:
  /// **'View charts of calories in/out, weight trend & BMI over 7 days.'**
  String get homeTourStatsMsg;

  /// No description provided for @homeTourProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'👤 Profile'**
  String get homeTourProfileTitle;

  /// No description provided for @homeTourProfileMsg.
  ///
  /// In en, this message translates to:
  /// **'Update your profile, set calorie goals, health record, calorie prediction and settings.'**
  String get homeTourProfileMsg;

  /// No description provided for @homeTourSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get homeTourSkip;

  /// No description provided for @homeNotifNutritionTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s nutrition'**
  String get homeNotifNutritionTitle;

  /// No description provided for @homeNotifNutritionLogged.
  ///
  /// In en, this message translates to:
  /// **'You\'ve consumed {intake}/{target} kcal today.'**
  String homeNotifNutritionLogged(int intake, int target);

  /// No description provided for @homeNotifNutritionRemaining.
  ///
  /// In en, this message translates to:
  /// **'{remaining} kcal left to reach your goal.'**
  String homeNotifNutritionRemaining(int remaining);

  /// No description provided for @homeNotifNutritionGoalMet.
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached/exceeded your goal!'**
  String get homeNotifNutritionGoalMet;

  /// No description provided for @homeNotifNutritionEmpty.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t logged any meals today. Use the AI Diary to get started!'**
  String get homeNotifNutritionEmpty;

  /// No description provided for @homeToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get homeToday;

  /// No description provided for @homeNotifFitSynced.
  ///
  /// In en, this message translates to:
  /// **'Synced: {steps} steps • {calories} kcal burned today.'**
  String homeNotifFitSynced(int steps, int calories);

  /// No description provided for @homeNotifFitEmpty.
  ///
  /// In en, this message translates to:
  /// **'No Google Fit data today. Sign in with Google to sync your steps.'**
  String get homeNotifFitEmpty;

  /// No description provided for @homeJustUpdated.
  ///
  /// In en, this message translates to:
  /// **'Just updated'**
  String get homeJustUpdated;

  /// No description provided for @homeNotifWaterTitle.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get homeNotifWaterTitle;

  /// No description provided for @homeNotifWaterLogged.
  ///
  /// In en, this message translates to:
  /// **'You\'ve drunk {current}L / {target}L today.'**
  String homeNotifWaterLogged(String current, String target);

  /// No description provided for @homeNotifWaterDrinkMore.
  ///
  /// In en, this message translates to:
  /// **'Drink more to reach your goal!'**
  String get homeNotifWaterDrinkMore;

  /// No description provided for @homeNotifWaterEnough.
  ///
  /// In en, this message translates to:
  /// **'Great, you\'re well hydrated!'**
  String get homeNotifWaterEnough;

  /// No description provided for @homeNotifWaterEmpty.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t drunk any water today. Tap +250ml on the Water card to log it.'**
  String get homeNotifWaterEmpty;

  /// No description provided for @homeNotifGoalMetTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily goal reached'**
  String get homeNotifGoalMetTitle;

  /// No description provided for @homeNotifGoalMetMsg.
  ///
  /// In en, this message translates to:
  /// **'Excellent! Your calorie intake today is right on target 🌟.'**
  String get homeNotifGoalMetMsg;

  /// No description provided for @homeNotifStreakTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep it up'**
  String get homeNotifStreakTitle;

  /// No description provided for @homeNotifStreakMsg.
  ///
  /// In en, this message translates to:
  /// **'You\'ve logged meals {days} days in a row! Keep it going 💪.'**
  String homeNotifStreakMsg(int days);

  /// No description provided for @homeStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get homeStreak;

  /// No description provided for @homeNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get homeNotifications;

  /// No description provided for @homeMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get homeMarkAllRead;

  /// No description provided for @homeAllRead.
  ///
  /// In en, this message translates to:
  /// **'All caught up'**
  String get homeAllRead;

  /// No description provided for @homeAllMarkedRead.
  ///
  /// In en, this message translates to:
  /// **'All notifications marked as read'**
  String get homeAllMarkedRead;

  /// No description provided for @activitySedentary.
  ///
  /// In en, this message translates to:
  /// **'Sedentary (mostly sitting)'**
  String get activitySedentary;

  /// No description provided for @activityLight.
  ///
  /// In en, this message translates to:
  /// **'Light (1-3 days/week)'**
  String get activityLight;

  /// No description provided for @activityModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate (3-5 days/week)'**
  String get activityModerate;

  /// No description provided for @activityActive.
  ///
  /// In en, this message translates to:
  /// **'Active (6-7 days/week)'**
  String get activityActive;

  /// No description provided for @activityVeryActive.
  ///
  /// In en, this message translates to:
  /// **'Very active / heavy labor'**
  String get activityVeryActive;

  /// No description provided for @goalLose.
  ///
  /// In en, this message translates to:
  /// **'Lose weight'**
  String get goalLose;

  /// No description provided for @goalMaintain.
  ///
  /// In en, this message translates to:
  /// **'Maintain weight'**
  String get goalMaintain;

  /// No description provided for @goalGain.
  ///
  /// In en, this message translates to:
  /// **'Gain weight'**
  String get goalGain;

  /// No description provided for @termsHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use & Privacy Policy'**
  String get termsHeaderTitle;

  /// No description provided for @termsLastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated: May 2026'**
  String get termsLastUpdated;

  /// No description provided for @termsThankYou.
  ///
  /// In en, this message translates to:
  /// **'Thank you for trusting HealthAI!'**
  String get termsThankYou;

  /// No description provided for @termsSection1Title.
  ///
  /// In en, this message translates to:
  /// **'Purpose of Use & Medical Disclaimer'**
  String get termsSection1Title;

  /// No description provided for @termsSection1Body.
  ///
  /// In en, this message translates to:
  /// **'HealthAI provides statistics, calorie tracking and workout-habit analysis. We do not provide professional medical advice. Please consult a doctor before changing your diet or exercise routine.'**
  String get termsSection1Body;

  /// No description provided for @termsSection2Title.
  ///
  /// In en, this message translates to:
  /// **'Data Collection & Processing'**
  String get termsSection2Title;

  /// No description provided for @termsSection2Body.
  ///
  /// In en, this message translates to:
  /// **'The app collects your height, weight, gender and age to personalize your BMI and energy expenditure. Workout data is entered manually or synced directly via the Google Fit API.'**
  String get termsSection2Body;

  /// No description provided for @termsSection3Title.
  ///
  /// In en, this message translates to:
  /// **'Third-Party Security Commitment (Google API Services)'**
  String get termsSection3Title;

  /// No description provided for @termsSection3Body.
  ///
  /// In en, this message translates to:
  /// **'Google Fit access information fully complies with the Google API Services User Data Policy. We do not share your health data with any third party, except for local processing on your device and the app\'s secure servers.'**
  String get termsSection3Body;

  /// No description provided for @termsSection4Title.
  ///
  /// In en, this message translates to:
  /// **'User Control'**
  String get termsSection4Title;

  /// No description provided for @termsSection4Body.
  ///
  /// In en, this message translates to:
  /// **'You have the right to disconnect Google Fit, modify, or permanently delete your personal information at any time through the app settings.'**
  String get termsSection4Body;

  /// No description provided for @termsSection5Title.
  ///
  /// In en, this message translates to:
  /// **'Contact & Feedback'**
  String get termsSection5Title;

  /// No description provided for @termsSection5Body.
  ///
  /// In en, this message translates to:
  /// **'Please send any feedback to our support email: support@healthai.vn or via the Feedback section in the app.'**
  String get termsSection5Body;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'Workout History'**
  String get historyTitle;

  /// No description provided for @historySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search workouts...'**
  String get historySearchHint;

  /// No description provided for @historyFilterByDate.
  ///
  /// In en, this message translates to:
  /// **'Filter by date'**
  String get historyFilterByDate;

  /// No description provided for @historyDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date: {date}'**
  String historyDateLabel(Object date);

  /// No description provided for @historyDurationLine.
  ///
  /// In en, this message translates to:
  /// **'{duration} min • {info}'**
  String historyDurationLine(Object duration, Object info);

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No workout data yet'**
  String get historyEmpty;

  /// No description provided for @historyNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matching results'**
  String get historyNoResults;

  /// No description provided for @onboardingWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to HealthAI!'**
  String get onboardingWelcome;

  /// No description provided for @onboardingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tell us a bit about yourself to personalize your calorie goal and health plan.'**
  String get onboardingSubtitle;

  /// No description provided for @onboardingHeightHint.
  ///
  /// In en, this message translates to:
  /// **'Enter height 50 - 260 cm'**
  String get onboardingHeightHint;

  /// No description provided for @onboardingHeightRange.
  ///
  /// In en, this message translates to:
  /// **'Height must be 50 - 260 cm'**
  String get onboardingHeightRange;

  /// No description provided for @onboardingWeightHint.
  ///
  /// In en, this message translates to:
  /// **'Enter weight 20 - 400 kg'**
  String get onboardingWeightHint;

  /// No description provided for @onboardingWeightRange.
  ///
  /// In en, this message translates to:
  /// **'Weight must be 20 - 400 kg'**
  String get onboardingWeightRange;

  /// No description provided for @onboardingYourGoal.
  ///
  /// In en, this message translates to:
  /// **'Your goal'**
  String get onboardingYourGoal;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'GET STARTED'**
  String get onboardingStart;

  /// No description provided for @onboardingSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save your information. Please try again.'**
  String get onboardingSaveError;

  /// No description provided for @recordsTitle.
  ///
  /// In en, this message translates to:
  /// **'Health Profile'**
  String get recordsTitle;

  /// No description provided for @recordsBmiUndefined.
  ///
  /// In en, this message translates to:
  /// **'Undefined'**
  String get recordsBmiUndefined;

  /// No description provided for @recordsBmiUnderweight.
  ///
  /// In en, this message translates to:
  /// **'Underweight'**
  String get recordsBmiUnderweight;

  /// No description provided for @recordsBmiNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get recordsBmiNormal;

  /// No description provided for @recordsBmiOverweight.
  ///
  /// In en, this message translates to:
  /// **'Overweight'**
  String get recordsBmiOverweight;

  /// No description provided for @recordsBmiObeseI.
  ///
  /// In en, this message translates to:
  /// **'Obese (class I)'**
  String get recordsBmiObeseI;

  /// No description provided for @recordsBmiObeseII.
  ///
  /// In en, this message translates to:
  /// **'Obese (class II)'**
  String get recordsBmiObeseII;

  /// No description provided for @recordsUpdateWeight.
  ///
  /// In en, this message translates to:
  /// **'Update Weight'**
  String get recordsUpdateWeight;

  /// No description provided for @recordsCurrentWeight.
  ///
  /// In en, this message translates to:
  /// **'Current weight'**
  String get recordsCurrentWeight;

  /// No description provided for @recordsNoData.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get recordsNoData;

  /// No description provided for @recordsCalorieTarget.
  ///
  /// In en, this message translates to:
  /// **'Daily calorie target'**
  String get recordsCalorieTarget;

  /// No description provided for @recordsWeightTrendKg.
  ///
  /// In en, this message translates to:
  /// **'Weight trend (kg)'**
  String get recordsWeightTrendKg;

  /// No description provided for @recordsNeedTwo.
  ///
  /// In en, this message translates to:
  /// **'At least 2 measurements are needed to show the chart.'**
  String get recordsNeedTwo;

  /// No description provided for @recordsHistoryCount.
  ///
  /// In en, this message translates to:
  /// **'Measurement history ({count})'**
  String recordsHistoryCount(int count);

  /// No description provided for @recordsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No measurements yet. Tap \"Update Weight\" to start tracking.'**
  String get recordsEmpty;

  /// No description provided for @recordsDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete record?'**
  String get recordsDeleteTitle;

  /// No description provided for @recordsDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this measurement?'**
  String get recordsDeleteConfirm;

  /// No description provided for @recordsSavedWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight saved!'**
  String get recordsSavedWeight;

  /// No description provided for @recordsErrorFallback.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get recordsErrorFallback;

  /// No description provided for @recordsEnterValidNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number'**
  String get recordsEnterValidNumber;

  /// No description provided for @recordsWeightRange.
  ///
  /// In en, this message translates to:
  /// **'From 20 to 400 kg'**
  String get recordsWeightRange;

  /// No description provided for @recordsHeightRange.
  ///
  /// In en, this message translates to:
  /// **'From 50 to 260 cm'**
  String get recordsHeightRange;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join the HealthAI community today'**
  String get registerSubtitle;

  /// No description provided for @registerFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get registerFullName;

  /// No description provided for @registerConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get registerConfirmPassword;

  /// No description provided for @registerSubmit.
  ///
  /// In en, this message translates to:
  /// **'SIGN UP'**
  String get registerSubmit;

  /// No description provided for @registerHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get registerHaveAccount;

  /// No description provided for @registerBirthDate.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get registerBirthDate;

  /// No description provided for @registerBirthDateRequired.
  ///
  /// In en, this message translates to:
  /// **'Please select your date of birth'**
  String get registerBirthDateRequired;

  /// No description provided for @registerGenderRequired.
  ///
  /// In en, this message translates to:
  /// **'Please select a gender'**
  String get registerGenderRequired;

  /// No description provided for @registerFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter {field}'**
  String registerFieldRequired(Object field);

  /// No description provided for @registerPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match!'**
  String get registerPasswordMismatch;

  /// No description provided for @registerSuccess.
  ///
  /// In en, this message translates to:
  /// **'Registration successful! Please sign in.'**
  String get registerSuccess;

  /// No description provided for @registerUnknownError.
  ///
  /// In en, this message translates to:
  /// **'Unknown error'**
  String get registerUnknownError;

  /// No description provided for @walkTitle.
  ///
  /// In en, this message translates to:
  /// **'Start Walking'**
  String get walkTitle;

  /// No description provided for @walkSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Steps are counted only while this screen is open (not in the background). Keep your phone with you while walking.'**
  String get walkSubtitle;

  /// No description provided for @walkPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'The browser denied access to motion sensors. On iPhone: Settings > Safari > enable \"Motion & Orientation\", then try again.'**
  String get walkPermissionDenied;

  /// No description provided for @walkStepsUnit.
  ///
  /// In en, this message translates to:
  /// **'steps'**
  String get walkStepsUnit;

  /// No description provided for @walkTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get walkTime;

  /// No description provided for @walkDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get walkDistance;

  /// No description provided for @walkCalories.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get walkCalories;

  /// No description provided for @walkStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get walkStart;

  /// No description provided for @walkFinishSave.
  ///
  /// In en, this message translates to:
  /// **'Finish & Save'**
  String get walkFinishSave;

  /// No description provided for @walkNoSteps.
  ///
  /// In en, this message translates to:
  /// **'No steps recorded yet. Walk a bit and try again.'**
  String get walkNoSteps;

  /// No description provided for @walkActivityName.
  ///
  /// In en, this message translates to:
  /// **'Walking ({steps} steps, counted via sensor)'**
  String walkActivityName(Object steps);

  /// No description provided for @walkSavedResult.
  ///
  /// In en, this message translates to:
  /// **'Walk saved: {steps} steps, {calories} kcal!'**
  String walkSavedResult(Object steps, Object calories);

  /// No description provided for @walkSaveError.
  ///
  /// In en, this message translates to:
  /// **'Save error: {error}'**
  String walkSaveError(Object error);

  /// No description provided for @healthPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Personal Plan'**
  String get healthPlanTitle;

  /// No description provided for @healthPlanEmpty.
  ///
  /// In en, this message translates to:
  /// **'No plan yet'**
  String get healthPlanEmpty;

  /// No description provided for @healthPlanEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ask the AI to create a plan for you.'**
  String get healthPlanEmptySubtitle;

  /// No description provided for @healthPlanCreateNow.
  ///
  /// In en, this message translates to:
  /// **'Create plan now'**
  String get healthPlanCreateNow;

  /// No description provided for @healthPlanTab7DayMenu.
  ///
  /// In en, this message translates to:
  /// **'7-Day Menu'**
  String get healthPlanTab7DayMenu;

  /// No description provided for @healthPlanTabWorkout.
  ///
  /// In en, this message translates to:
  /// **'Workout Schedule'**
  String get healthPlanTabWorkout;

  /// No description provided for @healthPlanAdvice.
  ///
  /// In en, this message translates to:
  /// **'Advice: {status}'**
  String healthPlanAdvice(Object status);

  /// No description provided for @healthPlanDefaultAdvice.
  ///
  /// In en, this message translates to:
  /// **'Based on your body metrics, the AI has designed an optimal plan.'**
  String get healthPlanDefaultAdvice;

  /// No description provided for @healthPlanDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'This AI-suggested menu is for reference only and does not replace advice from a doctor or nutritionist. Please adjust it to your personal health condition.'**
  String get healthPlanDisclaimer;

  /// No description provided for @healthPlanDayLabel.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String healthPlanDayLabel(Object day);

  /// No description provided for @healthPlanViewDetail.
  ///
  /// In en, this message translates to:
  /// **'View detailed menu'**
  String get healthPlanViewDetail;

  /// No description provided for @healthPlanBreakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get healthPlanBreakfast;

  /// No description provided for @healthPlanLunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get healthPlanLunch;

  /// No description provided for @healthPlanSnack.
  ///
  /// In en, this message translates to:
  /// **'Snack'**
  String get healthPlanSnack;

  /// No description provided for @healthPlanDinner.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get healthPlanDinner;

  /// No description provided for @healthPlanExerciseFallback.
  ///
  /// In en, this message translates to:
  /// **'Exercise'**
  String get healthPlanExerciseFallback;

  /// No description provided for @healthPlanSetsReps.
  ///
  /// In en, this message translates to:
  /// **'{sets} sets x {reps} reps • {benefit}'**
  String healthPlanSetsReps(Object sets, Object reps, Object benefit);

  /// No description provided for @mainNavHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get mainNavHome;

  /// No description provided for @mainNavMenu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get mainNavMenu;

  /// No description provided for @mainNavStats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get mainNavStats;

  /// No description provided for @mainNavProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get mainNavProfile;

  /// No description provided for @mainClearChatTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear conversation'**
  String get mainClearChatTooltip;

  /// No description provided for @mainWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Hi 👋 I\'m your AI Health Assistant!\n\nI can advise on nutrition, suggest workouts, or log a workout for you (e.g. \"I just ran for 30 minutes\"). What can I help you with today?'**
  String get mainWelcomeBody;

  /// No description provided for @mainQuickSuggestions.
  ///
  /// In en, this message translates to:
  /// **'Quick suggestions:'**
  String get mainQuickSuggestions;

  /// No description provided for @mainSuggestion1.
  ///
  /// In en, this message translates to:
  /// **'What should I eat to lose weight?'**
  String get mainSuggestion1;

  /// No description provided for @mainSuggestion2.
  ///
  /// In en, this message translates to:
  /// **'Suggest workouts for beginners'**
  String get mainSuggestion2;

  /// No description provided for @mainSuggestion3.
  ///
  /// In en, this message translates to:
  /// **'I just ran for 30 minutes'**
  String get mainSuggestion3;

  /// No description provided for @mainAssistantReplying.
  ///
  /// In en, this message translates to:
  /// **'Assistant is replying...'**
  String get mainAssistantReplying;

  /// No description provided for @mainChatHint.
  ///
  /// In en, this message translates to:
  /// **'Ask the AI...'**
  String get mainChatHint;

  /// No description provided for @menuGenerate7DayWithAI.
  ///
  /// In en, this message translates to:
  /// **'Generate a 7-day menu with AI'**
  String get menuGenerate7DayWithAI;

  /// No description provided for @menuBannerBmiAdvice.
  ///
  /// In en, this message translates to:
  /// **'Recommending based on your current BMI: {bmi}'**
  String menuBannerBmiAdvice(String bmi);

  /// No description provided for @menuBannerNoPlanAdvice.
  ///
  /// In en, this message translates to:
  /// **'Create your personal menu by tapping the \"Generate AI menu\" button below!'**
  String get menuBannerNoPlanAdvice;

  /// No description provided for @menuBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Nutrition Menu'**
  String get menuBannerTitle;

  /// No description provided for @menuToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get menuToday;

  /// No description provided for @menuThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get menuThisWeek;

  /// No description provided for @menuNoMealsToday.
  ///
  /// In en, this message translates to:
  /// **'No menu for today yet.'**
  String get menuNoMealsToday;

  /// No description provided for @menuNoMealsTodayHint.
  ///
  /// In en, this message translates to:
  /// **'Tap Generate AI Menu below!'**
  String get menuNoMealsTodayHint;

  /// No description provided for @menuMealPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Meal Plan'**
  String get menuMealPlanTitle;

  /// No description provided for @menuPlanTotalKcal.
  ///
  /// In en, this message translates to:
  /// **'Plan total: {calories} kcal'**
  String menuPlanTotalKcal(int calories);

  /// No description provided for @menuRegeneratingMeals.
  ///
  /// In en, this message translates to:
  /// **'AI is regenerating the menu...'**
  String get menuRegeneratingMeals;

  /// No description provided for @menuRegenerateRemaining.
  ///
  /// In en, this message translates to:
  /// **'Regenerate the menu for the remaining meals'**
  String get menuRegenerateRemaining;

  /// No description provided for @menuAllMealsLogged.
  ///
  /// In en, this message translates to:
  /// **'You\'ve already logged all of today\'s meals, there are no meals left to regenerate!'**
  String get menuAllMealsLogged;

  /// No description provided for @menuRegeneratingFor.
  ///
  /// In en, this message translates to:
  /// **'AI is regenerating the menu for: {meals}...'**
  String menuRegeneratingFor(String meals);

  /// No description provided for @menuRegenerateSuccess.
  ///
  /// In en, this message translates to:
  /// **'The menu for the remaining meals has been regenerated!'**
  String get menuRegenerateSuccess;

  /// No description provided for @menuRegenerateError.
  ///
  /// In en, this message translates to:
  /// **'Error regenerating menu: {error}'**
  String menuRegenerateError(Object error);

  /// No description provided for @menuNoWeeklyPlan.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t created a 7-day menu with AI yet'**
  String get menuNoWeeklyPlan;

  /// No description provided for @menuCreateMenuNow.
  ///
  /// In en, this message translates to:
  /// **'Create Menu Now'**
  String get menuCreateMenuNow;

  /// No description provided for @menuWeeklyPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'7-Day AI Menu'**
  String get menuWeeklyPlanTitle;

  /// No description provided for @menuNutritionMenu.
  ///
  /// In en, this message translates to:
  /// **'Nutrition menu'**
  String get menuNutritionMenu;

  /// No description provided for @menuMacros.
  ///
  /// In en, this message translates to:
  /// **'Carbs: {carbs}g • Protein: {protein}g • Fat: {fat}g'**
  String menuMacros(Object carbs, Object protein, Object fat);

  /// No description provided for @menuMacrosUpdating.
  ///
  /// In en, this message translates to:
  /// **'Nutrition information is being updated'**
  String get menuMacrosUpdating;

  /// No description provided for @menuMealDefault.
  ///
  /// In en, this message translates to:
  /// **'Meal'**
  String get menuMealDefault;

  /// No description provided for @menuDishDefault.
  ///
  /// In en, this message translates to:
  /// **'Dish'**
  String get menuDishDefault;

  /// No description provided for @menuServingSize.
  ///
  /// In en, this message translates to:
  /// **'⚖️ Serving: {size}'**
  String menuServingSize(Object size);

  /// No description provided for @menuDeleteDishTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete dish'**
  String get menuDeleteDishTitle;

  /// No description provided for @menuDeleteDishConfirmDay.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this {mealType} meal for {dayName}?'**
  String menuDeleteDishConfirmDay(Object mealType, Object dayName);

  /// No description provided for @menuDeleteDishConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this {mealType} meal?'**
  String menuDeleteDishConfirm(Object mealType);

  /// No description provided for @menuSelectDishFirst.
  ///
  /// In en, this message translates to:
  /// **'Please customize and select a dish before adding it to your journal!'**
  String get menuSelectDishFirst;

  /// No description provided for @menuLoggingMeal.
  ///
  /// In en, this message translates to:
  /// **'Logging \"{name}\" to today\'s food journal...'**
  String menuLoggingMeal(Object name);

  /// No description provided for @menuLoggedMeal.
  ///
  /// In en, this message translates to:
  /// **'Logged {mealType} meal: {name} to today\'s journal!'**
  String menuLoggedMeal(Object mealType, Object name);

  /// No description provided for @menuLogMealError.
  ///
  /// In en, this message translates to:
  /// **'Error logging meal: {error}'**
  String menuLogMealError(Object error);

  /// No description provided for @menuCustomizeMealTitle.
  ///
  /// In en, this message translates to:
  /// **'Customize meal'**
  String get menuCustomizeMealTitle;

  /// No description provided for @menuChangeMealFor.
  ///
  /// In en, this message translates to:
  /// **'Change the dish for the {mealType} meal:'**
  String menuChangeMealFor(Object mealType);

  /// No description provided for @menuEnterDishHint.
  ///
  /// In en, this message translates to:
  /// **'Enter a dish name...'**
  String get menuEnterDishHint;

  /// No description provided for @menuAiAnalyzing.
  ///
  /// In en, this message translates to:
  /// **'🤖 AI is analyzing nutrition...'**
  String get menuAiAnalyzing;

  /// No description provided for @menuAnalysisComplete.
  ///
  /// In en, this message translates to:
  /// **'✅ Analysis complete: {name}'**
  String menuAnalysisComplete(Object name);

  /// No description provided for @menuActualServing.
  ///
  /// In en, this message translates to:
  /// **'Actual portion:'**
  String get menuActualServing;

  /// No description provided for @menuPortionHalf.
  ///
  /// In en, this message translates to:
  /// **'x0.5 (Half)'**
  String get menuPortionHalf;

  /// No description provided for @menuPortionStandard.
  ///
  /// In en, this message translates to:
  /// **'x1.0 (Standard)'**
  String get menuPortionStandard;

  /// No description provided for @menuPortionMore.
  ///
  /// In en, this message translates to:
  /// **'x1.5 (Large)'**
  String get menuPortionMore;

  /// No description provided for @menuPortionDouble.
  ///
  /// In en, this message translates to:
  /// **'x2.0 (Double)'**
  String get menuPortionDouble;

  /// No description provided for @menuOriginalServing.
  ///
  /// In en, this message translates to:
  /// **'Original serving: {size}'**
  String menuOriginalServing(Object size);

  /// No description provided for @menuEnergyKcal.
  ///
  /// In en, this message translates to:
  /// **'Energy: {calories} kcal'**
  String menuEnergyKcal(int calories);

  /// No description provided for @menuMacrosDecimal.
  ///
  /// In en, this message translates to:
  /// **'Carbs: {carbs}g • Protein: {protein}g • Fat: {fat}g'**
  String menuMacrosDecimal(Object carbs, Object protein, Object fat);

  /// No description provided for @menuNotValidFood.
  ///
  /// In en, this message translates to:
  /// **'This isn\'t a valid food or drink. Please enter it again!'**
  String get menuNotValidFood;

  /// No description provided for @menuCannotAnalyze.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t analyze this dish. Please try again!'**
  String get menuCannotAnalyze;

  /// No description provided for @menuCheckWithAI.
  ///
  /// In en, this message translates to:
  /// **'Check with AI'**
  String get menuCheckWithAI;

  /// No description provided for @menuUpdatingSyncing.
  ///
  /// In en, this message translates to:
  /// **'Updating menu and syncing data...'**
  String get menuUpdatingSyncing;

  /// No description provided for @menuSyncedMealUpdated.
  ///
  /// In en, this message translates to:
  /// **'Synced and updated the {mealType} meal to \"{name}\"!'**
  String menuSyncedMealUpdated(Object mealType, Object name);

  /// No description provided for @menuSyncError.
  ///
  /// In en, this message translates to:
  /// **'Error syncing menu: {error}'**
  String menuSyncError(Object error);

  /// No description provided for @menuAiAssistantTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Menu Setup Assistant'**
  String get menuAiAssistantTitle;

  /// No description provided for @menuProfileAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Your profile analysis'**
  String get menuProfileAnalysis;

  /// No description provided for @menuCurrentBmi.
  ///
  /// In en, this message translates to:
  /// **'Current BMI'**
  String get menuCurrentBmi;

  /// No description provided for @menuBmiBalanced.
  ///
  /// In en, this message translates to:
  /// **'{bmi} · Balanced'**
  String menuBmiBalanced(Object bmi);

  /// No description provided for @menuSuggestedGoal.
  ///
  /// In en, this message translates to:
  /// **'Suggested goal'**
  String get menuSuggestedGoal;

  /// No description provided for @menuGoalMaintain.
  ///
  /// In en, this message translates to:
  /// **'Maintain & build muscle, lose fat'**
  String get menuGoalMaintain;

  /// No description provided for @menuAllergyPrompt.
  ///
  /// In en, this message translates to:
  /// **'Do you have any allergies or foods to avoid? Let the AI know to design the best 7-day menu for you.'**
  String get menuAllergyPrompt;

  /// No description provided for @menuAllergyHint.
  ///
  /// In en, this message translates to:
  /// **'E.g.: \"I\'m allergic to seafood\", \"I\'m vegetarian\"...'**
  String get menuAllergyHint;

  /// No description provided for @menuDesigningPlan.
  ///
  /// In en, this message translates to:
  /// **'AI is designing a 7-day menu tailored to you...'**
  String get menuDesigningPlan;

  /// No description provided for @menuPlanCreatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your 7-day menu has been created by AI successfully!'**
  String get menuPlanCreatedSuccess;

  /// No description provided for @menuCreatePlanError.
  ///
  /// In en, this message translates to:
  /// **'Error creating menu: {error}'**
  String menuCreatePlanError(Object error);

  /// No description provided for @guideTitle.
  ///
  /// In en, this message translates to:
  /// **'User Guide'**
  String get guideTitle;

  /// No description provided for @guideQuickTourButton.
  ///
  /// In en, this message translates to:
  /// **'Quick Explore (Interactive Tour)'**
  String get guideQuickTourButton;

  /// No description provided for @guideCard1Title.
  ///
  /// In en, this message translates to:
  /// **'1. AI Health Assistant'**
  String get guideCard1Title;

  /// No description provided for @guideCard1Desc.
  ///
  /// In en, this message translates to:
  /// **'Chat, analyze & log with AI'**
  String get guideCard1Desc;

  /// No description provided for @guideCard1Step1.
  ///
  /// In en, this message translates to:
  /// **'Direct chat: Tap the round Robot bubble in the corner of the screen to ask about health, nutrition and workouts.'**
  String get guideCard1Step1;

  /// No description provided for @guideCard1Step2.
  ///
  /// In en, this message translates to:
  /// **'Log a workout by voice: Type \"I just ran for 30 minutes\" and the AI calculates the calories burned and offers a \"Save\" button to your log.'**
  String get guideCard1Step2;

  /// No description provided for @guideCard1Step3.
  ///
  /// In en, this message translates to:
  /// **'Save to log: Tap \"Save\" on the AI\'s bubble to sync the calories into your statistics chart.'**
  String get guideCard1Step3;

  /// No description provided for @guideCard2Title.
  ///
  /// In en, this message translates to:
  /// **'2. Nutrition: AI Analysis & Meal Plans'**
  String get guideCard2Title;

  /// No description provided for @guideCard2Desc.
  ///
  /// In en, this message translates to:
  /// **'Count food calories and build a 7-day meal plan'**
  String get guideCard2Desc;

  /// No description provided for @guideCard2Step1.
  ///
  /// In en, this message translates to:
  /// **'Analyze food: On the \"AI Nutrition Log\" card, enter a dish name or upload a PHOTO of the food, and the AI estimates calories and macros (protein, carbs, fat).'**
  String get guideCard2Step1;

  /// No description provided for @guideCard2Step2.
  ///
  /// In en, this message translates to:
  /// **'Create a 7-day plan: Open the Meal Plan tab, tap \"Create AI Meal Plan\" and describe your needs (e.g. \"Vegetarian weight-loss 1800kcal\").'**
  String get guideCard2Step2;

  /// No description provided for @guideCard2Step3.
  ///
  /// In en, this message translates to:
  /// **'Edit a dish: Tap the pencil icon on each dish to swap it; the AI warns you if it exceeds your calorie target.'**
  String get guideCard2Step3;

  /// No description provided for @guideCard3Title.
  ///
  /// In en, this message translates to:
  /// **'3. Personal Calorie Goal (TDEE) & BMI'**
  String get guideCard3Title;

  /// No description provided for @guideCard3Desc.
  ///
  /// In en, this message translates to:
  /// **'A calorie goal calculated just for you'**
  String get guideCard3Desc;

  /// No description provided for @guideCard3Step1.
  ///
  /// In en, this message translates to:
  /// **'Set a goal: Go to Profile → \"Goal & Activity Level\" and choose Lose/Maintain/Gain weight and your activity level.'**
  String get guideCard3Step1;

  /// No description provided for @guideCard3Step2.
  ///
  /// In en, this message translates to:
  /// **'Automatic calorie goal: The system calculates your daily calorie intake (TDEE) based on weight, height, age, gender and goal — instead of a fixed number.'**
  String get guideCard3Step2;

  /// No description provided for @guideCard3Step3.
  ///
  /// In en, this message translates to:
  /// **'Asian-standard BMI: Your BMI is classified by Vietnamese thresholds (Underweight → Obesity class II) and shown visually on a Home card.'**
  String get guideCard3Step3;

  /// No description provided for @guideCard4Title.
  ///
  /// In en, this message translates to:
  /// **'4. Health Profile & ML Prediction'**
  String get guideCard4Title;

  /// No description provided for @guideCard4Desc.
  ///
  /// In en, this message translates to:
  /// **'Track weight and predict calories burned'**
  String get guideCard4Desc;

  /// No description provided for @guideCard4Step1.
  ///
  /// In en, this message translates to:
  /// **'Log weight: Go to Profile → \"Health Profile\" and tap \"Update Weight\" to save a measurement; the app charts your real weight & BMI trend over time.'**
  String get guideCard4Step1;

  /// No description provided for @guideCard4Step2.
  ///
  /// In en, this message translates to:
  /// **'Calorie prediction (AI/ML): Open \"Predict Calories Burned\", pick an exercise and enter a duration — the Machine Learning model estimates the calories burned (body metrics are auto-filled from your profile).'**
  String get guideCard4Step2;

  /// No description provided for @guideCard5Title.
  ///
  /// In en, this message translates to:
  /// **'5. Water & Steps (Google Fit)'**
  String get guideCard5Title;

  /// No description provided for @guideCard5Desc.
  ///
  /// In en, this message translates to:
  /// **'Track daily activity and water intake'**
  String get guideCard5Desc;

  /// No description provided for @guideCard5Step1.
  ///
  /// In en, this message translates to:
  /// **'Drink water: On the Home screen, use the \"Water\" card with the quick +250ml / +500ml buttons; your water goal is based on your weight.'**
  String get guideCard5Step1;

  /// No description provided for @guideCard5Step2.
  ///
  /// In en, this message translates to:
  /// **'Sync Google Fit: Sign in with Google (with Google Fit) — the app automatically pulls your daily STEP COUNT and shows it on the \"Steps Today\" card.'**
  String get guideCard5Step2;

  /// No description provided for @guideCard5Step3.
  ///
  /// In en, this message translates to:
  /// **'Re-sync: If your Google session expires, tap \"SIGN IN AGAIN\" on the notice to reconnect.'**
  String get guideCard5Step3;

  /// No description provided for @guideCard6Title.
  ///
  /// In en, this message translates to:
  /// **'6. Account & Settings'**
  String get guideCard6Title;

  /// No description provided for @guideCard6Desc.
  ///
  /// In en, this message translates to:
  /// **'Manage your profile and security'**
  String get guideCard6Desc;

  /// No description provided for @guideCard6Step1.
  ///
  /// In en, this message translates to:
  /// **'Edit profile: Tap the name card at the top of the Profile page to edit Name, Gender, Height, Weight and Age all at once.'**
  String get guideCard6Step1;

  /// No description provided for @guideCard6Step2.
  ///
  /// In en, this message translates to:
  /// **'Security: Change your password under \"Account & Security\"; if you forget it, use \"Forgot password?\" on the login screen to get an OTP by email.'**
  String get guideCard6Step2;

  /// No description provided for @guideCard6Step3.
  ///
  /// In en, this message translates to:
  /// **'Appearance & Data: Toggle Dark Mode; you can permanently delete your account in the \"Danger Zone\".'**
  String get guideCard6Step3;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
