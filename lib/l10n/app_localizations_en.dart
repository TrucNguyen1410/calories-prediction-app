// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Health Management & AI Assistant';

  @override
  String get languageName => 'English';

  @override
  String get commonSave => 'Save';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonClose => 'Close';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonBack => 'Back';

  @override
  String get commonNext => 'Next';

  @override
  String get commonDone => 'Done';

  @override
  String get commonLoading => 'Loading...';

  @override
  String get commonError => 'An error occurred';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonYes => 'Yes';

  @override
  String get commonNo => 'No';

  @override
  String get commonSuccess => 'Success';

  @override
  String get commonWarning => 'Warning';

  @override
  String get commonSearch => 'Search';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonUpdate => 'Update';

  @override
  String get commonSeeMore => 'See more';

  @override
  String get commonSeeLess => 'See less';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageVietnamese => 'Vietnamese';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsLanguageSubtitle => 'Choose the app display language';

  @override
  String get commonUnknown => 'Unknown';

  @override
  String get commonUnknownReason => 'Unknown reason';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileSectionBiometrics => 'Body metrics';

  @override
  String get profileSectionAdmin => 'Administration';

  @override
  String get profileAdminPage => 'Admin page';

  @override
  String get profileSectionHealthGoals => 'Health & Goals';

  @override
  String get profileHealthRecord => 'Health profile (Weight & BMI)';

  @override
  String get profileGoalsActivity => 'Goals & Activity level';

  @override
  String get profilePredict => 'Calorie burn prediction (AI/ML)';

  @override
  String get profileSectionDevices => 'Devices & Data';

  @override
  String get profileSyncGoogleFit => 'Sync Google Fit now';

  @override
  String get profileTestHealthConnect => 'Check Health Connect (fallback)';

  @override
  String get profileSectionOptions => 'Options';

  @override
  String get profileDarkMode => 'Dark Mode';

  @override
  String get profileSectionAccount => 'Account & Security';

  @override
  String get profileChangePassword => 'Change password';

  @override
  String get profileSectionSupport => 'Support & Info';

  @override
  String get profileUserGuide => 'User guide';

  @override
  String get profileTermsPolicy => 'Terms & Policy';

  @override
  String get profileFeedback => 'Send feedback';

  @override
  String get profileAppVersion => 'App version';

  @override
  String get profileSectionDanger => 'Danger zone';

  @override
  String get profileDeleteAccount => 'Delete account';

  @override
  String get profileLogout => 'Log out';

  @override
  String get profileGenderUndefined => 'Not set';

  @override
  String get profileGenderMale => 'Male';

  @override
  String get profileGenderFemale => 'Female';

  @override
  String get profileGenderOther => 'Other';

  @override
  String get profileHeight => 'Height';

  @override
  String get profileWeight => 'Weight';

  @override
  String get profileAge => 'Age';

  @override
  String profileAgeValue(int age) {
    return '$age yrs';
  }

  @override
  String get profileGender => 'Gender';

  @override
  String get profileBmi => 'BMI index';

  @override
  String get profileAvatarTitle => 'Profile photo';

  @override
  String get profileAvatarSubtitle => 'Choose how to add your profile photo';

  @override
  String get profileAvatarTakePhoto => 'Take a new photo';

  @override
  String get profileAvatarFromGallery => 'Choose from gallery';

  @override
  String profileAvatarPickError(Object error) {
    return 'Error picking image: $error';
  }

  @override
  String get profileEditTitle => 'Edit profile';

  @override
  String get profileFieldDisplayName => 'Display name';

  @override
  String get profileFieldHeightCm => 'Height (cm)';

  @override
  String get profileFieldWeightKg => 'Weight (kg)';

  @override
  String get profileFieldAge => 'Age';

  @override
  String get profileValidateName => 'Name must be at least 2 characters';

  @override
  String get profileValidateBody =>
      'Height, weight and age must be greater than 0';

  @override
  String get profileUpdateSuccess => 'Profile updated successfully!';

  @override
  String profileUpdateFailed(Object message) {
    return 'Update failed: $message';
  }

  @override
  String get profileSaveInfo => 'Save info';

  @override
  String profileSyncGoogleFitResult(Object steps, String calories) {
    return 'Google Fit sync: $steps steps • $calories kcal';
  }

  @override
  String profileSyncHealthConnectResult(Object steps, String calories) {
    return 'Synced via Health Connect: $steps steps • $calories kcal';
  }

  @override
  String profileReconnectGoogleFitResult(Object steps, String calories) {
    return 'Reconnected Google Fit: $steps steps • $calories kcal';
  }

  @override
  String get profileGoogleFitExpiredTitle => 'Google Fit session expired';

  @override
  String get profileGoogleFitExpiredContent =>
      'Your Google Fit login has expired or has not been granted. Sign in again to keep syncing your steps & calories.';

  @override
  String get profileLater => 'Later';

  @override
  String get profileSignInAgain => 'Sign in again';

  @override
  String profileReloginFailed(Object error) {
    return 'Sign-in failed: $error';
  }

  @override
  String get profileHealthConnectTitle => 'Check Health Connect';

  @override
  String profileHealthConnectSuccess(Object steps, String calories) {
    return 'Read successfully!\n\nSteps today: $steps\nCalories burned: $calories kcal\n\n(This is real data from Health Connect/HealthKit on your device — unrelated to Google Fit.)';
  }

  @override
  String get profileHealthConnectFailFallback =>
      'Could not read data, reason unknown.';

  @override
  String get profileGoalTitle => 'Goals & Activity level';

  @override
  String get profileGoalSubtitle =>
      'Used to calculate your daily calorie intake target.';

  @override
  String get profileGoalLabel => 'Goal';

  @override
  String get profileActivityLabel => 'Activity level';

  @override
  String get profileGoalWeightLabel => 'Target weight (kg)';

  @override
  String get profileGoalWeightHint2 =>
      'To calculate progress % in the Stats chart. Leave blank if not set.';

  @override
  String get profileGoalWeightHintExample => 'e.g. 60';

  @override
  String get profileGoalUpdated => 'Goal updated!';

  @override
  String get profileGoalErrorFallback => 'Error';

  @override
  String get profileSaveGoal => 'Save goal';

  @override
  String get profileDeleteTitle => 'Delete account?';

  @override
  String get profileDeleteContent =>
      'All your data (meals, activities, metrics, AI conversations) will be permanently deleted and CANNOT be recovered. Are you sure?';

  @override
  String get profileDeletePermanently => 'Delete permanently';

  @override
  String get profileDeleteFailed => 'Delete failed';

  @override
  String get profileChangePwTitle => 'Change your password';

  @override
  String get profileCurrentPassword => 'Current password';

  @override
  String get profileNewPassword => 'New password';

  @override
  String get profilePwValidateEmpty =>
      'Please enter both current and new passwords';

  @override
  String get profileChangePwSuccess => 'Password changed successfully!';

  @override
  String profileChangePwFailed(Object message) {
    return 'Password change failed: $message';
  }

  @override
  String profileConnectionError(Object error) {
    return 'Connection error: $error';
  }

  @override
  String get profileFeedbackTitle => 'Send feedback';

  @override
  String get profileFeedbackSubtitle =>
      'Your feedback helps us improve HealthAI every day.';

  @override
  String get profileFeedbackHint => 'Your feedback...';

  @override
  String get profileFeedbackValidateEmpty => 'Please enter your feedback';

  @override
  String get profileFeedbackThanks =>
      'Thank you for your feedback! It has been recorded.';

  @override
  String profileFeedbackFailed(Object message) {
    return 'Failed to send feedback: $message';
  }

  @override
  String get profileFeedbackSubmit => 'Send feedback';

  @override
  String get loginPassword => 'Password';

  @override
  String get loginForgotPassword => 'Forgot password?';

  @override
  String get loginSignIn => 'SIGN IN';

  @override
  String get loginOr => 'or';

  @override
  String get loginContinueGoogle => 'Continue with Google';

  @override
  String get loginNewUser => 'New here?';

  @override
  String get loginRegisterNow => 'Sign up now';

  @override
  String loginGoogleError(Object error) {
    return 'Google sign-in error: $error. Check the ClientID and Origin URL.';
  }

  @override
  String get loginLoginError => 'Login error';

  @override
  String get loginForgotPwTitle => 'Forgot password';

  @override
  String get loginResetPwTitle => 'Reset password';

  @override
  String get loginForgotPwDesc =>
      'Enter your account email and we will send an OTP to reset your password.';

  @override
  String loginOtpSentDesc(Object email) {
    return 'Enter the OTP sent to $email and your new password.';
  }

  @override
  String get loginOtpLabel => 'OTP code (6 digits)';

  @override
  String get loginNewPassword => 'New password';

  @override
  String get loginReset => 'Reset';

  @override
  String get loginSendOtp => 'Send OTP';

  @override
  String get predictTitle => 'Calorie Prediction';

  @override
  String get predictHeaderTitle => 'Calorie burn prediction';

  @override
  String get predictHeaderSubtitle =>
      'Enter your workout details for the AI to calculate';

  @override
  String get predictPrefillNote =>
      'Weight, height and age were auto-filled from your profile. Just pick an activity & duration (editable if needed).';

  @override
  String get predictWeightKg => 'Weight (kg)';

  @override
  String get predictHeightCm => 'Height (cm)';

  @override
  String get predictAge => 'Age';

  @override
  String get predictDurationMin => 'Duration (minutes)';

  @override
  String get predictActivityType => 'Activity type';

  @override
  String get predictRequired => 'Required';

  @override
  String get predictCalculate => 'CALCULATE RESULT';

  @override
  String get predictResultLabel => 'PREDICTION RESULT';

  @override
  String get predictResultCaption => 'Calories you will burn in this workout';

  @override
  String get predictViewHistory => 'VIEW PREDICTION HISTORY';

  @override
  String get predictFailed => 'Prediction failed';

  @override
  String get predictActivityGym => 'Gym';

  @override
  String get predictActivityRunning => 'Running';

  @override
  String get predictActivityCycling => 'Cycling';

  @override
  String get predictActivitySwimming => 'Swimming';

  @override
  String get predictActivityYoga => 'Yoga';

  @override
  String get predictActivityClimbing => 'Climbing';

  @override
  String get predictActivityBriskWalk => 'Brisk walking';

  @override
  String get adminTitle => 'Admin dashboard';

  @override
  String get adminTabOverview => 'Overview';

  @override
  String get adminTabUsers => 'Users';

  @override
  String get adminTabFeedback => 'Feedback';

  @override
  String get adminTotalUsers => 'Total users';

  @override
  String adminNewUsersIn7Days(int count) {
    return '+$count new users in 7 days';
  }

  @override
  String get adminMeals => 'Meals';

  @override
  String get adminWorkouts => 'Workouts';

  @override
  String get adminAiSessions => 'AI chats';

  @override
  String get adminChartAiSessions => 'AI chats';

  @override
  String get adminFeedback => 'Feedback';

  @override
  String get adminDataVolume => 'Data volume in the system';

  @override
  String get adminNoUsers => 'No users yet';

  @override
  String get adminNoFeedback => 'No feedback yet';

  @override
  String get adminDeleteUserTitle => 'Delete user?';

  @override
  String adminDeleteUserConfirm(Object name) {
    return 'Delete \"$name\" and all of their data? This cannot be undone.';
  }

  @override
  String get adminUserDeleted => 'User deleted';

  @override
  String get adminDeleteFailed => 'Delete failed';

  @override
  String get mealHistoryTitle => 'Calorie Log History';

  @override
  String get mealHistoryLoadError =>
      'Couldn\'t load history — the server may be restarting, please try again in a few minutes.';

  @override
  String get mealHistoryDeleted => 'Meal removed from your log';

  @override
  String get mealHistoryDeleteFailed => 'Delete failed';

  @override
  String get mealHistoryNoDataToday => 'No data yet today';

  @override
  String get mealHistoryScoreExcellent => 'Excellent';

  @override
  String get mealHistoryScoreGood => 'Good';

  @override
  String get mealHistoryScoreFair => 'Fair';

  @override
  String get mealHistoryScoreNeedsImprovement => 'Needs improvement';

  @override
  String get mealHistoryHealthScoreToday => 'Today\'s Health Score';

  @override
  String get mealHistoryFiber => 'Fiber';

  @override
  String get mealHistoryNetCarbs => 'Net Carbs';

  @override
  String get mealHistorySugar => 'Sugar';

  @override
  String get mealHistorySodium => 'Sodium';

  @override
  String get mealHistorySearchHint => 'Search meals...';

  @override
  String get mealHistoryFilterByDate => 'Filter by date';

  @override
  String mealHistoryDateLabel(Object date) {
    return 'Date: $date';
  }

  @override
  String get mealHistoryEmpty => 'Your log is empty!';

  @override
  String get mealHistoryNoResults => 'No matching results found';

  @override
  String get mealHistoryMealFallback => 'Meal';

  @override
  String get mealHistoryDeleteConfirm =>
      'Are you sure you want to remove this meal from your log?';

  @override
  String get chatTitle => 'AI Health Assistant';

  @override
  String get chatHistoryTooltip => 'Chat history';

  @override
  String get chatNewChat => 'New chat';

  @override
  String get chatClearTooltip => 'Clear current chat';

  @override
  String get chatWelcomeTitle => 'Welcome to the AI Health Assistant!';

  @override
  String get chatWelcomeDesc =>
      'Ask me anything about health or nutrition, or type your workout (e.g. \"I ran for 30 minutes\") to log it to your diary.';

  @override
  String get chatHistoryHeader => 'CHAT HISTORY';

  @override
  String get chatNoSessions => 'No conversations yet';

  @override
  String get chatDeleteTitle => 'Delete conversation';

  @override
  String get chatDeleteConfirm =>
      'Are you sure you want to delete this conversation?';

  @override
  String get chatSavedToDiary => 'Saved to diary';

  @override
  String chatSaveSuccess(Object calories) {
    return 'Saved $calories kcal successfully!';
  }

  @override
  String chatSaveError(Object error) {
    return 'Error: $error';
  }

  @override
  String chatSaveCaloriesButton(String calories) {
    return 'Save $calories kcal burned';
  }

  @override
  String get chatAnalyzing => 'Assistant is analyzing...';

  @override
  String get chatInputHint =>
      'Ask about health, calories or log a workout (e.g. \"ran 30 minutes\")...';

  @override
  String get statsTitle => 'Statistics';

  @override
  String get statsNutritionThisWeek => 'Nutrition this week';

  @override
  String get statsDailyIntake => 'Daily calorie intake';

  @override
  String statsKcalPerDayAvg(Object value) {
    return '$value kcal/day (avg)';
  }

  @override
  String get statsBodyMetrics => 'Body metrics';

  @override
  String get statsWeightTrend => 'Weight trend';

  @override
  String get statsBmiTrend => 'BMI trend';

  @override
  String get statsWeight => 'Weight';

  @override
  String get statsHighlights => 'Highlights';

  @override
  String get statsAvgIntakeThisWeek => 'Avg Intake This Week';

  @override
  String get statsDailyAverage => 'Daily average';

  @override
  String get statsMostBurned => 'Most Burned';

  @override
  String get statsNoData => 'No data';

  @override
  String get statsWeeklyAiTitle => 'Weekly AI analysis';

  @override
  String get statsWeeklyAiSubtitle =>
      'Personalized insights & advice from your 7-day data';

  @override
  String get statsCannotAnalyze => 'Unable to analyze';

  @override
  String get statsWeeklyAnalysis => 'Weekly analysis';

  @override
  String get statsOutOf100 => '/ 100 pts';

  @override
  String get statsNextWeekAdvice => 'Advice for next week';

  @override
  String get statsSetGoalWeightHint =>
      'Set a target weight in Profile → Goals & Activity level to see your progress %.';

  @override
  String get statsStatusExcellent => 'Excellent';

  @override
  String get statsStatusGood => 'Good';

  @override
  String get statsStatusFair => 'Fair';

  @override
  String get statsStatusStarting => 'Just started';

  @override
  String statsGoalKg(Object value) {
    return 'Goal: ${value}kg';
  }

  @override
  String get homeDowMon => 'Mon';

  @override
  String get homeDowTue => 'Tue';

  @override
  String get homeDowWed => 'Wed';

  @override
  String get homeDowThu => 'Thu';

  @override
  String get homeDowFri => 'Fri';

  @override
  String get homeDowSat => 'Sat';

  @override
  String get homeDowSun => 'Sun';

  @override
  String get homeWeekdayMonday => 'Monday';

  @override
  String get homeWeekdayTuesday => 'Tuesday';

  @override
  String get homeWeekdayWednesday => 'Wednesday';

  @override
  String get homeWeekdayThursday => 'Thursday';

  @override
  String get homeWeekdayFriday => 'Friday';

  @override
  String get homeWeekdaySaturday => 'Saturday';

  @override
  String get homeWeekdaySunday => 'Sunday';

  @override
  String get homeCaloriesIn => 'Calories in';

  @override
  String get homeCaloriesBurned => 'Calories burned';

  @override
  String get homeDayTarget => 'Target that day';

  @override
  String get homeWelcomeBack => 'Welcome back 👋';

  @override
  String get homeDefaultUser => 'User';

  @override
  String get homeSyncTooltip => 'Sync data';

  @override
  String get homeSyncing => 'Syncing data with the server and your wearable...';

  @override
  String get homeSyncSuccess =>
      'Sync complete! Your calorie stats have been refreshed.';

  @override
  String homeSyncError(Object error) {
    return 'Sync error: $error';
  }

  @override
  String get homeTodayGoal => 'Today\'s goal';

  @override
  String get homeKcalInToday => 'kcal consumed today';

  @override
  String get homeBmiNone => 'No data';

  @override
  String get homeBmiTitle => 'Your BMI';

  @override
  String get homeBmiUnderweight => 'Underweight';

  @override
  String get homeBmiNormal => 'Normal';

  @override
  String get homeBmiOverweightMild => 'Slightly overweight';

  @override
  String get homeBmiObese1 => 'Obese (class 1)';

  @override
  String get homeBmiObese2 => 'Obese (class 2)';

  @override
  String get homeBmiOverweight => 'Overweight';

  @override
  String get homeBmiObese => 'Obese';

  @override
  String get homeBmiNoHeightWeight => 'Height/weight not set';

  @override
  String get homeCaloriesBurnedToday => 'Calories burned today';

  @override
  String homeBurnTarget(int target) {
    return 'Goal: $target kcal/day';
  }

  @override
  String get homeBurning => 'On fire!';

  @override
  String get homeWaterTitle => 'Water intake today';

  @override
  String get homeWaterGoalReached => 'You hit today\'s goal! 🎉';

  @override
  String homeWaterRemaining(String liters) {
    return '$liters L left to reach your goal.';
  }

  @override
  String get homeUndo => 'Undo';

  @override
  String get homeStepsTitle => 'Steps today';

  @override
  String get homeWalk => 'Walk';

  @override
  String get homeStepsGoal => 'Goal: 10,000 steps';

  @override
  String get homeAiDiaryTitle => 'AI Nutrition Diary';

  @override
  String get homeHistory => 'History';

  @override
  String get homeFoodHint => 'What did you eat today?';

  @override
  String get homeTagBreakfast => '🥣 Breakfast';

  @override
  String get homeTagLunch => '🥗 Lunch';

  @override
  String get homeTagDinner => '🥩 Dinner';

  @override
  String get homeTagSnack => '🍎 Snack';

  @override
  String get homeAiWorkoutTitle => 'AI Workout Diary';

  @override
  String get homeWorkoutHint => 'What workout did you do today?';

  @override
  String get homeWTagWalk => '🏃 Walking';

  @override
  String get homeWTagCycling => '🚴 Cycling';

  @override
  String get homeWTagStrength => '💪 Strength';

  @override
  String get homeWTagSwim => '🏊 Swimming';

  @override
  String get homeWorkoutParseFail =>
      'Could not analyze the activity. Please be specific, e.g. \"Run 30 minutes\"';

  @override
  String homeWorkoutAnalyzeError(Object error) {
    return 'Workout analysis error: $error';
  }

  @override
  String get homeWorkoutFallbackName => 'Workout';

  @override
  String get homeGreatJob => 'Great!';

  @override
  String get homeConfirmWorkout => 'Confirm workout';

  @override
  String get homeActivity => 'Activity';

  @override
  String get homeDuration => 'Duration';

  @override
  String homeMinutesValue(String minutes) {
    return '$minutes min';
  }

  @override
  String get homeCaloriesBurnedLabel => 'Calories burned';

  @override
  String homeWorkoutSaved(String calories) {
    return 'Saved $calories kcal successfully!';
  }

  @override
  String homeSaveError(Object error) {
    return 'Save error: $error';
  }

  @override
  String get homeSaveToDiary => 'Save to diary';

  @override
  String get homeIntakeTrend => 'Calorie intake trend (last 7 days)';

  @override
  String get homeNoChartData => 'No chart data yet';

  @override
  String get homeInVsBurn => 'In vs Burn (kcal)';

  @override
  String get homeNoData => 'No data yet';

  @override
  String get homeUploadPhotoTitle => 'Upload a photo for nutrition analysis';

  @override
  String get homeUploadPhotoSubtitle => 'Choose how to add a food photo';

  @override
  String get homeTakePhoto => 'Take a new photo';

  @override
  String get homePickFromGallery => 'Choose from gallery';

  @override
  String homeImagePickError(Object error) {
    return 'Error loading image: $error';
  }

  @override
  String get homeNotFoodWarning =>
      'Couldn\'t recognize food in this image. Please try a clearer photo.';

  @override
  String get homeIngredientBreakdown => 'Ingredient breakdown';

  @override
  String get homeMealSaved => 'Meal saved successfully!';

  @override
  String homeMealSaveFailed(Object message) {
    return 'Save failed, please try again: $message';
  }

  @override
  String get homeWorkoutHistory => 'Workout history';

  @override
  String get homeSeeAll => 'See all';

  @override
  String get homeNoWorkoutToday => 'No workout history today';

  @override
  String homeWorkoutMinutesDate(String minutes, String date) {
    return '$minutes min • $date';
  }

  @override
  String get homeTourBmiTitle => '📊 Your BMI';

  @override
  String get homeTourBmiMsg =>
      'BMI is calculated automatically from your weight & height, classified by Asian standards. Tap to view your status.';

  @override
  String get homeTourStepsTitle => '👟 Steps today';

  @override
  String get homeTourStepsMsg =>
      'Steps sync automatically from Google Fit when you sign in with Google. Goal: 10,000 steps/day.';

  @override
  String get homeTourWaterTitle => '💧 Water intake today';

  @override
  String get homeTourWaterMsg =>
      'Tap +250ml / +500ml to log water. Your goal is based on your weight.';

  @override
  String get homeTourAiDiaryTitle => '📝 AI Nutrition Diary';

  @override
  String get homeTourAiDiaryMsg =>
      'Type a dish name or upload a PHOTO, and AI will estimate the calories and nutrients.';

  @override
  String get homeTourAiWorkoutTitle => '🏋️ AI Workout Diary';

  @override
  String get homeTourAiWorkoutMsg =>
      'Type the activity you did (e.g. \"run 30 minutes\"), and AI will calculate the calories burned and save it to your stats.';

  @override
  String get homeTourChatbotTitle => '🤖 AI Health Assistant';

  @override
  String get homeTourChatbotMsg =>
      'A chat bubble to ask anything about health, nutrition and workouts anytime.';

  @override
  String get homeTourMenuTitle => '📅 AI Nutrition Menu';

  @override
  String get homeTourMenuMsg =>
      'Menu tab: let AI design a 7-day diet/vegetarian menu to your taste.';

  @override
  String get homeTourStatsTitle => '📈 Stats';

  @override
  String get homeTourStatsMsg =>
      'View charts of calories in/out, weight trend & BMI over 7 days.';

  @override
  String get homeTourProfileTitle => '👤 Profile';

  @override
  String get homeTourProfileMsg =>
      'Update your profile, set calorie goals, health record, calorie prediction and settings.';

  @override
  String get homeTourSkip => 'Skip';

  @override
  String get homeNotifNutritionTitle => 'Today\'s nutrition';

  @override
  String homeNotifNutritionLogged(int intake, int target) {
    return 'You\'ve consumed $intake/$target kcal today.';
  }

  @override
  String homeNotifNutritionRemaining(int remaining) {
    return '$remaining kcal left to reach your goal.';
  }

  @override
  String get homeNotifNutritionGoalMet => 'You\'ve reached/exceeded your goal!';

  @override
  String get homeNotifNutritionEmpty =>
      'You haven\'t logged any meals today. Use the AI Diary to get started!';

  @override
  String get homeToday => 'Today';

  @override
  String homeNotifFitSynced(int steps, int calories) {
    return 'Synced: $steps steps • $calories kcal burned today.';
  }

  @override
  String get homeNotifFitEmpty =>
      'No Google Fit data today. Sign in with Google to sync your steps.';

  @override
  String get homeJustUpdated => 'Just updated';

  @override
  String get homeNotifWaterTitle => 'Water';

  @override
  String homeNotifWaterLogged(String current, String target) {
    return 'You\'ve drunk ${current}L / ${target}L today.';
  }

  @override
  String get homeNotifWaterDrinkMore => 'Drink more to reach your goal!';

  @override
  String get homeNotifWaterEnough => 'Great, you\'re well hydrated!';

  @override
  String get homeNotifWaterEmpty =>
      'You haven\'t drunk any water today. Tap +250ml on the Water card to log it.';

  @override
  String get homeNotifGoalMetTitle => 'Daily goal reached';

  @override
  String get homeNotifGoalMetMsg =>
      'Excellent! Your calorie intake today is right on target 🌟.';

  @override
  String get homeNotifStreakTitle => 'Keep it up';

  @override
  String homeNotifStreakMsg(int days) {
    return 'You\'ve logged meals $days days in a row! Keep it going 💪.';
  }

  @override
  String get homeStreak => 'Streak';

  @override
  String get homeNotifications => 'Notifications';

  @override
  String get homeMarkAllRead => 'Mark all read';

  @override
  String get homeAllRead => 'All caught up';

  @override
  String get homeAllMarkedRead => 'All notifications marked as read';

  @override
  String get activitySedentary => 'Sedentary (mostly sitting)';

  @override
  String get activityLight => 'Light (1-3 days/week)';

  @override
  String get activityModerate => 'Moderate (3-5 days/week)';

  @override
  String get activityActive => 'Active (6-7 days/week)';

  @override
  String get activityVeryActive => 'Very active / heavy labor';

  @override
  String get goalLose => 'Lose weight';

  @override
  String get goalMaintain => 'Maintain weight';

  @override
  String get goalGain => 'Gain weight';

  @override
  String get termsHeaderTitle => 'Terms of Use & Privacy Policy';

  @override
  String get termsLastUpdated => 'Last updated: May 2026';

  @override
  String get termsThankYou => 'Thank you for trusting HealthAI!';

  @override
  String get termsSection1Title => 'Purpose of Use & Medical Disclaimer';

  @override
  String get termsSection1Body =>
      'HealthAI provides statistics, calorie tracking and workout-habit analysis. We do not provide professional medical advice. Please consult a doctor before changing your diet or exercise routine.';

  @override
  String get termsSection2Title => 'Data Collection & Processing';

  @override
  String get termsSection2Body =>
      'The app collects your height, weight, gender and age to personalize your BMI and energy expenditure. Workout data is entered manually or synced directly via the Google Fit API.';

  @override
  String get termsSection3Title =>
      'Third-Party Security Commitment (Google API Services)';

  @override
  String get termsSection3Body =>
      'Google Fit access information fully complies with the Google API Services User Data Policy. We do not share your health data with any third party, except for local processing on your device and the app\'s secure servers.';

  @override
  String get termsSection4Title => 'User Control';

  @override
  String get termsSection4Body =>
      'You have the right to disconnect Google Fit, modify, or permanently delete your personal information at any time through the app settings.';

  @override
  String get termsSection5Title => 'Contact & Feedback';

  @override
  String get termsSection5Body =>
      'Please send any feedback to our support email: support@healthai.vn or via the Feedback section in the app.';

  @override
  String get historyTitle => 'Workout History';

  @override
  String get historySearchHint => 'Search workouts...';

  @override
  String get historyFilterByDate => 'Filter by date';

  @override
  String historyDateLabel(Object date) {
    return 'Date: $date';
  }

  @override
  String historyDurationLine(Object duration, Object info) {
    return '$duration min • $info';
  }

  @override
  String get historyEmpty => 'No workout data yet';

  @override
  String get historyNoResults => 'No matching results';

  @override
  String get onboardingWelcome => 'Welcome to HealthAI!';

  @override
  String get onboardingSubtitle =>
      'Tell us a bit about yourself to personalize your calorie goal and health plan.';

  @override
  String get onboardingHeightHint => 'Enter height 50 - 260 cm';

  @override
  String get onboardingHeightRange => 'Height must be 50 - 260 cm';

  @override
  String get onboardingWeightHint => 'Enter weight 20 - 400 kg';

  @override
  String get onboardingWeightRange => 'Weight must be 20 - 400 kg';

  @override
  String get onboardingYourGoal => 'Your goal';

  @override
  String get onboardingStart => 'GET STARTED';

  @override
  String get onboardingSaveError =>
      'Could not save your information. Please try again.';

  @override
  String get recordsTitle => 'Health Profile';

  @override
  String get recordsBmiUndefined => 'Undefined';

  @override
  String get recordsBmiUnderweight => 'Underweight';

  @override
  String get recordsBmiNormal => 'Normal';

  @override
  String get recordsBmiOverweight => 'Overweight';

  @override
  String get recordsBmiObeseI => 'Obese (class I)';

  @override
  String get recordsBmiObeseII => 'Obese (class II)';

  @override
  String get recordsUpdateWeight => 'Update Weight';

  @override
  String get recordsCurrentWeight => 'Current weight';

  @override
  String get recordsNoData => 'No data';

  @override
  String get recordsCalorieTarget => 'Daily calorie target';

  @override
  String get recordsWeightTrendKg => 'Weight trend (kg)';

  @override
  String get recordsNeedTwo =>
      'At least 2 measurements are needed to show the chart.';

  @override
  String recordsHistoryCount(int count) {
    return 'Measurement history ($count)';
  }

  @override
  String get recordsEmpty =>
      'No measurements yet. Tap \"Update Weight\" to start tracking.';

  @override
  String get recordsDeleteTitle => 'Delete record?';

  @override
  String get recordsDeleteConfirm =>
      'Are you sure you want to delete this measurement?';

  @override
  String get recordsSavedWeight => 'Weight saved!';

  @override
  String get recordsErrorFallback => 'Error';

  @override
  String get recordsEnterValidNumber => 'Enter a valid number';

  @override
  String get recordsWeightRange => 'From 20 to 400 kg';

  @override
  String get recordsHeightRange => 'From 50 to 260 cm';

  @override
  String get registerTitle => 'Create Account';

  @override
  String get registerSubtitle => 'Join the HealthAI community today';

  @override
  String get registerFullName => 'Full name';

  @override
  String get registerConfirmPassword => 'Confirm password';

  @override
  String get registerSubmit => 'SIGN UP';

  @override
  String get registerHaveAccount => 'Already have an account? Sign in';

  @override
  String get registerBirthDate => 'Date of birth';

  @override
  String get registerBirthDateRequired => 'Please select your date of birth';

  @override
  String get registerGenderRequired => 'Please select a gender';

  @override
  String registerFieldRequired(Object field) {
    return 'Please enter $field';
  }

  @override
  String get registerPasswordMismatch => 'Passwords do not match!';

  @override
  String get registerSuccess => 'Registration successful! Please sign in.';

  @override
  String get registerUnknownError => 'Unknown error';

  @override
  String get walkTitle => 'Start Walking';

  @override
  String get walkSubtitle =>
      'Steps are counted only while this screen is open (not in the background). Keep your phone with you while walking.';

  @override
  String get walkPermissionDenied =>
      'The browser denied access to motion sensors. On iPhone: Settings > Safari > enable \"Motion & Orientation\", then try again.';

  @override
  String get walkStepsUnit => 'steps';

  @override
  String get walkTime => 'Time';

  @override
  String get walkDistance => 'Distance';

  @override
  String get walkCalories => 'Calories';

  @override
  String get walkStart => 'Start';

  @override
  String get walkFinishSave => 'Finish & Save';

  @override
  String get walkNoSteps => 'No steps recorded yet. Walk a bit and try again.';

  @override
  String walkActivityName(Object steps) {
    return 'Walking ($steps steps, counted via sensor)';
  }

  @override
  String walkSavedResult(Object steps, Object calories) {
    return 'Walk saved: $steps steps, $calories kcal!';
  }

  @override
  String walkSaveError(Object error) {
    return 'Save error: $error';
  }

  @override
  String get healthPlanTitle => 'AI Personal Plan';

  @override
  String get healthPlanEmpty => 'No plan yet';

  @override
  String get healthPlanEmptySubtitle => 'Ask the AI to create a plan for you.';

  @override
  String get healthPlanCreateNow => 'Create plan now';

  @override
  String get healthPlanTab7DayMenu => '7-Day Menu';

  @override
  String get healthPlanTabWorkout => 'Workout Schedule';

  @override
  String healthPlanAdvice(Object status) {
    return 'Advice: $status';
  }

  @override
  String get healthPlanDefaultAdvice =>
      'Based on your body metrics, the AI has designed an optimal plan.';

  @override
  String get healthPlanDisclaimer =>
      'This AI-suggested menu is for reference only and does not replace advice from a doctor or nutritionist. Please adjust it to your personal health condition.';

  @override
  String healthPlanDayLabel(Object day) {
    return 'Day $day';
  }

  @override
  String get healthPlanViewDetail => 'View detailed menu';

  @override
  String get healthPlanBreakfast => 'Breakfast';

  @override
  String get healthPlanLunch => 'Lunch';

  @override
  String get healthPlanSnack => 'Snack';

  @override
  String get healthPlanDinner => 'Dinner';

  @override
  String get healthPlanExerciseFallback => 'Exercise';

  @override
  String healthPlanSetsReps(Object sets, Object reps, Object benefit) {
    return '$sets sets x $reps reps • $benefit';
  }

  @override
  String get mainNavHome => 'Home';

  @override
  String get mainNavMenu => 'Menu';

  @override
  String get mainNavStats => 'Stats';

  @override
  String get mainNavProfile => 'Profile';

  @override
  String get mainClearChatTooltip => 'Clear conversation';

  @override
  String get mainWelcomeBody =>
      'Hi 👋 I\'m your AI Health Assistant!\n\nI can advise on nutrition, suggest workouts, or log a workout for you (e.g. \"I just ran for 30 minutes\"). What can I help you with today?';

  @override
  String get mainQuickSuggestions => 'Quick suggestions:';

  @override
  String get mainSuggestion1 => 'What should I eat to lose weight?';

  @override
  String get mainSuggestion2 => 'Suggest workouts for beginners';

  @override
  String get mainSuggestion3 => 'I just ran for 30 minutes';

  @override
  String get mainAssistantReplying => 'Assistant is replying...';

  @override
  String get mainChatHint => 'Ask the AI...';

  @override
  String get menuGenerate7DayWithAI => 'Generate a 7-day menu with AI';

  @override
  String menuBannerBmiAdvice(String bmi) {
    return 'Recommending based on your current BMI: $bmi';
  }

  @override
  String get menuBannerNoPlanAdvice =>
      'Create your personal menu by tapping the \"Generate AI menu\" button below!';

  @override
  String get menuBannerTitle => 'AI Nutrition Menu';

  @override
  String get menuToday => 'Today';

  @override
  String get menuThisWeek => 'This week';

  @override
  String get menuNoMealsToday => 'No menu for today yet.';

  @override
  String get menuNoMealsTodayHint => 'Tap Generate AI Menu below!';

  @override
  String get menuMealPlanTitle => 'Meal Plan';

  @override
  String menuPlanTotalKcal(int calories) {
    return 'Plan total: $calories kcal';
  }

  @override
  String get menuRegeneratingMeals => 'AI is regenerating the menu...';

  @override
  String get menuRegenerateRemaining =>
      'Regenerate the menu for the remaining meals';

  @override
  String get menuAllMealsLogged =>
      'You\'ve already logged all of today\'s meals, there are no meals left to regenerate!';

  @override
  String menuRegeneratingFor(String meals) {
    return 'AI is regenerating the menu for: $meals...';
  }

  @override
  String get menuRegenerateSuccess =>
      'The menu for the remaining meals has been regenerated!';

  @override
  String menuRegenerateError(Object error) {
    return 'Error regenerating menu: $error';
  }

  @override
  String get menuNoWeeklyPlan =>
      'You haven\'t created a 7-day menu with AI yet';

  @override
  String get menuCreateMenuNow => 'Create Menu Now';

  @override
  String get menuWeeklyPlanTitle => '7-Day AI Menu';

  @override
  String get menuNutritionMenu => 'Nutrition menu';

  @override
  String menuMacros(Object carbs, Object protein, Object fat) {
    return 'Carbs: ${carbs}g • Protein: ${protein}g • Fat: ${fat}g';
  }

  @override
  String get menuMacrosUpdating => 'Nutrition information is being updated';

  @override
  String get menuMealDefault => 'Meal';

  @override
  String get menuDishDefault => 'Dish';

  @override
  String menuServingSize(Object size) {
    return '⚖️ Serving: $size';
  }

  @override
  String get menuDeleteDishTitle => 'Delete dish';

  @override
  String menuDeleteDishConfirmDay(Object mealType, Object dayName) {
    return 'Are you sure you want to delete this $mealType meal for $dayName?';
  }

  @override
  String menuDeleteDishConfirm(Object mealType) {
    return 'Are you sure you want to delete this $mealType meal?';
  }

  @override
  String get menuSelectDishFirst =>
      'Please customize and select a dish before adding it to your journal!';

  @override
  String menuLoggingMeal(Object name) {
    return 'Logging \"$name\" to today\'s food journal...';
  }

  @override
  String menuLoggedMeal(Object mealType, Object name) {
    return 'Logged $mealType meal: $name to today\'s journal!';
  }

  @override
  String menuLogMealError(Object error) {
    return 'Error logging meal: $error';
  }

  @override
  String get menuCustomizeMealTitle => 'Customize meal';

  @override
  String menuChangeMealFor(Object mealType) {
    return 'Change the dish for the $mealType meal:';
  }

  @override
  String get menuEnterDishHint => 'Enter a dish name...';

  @override
  String get menuAiAnalyzing => '🤖 AI is analyzing nutrition...';

  @override
  String menuAnalysisComplete(Object name) {
    return '✅ Analysis complete: $name';
  }

  @override
  String get menuActualServing => 'Actual portion:';

  @override
  String get menuPortionHalf => 'x0.5 (Half)';

  @override
  String get menuPortionStandard => 'x1.0 (Standard)';

  @override
  String get menuPortionMore => 'x1.5 (Large)';

  @override
  String get menuPortionDouble => 'x2.0 (Double)';

  @override
  String menuOriginalServing(Object size) {
    return 'Original serving: $size';
  }

  @override
  String menuEnergyKcal(int calories) {
    return 'Energy: $calories kcal';
  }

  @override
  String menuMacrosDecimal(Object carbs, Object protein, Object fat) {
    return 'Carbs: ${carbs}g • Protein: ${protein}g • Fat: ${fat}g';
  }

  @override
  String get menuNotValidFood =>
      'This isn\'t a valid food or drink. Please enter it again!';

  @override
  String get menuCannotAnalyze =>
      'Couldn\'t analyze this dish. Please try again!';

  @override
  String get menuCheckWithAI => 'Check with AI';

  @override
  String get menuUpdatingSyncing => 'Updating menu and syncing data...';

  @override
  String menuSyncedMealUpdated(Object mealType, Object name) {
    return 'Synced and updated the $mealType meal to \"$name\"!';
  }

  @override
  String menuSyncError(Object error) {
    return 'Error syncing menu: $error';
  }

  @override
  String get menuAiAssistantTitle => 'AI Menu Setup Assistant';

  @override
  String get menuProfileAnalysis => 'Your profile analysis';

  @override
  String get menuCurrentBmi => 'Current BMI';

  @override
  String menuBmiBalanced(Object bmi) {
    return '$bmi · Balanced';
  }

  @override
  String get menuSuggestedGoal => 'Suggested goal';

  @override
  String get menuGoalMaintain => 'Maintain & build muscle, lose fat';

  @override
  String get menuAllergyPrompt =>
      'Do you have any allergies or foods to avoid? Let the AI know to design the best 7-day menu for you.';

  @override
  String get menuAllergyHint =>
      'E.g.: \"I\'m allergic to seafood\", \"I\'m vegetarian\"...';

  @override
  String get menuDesigningPlan =>
      'AI is designing a 7-day menu tailored to you...';

  @override
  String get menuPlanCreatedSuccess =>
      'Your 7-day menu has been created by AI successfully!';

  @override
  String menuCreatePlanError(Object error) {
    return 'Error creating menu: $error';
  }

  @override
  String get guideTitle => 'User Guide';

  @override
  String get guideQuickTourButton => 'Quick Explore (Interactive Tour)';

  @override
  String get guideCard1Title => '1. AI Health Assistant';

  @override
  String get guideCard1Desc => 'Chat, analyze & log with AI';

  @override
  String get guideCard1Step1 =>
      'Direct chat: Tap the round Robot bubble in the corner of the screen to ask about health, nutrition and workouts.';

  @override
  String get guideCard1Step2 =>
      'Log a workout by voice: Type \"I just ran for 30 minutes\" and the AI calculates the calories burned and offers a \"Save\" button to your log.';

  @override
  String get guideCard1Step3 =>
      'Save to log: Tap \"Save\" on the AI\'s bubble to sync the calories into your statistics chart.';

  @override
  String get guideCard2Title => '2. Nutrition: AI Analysis & Meal Plans';

  @override
  String get guideCard2Desc =>
      'Count food calories and build a 7-day meal plan';

  @override
  String get guideCard2Step1 =>
      'Analyze food: On the \"AI Nutrition Log\" card, enter a dish name or upload a PHOTO of the food, and the AI estimates calories and macros (protein, carbs, fat).';

  @override
  String get guideCard2Step2 =>
      'Create a 7-day plan: Open the Meal Plan tab, tap \"Create AI Meal Plan\" and describe your needs (e.g. \"Vegetarian weight-loss 1800kcal\").';

  @override
  String get guideCard2Step3 =>
      'Edit a dish: Tap the pencil icon on each dish to swap it; the AI warns you if it exceeds your calorie target.';

  @override
  String get guideCard3Title => '3. Personal Calorie Goal (TDEE) & BMI';

  @override
  String get guideCard3Desc => 'A calorie goal calculated just for you';

  @override
  String get guideCard3Step1 =>
      'Set a goal: Go to Profile → \"Goal & Activity Level\" and choose Lose/Maintain/Gain weight and your activity level.';

  @override
  String get guideCard3Step2 =>
      'Automatic calorie goal: The system calculates your daily calorie intake (TDEE) based on weight, height, age, gender and goal — instead of a fixed number.';

  @override
  String get guideCard3Step3 =>
      'Asian-standard BMI: Your BMI is classified by Vietnamese thresholds (Underweight → Obesity class II) and shown visually on a Home card.';

  @override
  String get guideCard4Title => '4. Health Profile & ML Prediction';

  @override
  String get guideCard4Desc => 'Track weight and predict calories burned';

  @override
  String get guideCard4Step1 =>
      'Log weight: Go to Profile → \"Health Profile\" and tap \"Update Weight\" to save a measurement; the app charts your real weight & BMI trend over time.';

  @override
  String get guideCard4Step2 =>
      'Calorie prediction (AI/ML): Open \"Predict Calories Burned\", pick an exercise and enter a duration — the Machine Learning model estimates the calories burned (body metrics are auto-filled from your profile).';

  @override
  String get guideCard5Title => '5. Water & Steps (Google Fit)';

  @override
  String get guideCard5Desc => 'Track daily activity and water intake';

  @override
  String get guideCard5Step1 =>
      'Drink water: On the Home screen, use the \"Water\" card with the quick +250ml / +500ml buttons; your water goal is based on your weight.';

  @override
  String get guideCard5Step2 =>
      'Sync Google Fit: Sign in with Google (with Google Fit) — the app automatically pulls your daily STEP COUNT and shows it on the \"Steps Today\" card.';

  @override
  String get guideCard5Step3 =>
      'Re-sync: If your Google session expires, tap \"SIGN IN AGAIN\" on the notice to reconnect.';

  @override
  String get guideCard6Title => '6. Account & Settings';

  @override
  String get guideCard6Desc => 'Manage your profile and security';

  @override
  String get guideCard6Step1 =>
      'Edit profile: Tap the name card at the top of the Profile page to edit Name, Gender, Height, Weight and Age all at once.';

  @override
  String get guideCard6Step2 =>
      'Security: Change your password under \"Account & Security\"; if you forget it, use \"Forgot password?\" on the login screen to get an OTP by email.';

  @override
  String get guideCard6Step3 =>
      'Appearance & Data: Toggle Dark Mode; you can permanently delete your account in the \"Danger Zone\".';
}
