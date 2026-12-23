// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Quản lý Sức khỏe & Trợ lý AI';

  @override
  String get languageName => 'Tiếng Việt';

  @override
  String get commonSave => 'Lưu';

  @override
  String get commonCancel => 'Hủy';

  @override
  String get commonClose => 'Đóng';

  @override
  String get commonConfirm => 'Xác nhận';

  @override
  String get commonDelete => 'Xóa';

  @override
  String get commonEdit => 'Chỉnh sửa';

  @override
  String get commonBack => 'Quay lại';

  @override
  String get commonNext => 'Tiếp tục';

  @override
  String get commonDone => 'Hoàn tất';

  @override
  String get commonLoading => 'Đang tải...';

  @override
  String get commonError => 'Đã xảy ra lỗi';

  @override
  String get commonRetry => 'Thử lại';

  @override
  String get commonYes => 'Có';

  @override
  String get commonNo => 'Không';

  @override
  String get commonSuccess => 'Thành công';

  @override
  String get commonWarning => 'Cảnh báo';

  @override
  String get commonSearch => 'Tìm kiếm';

  @override
  String get commonAdd => 'Thêm';

  @override
  String get commonUpdate => 'Cập nhật';

  @override
  String get commonSeeMore => 'Xem thêm';

  @override
  String get commonSeeLess => 'Thu gọn';

  @override
  String get settingsLanguage => 'Ngôn ngữ';

  @override
  String get settingsLanguageVietnamese => 'Tiếng Việt';

  @override
  String get settingsLanguageEnglish => 'Tiếng Anh';

  @override
  String get settingsLanguageSubtitle => 'Chọn ngôn ngữ hiển thị của ứng dụng';

  @override
  String get commonUnknown => 'Không rõ';

  @override
  String get commonUnknownReason => 'Không rõ lý do';

  @override
  String get profileTitle => 'Cá nhân';

  @override
  String get profileSectionBiometrics => 'Thông số sinh thể';

  @override
  String get profileSectionAdmin => 'Quản trị';

  @override
  String get profileAdminPage => 'Trang quản trị';

  @override
  String get profileSectionHealthGoals => 'Sức khỏe & Mục tiêu';

  @override
  String get profileHealthRecord => 'Hồ sơ sức khỏe (Cân nặng & BMI)';

  @override
  String get profileGoalsActivity => 'Mục tiêu & Mức vận động';

  @override
  String get profilePredict => 'Dự đoán calo tiêu hao (AI/ML)';

  @override
  String get profileSectionDevices => 'Thiết bị & Dữ liệu';

  @override
  String get profileSyncGoogleFit => 'Đồng bộ Google Fit ngay';

  @override
  String get profileTestHealthConnect => 'Kiểm tra Health Connect (dự phòng)';

  @override
  String get profileSectionOptions => 'Tùy chọn';

  @override
  String get profileDarkMode => 'Chế độ tối (Dark Mode)';

  @override
  String get profileSectionAccount => 'Tài khoản & Bảo mật';

  @override
  String get profileChangePassword => 'Đổi mật khẩu';

  @override
  String get profileSectionSupport => 'Hỗ trợ & Thông tin';

  @override
  String get profileUserGuide => 'Hướng dẫn sử dụng';

  @override
  String get profileTermsPolicy => 'Điều khoản & Chính sách';

  @override
  String get profileFeedback => 'Đóng góp ý kiến';

  @override
  String get profileAppVersion => 'Phiên bản ứng dụng';

  @override
  String get profileSectionDanger => 'Vùng nguy hiểm';

  @override
  String get profileDeleteAccount => 'Xóa tài khoản';

  @override
  String get profileLogout => 'Đăng xuất';

  @override
  String get profileGenderUndefined => 'Chưa xác định';

  @override
  String get profileGenderMale => 'Nam';

  @override
  String get profileGenderFemale => 'Nữ';

  @override
  String get profileGenderOther => 'Khác';

  @override
  String get profileHeight => 'Chiều cao';

  @override
  String get profileWeight => 'Cân nặng';

  @override
  String get profileAge => 'Tuổi';

  @override
  String profileAgeValue(int age) {
    return '$age tuổi';
  }

  @override
  String get profileGender => 'Giới tính';

  @override
  String get profileBmi => 'Chỉ số BMI';

  @override
  String get profileAvatarTitle => 'Ảnh đại diện';

  @override
  String get profileAvatarSubtitle => 'Chọn cách bạn muốn thêm ảnh đại diện';

  @override
  String get profileAvatarTakePhoto => 'Chụp ảnh mới';

  @override
  String get profileAvatarFromGallery => 'Chọn ảnh từ thư viện';

  @override
  String profileAvatarPickError(Object error) {
    return 'Lỗi chọn ảnh: $error';
  }

  @override
  String get profileEditTitle => 'Chỉnh sửa hồ sơ';

  @override
  String get profileFieldDisplayName => 'Tên hiển thị';

  @override
  String get profileFieldHeightCm => 'Chiều cao (cm)';

  @override
  String get profileFieldWeightKg => 'Cân nặng (kg)';

  @override
  String get profileFieldAge => 'Tuổi';

  @override
  String get profileValidateName => 'Tên phải có ít nhất 2 ký tự';

  @override
  String get profileValidateBody =>
      'Chiều cao, cân nặng và tuổi phải lớn hơn 0';

  @override
  String get profileUpdateSuccess => 'Hồ sơ đã được cập nhật thành công!';

  @override
  String profileUpdateFailed(Object message) {
    return 'Cập nhật thất bại: $message';
  }

  @override
  String get profileSaveInfo => 'Lưu thông tin';

  @override
  String profileSyncGoogleFitResult(Object steps, String calories) {
    return 'Đồng bộ Google Fit: $steps bước • $calories kcal';
  }

  @override
  String profileSyncHealthConnectResult(Object steps, String calories) {
    return 'Đồng bộ qua Health Connect: $steps bước • $calories kcal';
  }

  @override
  String profileReconnectGoogleFitResult(Object steps, String calories) {
    return 'Đã kết nối lại Google Fit: $steps bước • $calories kcal';
  }

  @override
  String get profileGoogleFitExpiredTitle => 'Phiên Google Fit hết hạn';

  @override
  String get profileGoogleFitExpiredContent =>
      'Phiên đăng nhập Google Fit đã hết hạn hoặc chưa được cấp quyền. Đăng nhập lại để tiếp tục đồng bộ bước chân & calo.';

  @override
  String get profileLater => 'Để sau';

  @override
  String get profileSignInAgain => 'Đăng nhập lại';

  @override
  String profileReloginFailed(Object error) {
    return 'Đăng nhập lại thất bại: $error';
  }

  @override
  String get profileHealthConnectTitle => 'Kiểm tra Health Connect';

  @override
  String profileHealthConnectSuccess(Object steps, String calories) {
    return 'Đọc thành công!\n\nBước chân hôm nay: $steps\nCalo tiêu hao: $calories kcal\n\n(Đây là dữ liệu thật lấy từ Health Connect/HealthKit trên máy bạn — không liên quan gì tới Google Fit.)';
  }

  @override
  String get profileHealthConnectFailFallback =>
      'Không đọc được dữ liệu, không rõ lý do.';

  @override
  String get profileGoalTitle => 'Mục tiêu & Mức vận động';

  @override
  String get profileGoalSubtitle =>
      'Dùng để tính mục tiêu calo nạp mỗi ngày của bạn.';

  @override
  String get profileGoalLabel => 'Mục tiêu';

  @override
  String get profileActivityLabel => 'Mức độ vận động';

  @override
  String get profileGoalWeightLabel => 'Cân nặng mục tiêu (kg)';

  @override
  String get profileGoalWeightHint2 =>
      'Để tính % tiến độ ở biểu đồ Thống kê. Bỏ trống nếu chưa muốn đặt.';

  @override
  String get profileGoalWeightHintExample => 'Ví dụ: 60';

  @override
  String get profileGoalUpdated => 'Đã cập nhật mục tiêu!';

  @override
  String get profileGoalErrorFallback => 'Lỗi';

  @override
  String get profileSaveGoal => 'Lưu mục tiêu';

  @override
  String get profileDeleteTitle => 'Xóa tài khoản?';

  @override
  String get profileDeleteContent =>
      'Toàn bộ dữ liệu của bạn (bữa ăn, hoạt động, chỉ số, hội thoại AI) sẽ bị xóa vĩnh viễn và KHÔNG THỂ khôi phục. Bạn có chắc chắn?';

  @override
  String get profileDeletePermanently => 'Xóa vĩnh viễn';

  @override
  String get profileDeleteFailed => 'Xóa thất bại';

  @override
  String get profileChangePwTitle => 'Đổi mật khẩu bảo mật';

  @override
  String get profileCurrentPassword => 'Mật khẩu hiện tại';

  @override
  String get profileNewPassword => 'Mật khẩu mới';

  @override
  String get profilePwValidateEmpty =>
      'Vui lòng nhập đầy đủ mật khẩu cũ và mới';

  @override
  String get profileChangePwSuccess => 'Đổi mật khẩu thành công!';

  @override
  String profileChangePwFailed(Object message) {
    return 'Đổi mật khẩu thất bại: $message';
  }

  @override
  String profileConnectionError(Object error) {
    return 'Lỗi kết nối: $error';
  }

  @override
  String get profileFeedbackTitle => 'Đóng góp ý kiến';

  @override
  String get profileFeedbackSubtitle =>
      'Ý kiến đóng góp của bạn sẽ giúp chúng tôi cải thiện HealthAI tốt hơn mỗi ngày.';

  @override
  String get profileFeedbackHint => 'Nội dung phản hồi...';

  @override
  String get profileFeedbackValidateEmpty => 'Vui lòng nhập nội dung góp ý';

  @override
  String get profileFeedbackThanks =>
      'Cảm ơn bạn đã đóng góp ý kiến! Phản hồi đã được ghi nhận.';

  @override
  String profileFeedbackFailed(Object message) {
    return 'Gửi phản hồi thất bại: $message';
  }

  @override
  String get profileFeedbackSubmit => 'Gửi phản hồi';

  @override
  String get loginPassword => 'Mật khẩu';

  @override
  String get loginForgotPassword => 'Quên mật khẩu?';

  @override
  String get loginSignIn => 'ĐĂNG NHẬP';

  @override
  String get loginOr => 'hoặc';

  @override
  String get loginContinueGoogle => 'Tiếp tục bằng Google';

  @override
  String get loginNewUser => 'Bạn mới sử dụng?';

  @override
  String get loginRegisterNow => 'Đăng ký ngay';

  @override
  String loginGoogleError(Object error) {
    return 'Lỗi đăng nhập Google: $error. Hãy kiểm tra ClientID và Origin URL.';
  }

  @override
  String get loginLoginError => 'Lỗi đăng nhập';

  @override
  String get loginForgotPwTitle => 'Quên mật khẩu';

  @override
  String get loginResetPwTitle => 'Đặt lại mật khẩu';

  @override
  String get loginForgotPwDesc =>
      'Nhập email tài khoản, chúng tôi sẽ gửi mã OTP để đặt lại mật khẩu.';

  @override
  String loginOtpSentDesc(Object email) {
    return 'Nhập mã OTP đã gửi tới $email và mật khẩu mới.';
  }

  @override
  String get loginOtpLabel => 'Mã OTP (6 số)';

  @override
  String get loginNewPassword => 'Mật khẩu mới';

  @override
  String get loginReset => 'Đặt lại';

  @override
  String get loginSendOtp => 'Gửi OTP';

  @override
  String get predictTitle => 'Dự đoán Calo';

  @override
  String get predictHeaderTitle => 'Dự đoán Calo tiêu hao';

  @override
  String get predictHeaderSubtitle => 'Nhập thông tin buổi tập để AI tính toán';

  @override
  String get predictPrefillNote =>
      'Đã tự điền cân nặng, chiều cao, tuổi từ hồ sơ của bạn. Bạn chỉ cần chọn bài tập & thời gian (có thể sửa nếu cần).';

  @override
  String get predictWeightKg => 'Cân nặng (kg)';

  @override
  String get predictHeightCm => 'Chiều cao (cm)';

  @override
  String get predictAge => 'Tuổi';

  @override
  String get predictDurationMin => 'Thời gian (phút)';

  @override
  String get predictActivityType => 'Loại bài tập';

  @override
  String get predictRequired => 'Bắt buộc';

  @override
  String get predictCalculate => 'TÍNH TOÁN KẾT QUẢ';

  @override
  String get predictResultLabel => 'KẾT QUẢ DỰ ĐOÁN';

  @override
  String get predictResultCaption =>
      'Lượng calo bạn sẽ tiêu hao trong buổi tập này';

  @override
  String get predictViewHistory => 'XEM LỊCH SỬ DỰ ĐOÁN';

  @override
  String get predictFailed => 'Dự đoán thất bại';

  @override
  String get predictActivityGym => 'Gym';

  @override
  String get predictActivityRunning => 'Chạy bộ';

  @override
  String get predictActivityCycling => 'Đạp xe';

  @override
  String get predictActivitySwimming => 'Bơi lội';

  @override
  String get predictActivityYoga => 'Yoga';

  @override
  String get predictActivityClimbing => 'Leo núi';

  @override
  String get predictActivityBriskWalk => 'Đi bộ nhanh';

  @override
  String get adminTitle => 'Trang quản trị';

  @override
  String get adminTabOverview => 'Tổng quan';

  @override
  String get adminTabUsers => 'Người dùng';

  @override
  String get adminTabFeedback => 'Phản hồi';

  @override
  String get adminTotalUsers => 'Tổng người dùng';

  @override
  String adminNewUsersIn7Days(int count) {
    return '+$count người dùng mới trong 7 ngày';
  }

  @override
  String get adminMeals => 'Bữa ăn';

  @override
  String get adminWorkouts => 'Buổi tập';

  @override
  String get adminAiSessions => 'Phiên chat AI';

  @override
  String get adminChartAiSessions => 'Phiên AI';

  @override
  String get adminFeedback => 'Phản hồi';

  @override
  String get adminDataVolume => 'Khối lượng dữ liệu trong hệ thống';

  @override
  String get adminNoUsers => 'Chưa có người dùng';

  @override
  String get adminNoFeedback => 'Chưa có phản hồi';

  @override
  String get adminDeleteUserTitle => 'Xóa người dùng?';

  @override
  String adminDeleteUserConfirm(Object name) {
    return 'Xóa \"$name\" và toàn bộ dữ liệu của họ? Không thể hoàn tác.';
  }

  @override
  String get adminUserDeleted => 'Đã xóa người dùng';

  @override
  String get adminDeleteFailed => 'Xóa thất bại';

  @override
  String get mealHistoryTitle => 'Lịch sử Nhật ký Calo';

  @override
  String get mealHistoryLoadError =>
      'Không tải được lịch sử — máy chủ có thể đang khởi động lại, vui lòng thử lại sau ít phút.';

  @override
  String get mealHistoryDeleted => 'Đã xóa bữa ăn khỏi nhật ký';

  @override
  String get mealHistoryDeleteFailed => 'Xóa thất bại';

  @override
  String get mealHistoryNoDataToday => 'Chưa có dữ liệu hôm nay';

  @override
  String get mealHistoryScoreExcellent => 'Tuyệt vời';

  @override
  String get mealHistoryScoreGood => 'Tốt';

  @override
  String get mealHistoryScoreFair => 'Khá';

  @override
  String get mealHistoryScoreNeedsImprovement => 'Cần cải thiện';

  @override
  String get mealHistoryHealthScoreToday => 'Health Score hôm nay';

  @override
  String get mealHistoryFiber => 'Chất xơ';

  @override
  String get mealHistoryNetCarbs => 'Net Carbs';

  @override
  String get mealHistorySugar => 'Đường';

  @override
  String get mealHistorySodium => 'Natri';

  @override
  String get mealHistorySearchHint => 'Tìm kiếm món ăn...';

  @override
  String get mealHistoryFilterByDate => 'Lọc theo ngày';

  @override
  String mealHistoryDateLabel(Object date) {
    return 'Ngày: $date';
  }

  @override
  String get mealHistoryEmpty => 'Nhật ký của bạn đang trống!';

  @override
  String get mealHistoryNoResults => 'Không tìm thấy kết quả phù hợp';

  @override
  String get mealHistoryMealFallback => 'Bữa ăn';

  @override
  String get mealHistoryDeleteConfirm =>
      'Bạn có chắc muốn xóa bữa ăn này khỏi nhật ký?';

  @override
  String get chatTitle => 'Trợ lý Sức khỏe AI';

  @override
  String get chatHistoryTooltip => 'Lịch sử trò chuyện';

  @override
  String get chatNewChat => 'Cuộc trò chuyện mới';

  @override
  String get chatClearTooltip => 'Xóa lịch sử chat hiện tại';

  @override
  String get chatWelcomeTitle => 'Chào mừng bạn đến với Trợ lý Sức khỏe AI!';

  @override
  String get chatWelcomeDesc =>
      'Hãy hỏi tôi bất kỳ câu hỏi nào về sức khỏe, dinh dưỡng hoặc gõ bài tập luyện của bạn (Ví dụ: \"Tôi chạy bộ 30 phút\") để lưu vào nhật ký nhé.';

  @override
  String get chatHistoryHeader => 'LỊCH SỬ TRÒ CHUYỆN';

  @override
  String get chatNoSessions => 'Chưa có cuộc trò chuyện nào';

  @override
  String get chatDeleteTitle => 'Xóa cuộc trò chuyện';

  @override
  String get chatDeleteConfirm =>
      'Bạn có chắc chắn muốn xóa cuộc trò chuyện này không?';

  @override
  String get chatSavedToDiary => 'Đã lưu vào nhật ký';

  @override
  String chatSaveSuccess(Object calories) {
    return 'Đã lưu thành công $calories kcal!';
  }

  @override
  String chatSaveError(Object error) {
    return 'Lỗi: $error';
  }

  @override
  String chatSaveCaloriesButton(String calories) {
    return 'Lưu $calories kcal đã đốt';
  }

  @override
  String get chatAnalyzing => 'Trợ lý đang phân tích...';

  @override
  String get chatInputHint =>
      'Hỏi về sức khỏe, calo hoặc nhập bài tập (Ví dụ: \"chạy bộ 30 phút\")...';

  @override
  String get statsTitle => 'Thống kê';

  @override
  String get statsNutritionThisWeek => 'Dinh dưỡng tuần này';

  @override
  String get statsDailyIntake => 'Calo nạp vào hàng ngày';

  @override
  String statsKcalPerDayAvg(Object value) {
    return '$value kcal/ngày (TB)';
  }

  @override
  String get statsBodyMetrics => 'Chỉ số cơ thể';

  @override
  String get statsWeightTrend => 'Xu hướng Cân nặng';

  @override
  String get statsBmiTrend => 'Xu hướng chỉ số BMI';

  @override
  String get statsWeight => 'Cân nặng';

  @override
  String get statsHighlights => 'Điểm nổi bật';

  @override
  String get statsAvgIntakeThisWeek => 'TB Nạp Tuần Này';

  @override
  String get statsDailyAverage => 'Trung bình hàng ngày';

  @override
  String get statsMostBurned => 'Đốt Nhiều Nhất';

  @override
  String get statsNoData => 'Chưa có';

  @override
  String get statsWeeklyAiTitle => 'Phân tích tuần bằng AI';

  @override
  String get statsWeeklyAiSubtitle =>
      'Nhận xét & lời khuyên cá nhân từ dữ liệu 7 ngày';

  @override
  String get statsCannotAnalyze => 'Không thể phân tích';

  @override
  String get statsWeeklyAnalysis => 'Phân tích tuần';

  @override
  String get statsOutOf100 => '/ 100 điểm';

  @override
  String get statsNextWeekAdvice => 'Lời khuyên tuần tới';

  @override
  String get statsSetGoalWeightHint =>
      'Đặt cân nặng mục tiêu trong Hồ sơ → Mục tiêu & Mức vận động để xem % tiến độ.';

  @override
  String get statsStatusExcellent => 'Xuất sắc';

  @override
  String get statsStatusGood => 'Tốt';

  @override
  String get statsStatusFair => 'Khá';

  @override
  String get statsStatusStarting => 'Mới bắt đầu';

  @override
  String statsGoalKg(Object value) {
    return 'Mục tiêu: ${value}kg';
  }

  @override
  String get homeDowMon => 'T2';

  @override
  String get homeDowTue => 'T3';

  @override
  String get homeDowWed => 'T4';

  @override
  String get homeDowThu => 'T5';

  @override
  String get homeDowFri => 'T6';

  @override
  String get homeDowSat => 'T7';

  @override
  String get homeDowSun => 'CN';

  @override
  String get homeWeekdayMonday => 'Thứ Hai';

  @override
  String get homeWeekdayTuesday => 'Thứ Ba';

  @override
  String get homeWeekdayWednesday => 'Thứ Tư';

  @override
  String get homeWeekdayThursday => 'Thứ Năm';

  @override
  String get homeWeekdayFriday => 'Thứ Sáu';

  @override
  String get homeWeekdaySaturday => 'Thứ Bảy';

  @override
  String get homeWeekdaySunday => 'Chủ Nhật';

  @override
  String get homeCaloriesIn => 'Calo đã nạp';

  @override
  String get homeCaloriesBurned => 'Calo đã đốt';

  @override
  String get homeDayTarget => 'Mục tiêu hôm đó';

  @override
  String get homeWelcomeBack => 'Chào mừng trở lại 👋';

  @override
  String get homeDefaultUser => 'Người dùng';

  @override
  String get homeSyncTooltip => 'Đồng bộ dữ liệu';

  @override
  String get homeSyncing =>
      'Đang đồng bộ dữ liệu với máy chủ và thiết bị đeo...';

  @override
  String get homeSyncSuccess =>
      'Đồng bộ thành công! Chỉ số calo đã được làm mới.';

  @override
  String homeSyncError(Object error) {
    return 'Lỗi đồng bộ: $error';
  }

  @override
  String get homeTodayGoal => 'Mục tiêu hôm nay';

  @override
  String get homeKcalInToday => 'kcal đã nạp hôm nay';

  @override
  String get homeBmiNone => 'Chưa có';

  @override
  String get homeBmiTitle => 'Chỉ số BMI của bạn';

  @override
  String get homeBmiUnderweight => 'Gầy';

  @override
  String get homeBmiNormal => 'Bình thường';

  @override
  String get homeBmiOverweightMild => 'Thừa cân nhẹ';

  @override
  String get homeBmiObese1 => 'Béo phì độ 1';

  @override
  String get homeBmiObese2 => 'Béo phì độ 2';

  @override
  String get homeBmiOverweight => 'Thừa cân';

  @override
  String get homeBmiObese => 'Béo phì';

  @override
  String get homeBmiNoHeightWeight => 'Chưa thiết lập chiều cao/cân nặng';

  @override
  String get homeCaloriesBurnedToday => 'Calo đã đốt hôm nay';

  @override
  String homeBurnTarget(int target) {
    return 'Mục tiêu: $target kcal/ngày';
  }

  @override
  String get homeBurning => 'Đang cháy!';

  @override
  String get homeWaterTitle => 'Nước uống hôm nay';

  @override
  String get homeWaterGoalReached => 'Đã đạt mục tiêu hôm nay! 🎉';

  @override
  String homeWaterRemaining(String liters) {
    return 'Còn $liters L nữa là đạt mục tiêu.';
  }

  @override
  String get homeUndo => 'Hoàn tác';

  @override
  String get homeStepsTitle => 'Bước chân hôm nay';

  @override
  String get homeWalk => 'Đi bộ';

  @override
  String get homeStepsGoal => 'Mục tiêu: 10.000 bước';

  @override
  String get homeAiDiaryTitle => 'Nhật ký dinh dưỡng AI';

  @override
  String get homeHistory => 'Lịch sử';

  @override
  String get homeFoodHint => 'Bạn vừa ăn gì hôm nay?';

  @override
  String get homeTagBreakfast => '🥣 Ăn sáng';

  @override
  String get homeTagLunch => '🥗 Ăn trưa';

  @override
  String get homeTagDinner => '🥩 Ăn tối';

  @override
  String get homeTagSnack => '🍎 Ăn nhẹ';

  @override
  String get homeAiWorkoutTitle => 'Nhật ký tập luyện AI';

  @override
  String get homeWorkoutHint => 'Bạn đã tập luyện gì hôm nay?';

  @override
  String get homeWTagWalk => '🏃 Đi bộ';

  @override
  String get homeWTagCycling => '🚴 Đạp xe';

  @override
  String get homeWTagStrength => '💪 Kháng lực';

  @override
  String get homeWTagSwim => '🏊 Bơi lội';

  @override
  String get homeWorkoutParseFail =>
      'Không thể phân tích hoạt động. Vui lòng nhập rõ dạng: \"Chạy bộ 30 phút\"';

  @override
  String homeWorkoutAnalyzeError(Object error) {
    return 'Lỗi phân tích bài tập: $error';
  }

  @override
  String get homeWorkoutFallbackName => 'Tập luyện';

  @override
  String get homeGreatJob => 'Tuyệt vời!';

  @override
  String get homeConfirmWorkout => 'Xác nhận tập luyện';

  @override
  String get homeActivity => 'Hoạt động';

  @override
  String get homeDuration => 'Thời gian';

  @override
  String homeMinutesValue(String minutes) {
    return '$minutes phút';
  }

  @override
  String get homeCaloriesBurnedLabel => 'Calories tiêu hao';

  @override
  String homeWorkoutSaved(String calories) {
    return 'Đã lưu thành công $calories kcal!';
  }

  @override
  String homeSaveError(Object error) {
    return 'Lỗi khi lưu: $error';
  }

  @override
  String get homeSaveToDiary => 'Lưu vào nhật ký';

  @override
  String get homeIntakeTrend => 'Xu hướng calo nạp vào (7 ngày qua)';

  @override
  String get homeNoChartData => 'Chưa có dữ liệu đồ thị';

  @override
  String get homeInVsBurn => 'Nạp vs Đốt (kcal)';

  @override
  String get homeNoData => 'Chưa có dữ liệu';

  @override
  String get homeUploadPhotoTitle => 'Tải ảnh phân tích dinh dưỡng';

  @override
  String get homeUploadPhotoSubtitle => 'Chọn cách bạn muốn thêm ảnh món ăn';

  @override
  String get homeTakePhoto => 'Chụp ảnh mới';

  @override
  String get homePickFromGallery => 'Chọn ảnh từ thư viện';

  @override
  String homeImagePickError(Object error) {
    return 'Lỗi tải ảnh: $error';
  }

  @override
  String get homeNotFoodWarning =>
      'Không nhận diện được món ăn trong ảnh này. Vui lòng thử ảnh khác rõ hơn.';

  @override
  String get homeIngredientBreakdown => 'Chi tiết từng thành phần';

  @override
  String get homeMealSaved => 'Đã lưu món ăn thành công!';

  @override
  String homeMealSaveFailed(Object message) {
    return 'Lưu thất bại, vui lòng thử lại: $message';
  }

  @override
  String get homeWorkoutHistory => 'Lịch sử tập luyện';

  @override
  String get homeSeeAll => 'Xem tất cả';

  @override
  String get homeNoWorkoutToday => 'Chưa có lịch sử tập luyện hôm nay';

  @override
  String homeWorkoutMinutesDate(String minutes, String date) {
    return '$minutes phút • $date';
  }

  @override
  String get homeTourBmiTitle => '📊 Chỉ số BMI của bạn';

  @override
  String get homeTourBmiMsg =>
      'BMI tự động tính từ cân nặng & chiều cao, phân loại theo chuẩn Châu Á. Chạm để xem thể trạng.';

  @override
  String get homeTourStepsTitle => '👟 Bước chân hôm nay';

  @override
  String get homeTourStepsMsg =>
      'Số bước tự đồng bộ từ Google Fit khi bạn đăng nhập bằng Google. Mục tiêu 10.000 bước/ngày.';

  @override
  String get homeTourWaterTitle => '💧 Nước uống hôm nay';

  @override
  String get homeTourWaterMsg =>
      'Bấm +250ml / +500ml để ghi lượng nước. Mục tiêu được tính theo cân nặng của bạn.';

  @override
  String get homeTourAiDiaryTitle => '📝 Nhật ký dinh dưỡng AI';

  @override
  String get homeTourAiDiaryMsg =>
      'Nhập tên món hoặc tải ẢNH món ăn, AI sẽ tính calo và các chất dinh dưỡng nạp vào.';

  @override
  String get homeTourAiWorkoutTitle => '🏋️ Nhật ký tập luyện AI';

  @override
  String get homeTourAiWorkoutMsg =>
      'Gõ hoạt động vừa tập (VD: \"chạy bộ 30 phút\"), AI tính calo đã đốt và lưu vào thống kê.';

  @override
  String get homeTourChatbotTitle => '🤖 Trợ lý Sức khỏe AI';

  @override
  String get homeTourChatbotMsg =>
      'Bong bóng chat để hỏi đáp mọi lúc về sức khỏe, dinh dưỡng, tập luyện.';

  @override
  String get homeTourMenuTitle => '📅 Thực đơn Dinh dưỡng AI';

  @override
  String get homeTourMenuMsg =>
      'Tab Thực đơn: nhờ AI thiết kế thực đơn ăn kiêng/ăn chay 7 ngày theo sở thích.';

  @override
  String get homeTourStatsTitle => '📈 Thống kê';

  @override
  String get homeTourStatsMsg =>
      'Xem biểu đồ calo nạp/đốt, xu hướng cân nặng & BMI theo 7 ngày.';

  @override
  String get homeTourProfileTitle => '👤 Cá nhân';

  @override
  String get homeTourProfileMsg =>
      'Cập nhật hồ sơ, đặt mục tiêu calo, hồ sơ sức khỏe, dự đoán calo và cài đặt.';

  @override
  String get homeTourSkip => 'Bỏ qua';

  @override
  String get homeNotifNutritionTitle => 'Dinh dưỡng hôm nay';

  @override
  String homeNotifNutritionLogged(int intake, int target) {
    return 'Bạn đã nạp $intake/$target kcal hôm nay.';
  }

  @override
  String homeNotifNutritionRemaining(int remaining) {
    return 'Còn $remaining kcal để đạt mục tiêu.';
  }

  @override
  String get homeNotifNutritionGoalMet => 'Bạn đã đạt/vượt mục tiêu!';

  @override
  String get homeNotifNutritionEmpty =>
      'Hôm nay bạn chưa ghi bữa ăn nào. Hãy dùng Nhật ký AI để bắt đầu nhé!';

  @override
  String get homeToday => 'Hôm nay';

  @override
  String homeNotifFitSynced(int steps, int calories) {
    return 'Đã đồng bộ: $steps bước • $calories kcal đã đốt hôm nay.';
  }

  @override
  String get homeNotifFitEmpty =>
      'Chưa có dữ liệu Google Fit hôm nay. Đăng nhập bằng Google để đồng bộ số bước.';

  @override
  String get homeJustUpdated => 'Vừa cập nhật';

  @override
  String get homeNotifWaterTitle => 'Nước uống';

  @override
  String homeNotifWaterLogged(String current, String target) {
    return 'Bạn đã uống ${current}L / ${target}L hôm nay.';
  }

  @override
  String get homeNotifWaterDrinkMore => 'Uống thêm để đạt mục tiêu nhé!';

  @override
  String get homeNotifWaterEnough => 'Tuyệt vời, đã đủ nước!';

  @override
  String get homeNotifWaterEmpty =>
      'Bạn chưa uống nước hôm nay. Bấm +250ml trên thẻ Nước uống để ghi lại.';

  @override
  String get homeNotifGoalMetTitle => 'Đạt mục tiêu ngày';

  @override
  String get homeNotifGoalMetMsg =>
      'Xuất sắc! Lượng calo nạp hôm nay rất sát mục tiêu của bạn 🌟.';

  @override
  String get homeNotifStreakTitle => 'Giữ vững phong độ';

  @override
  String homeNotifStreakMsg(int days) {
    return 'Bạn đã ghi nhật ký ăn uống $days ngày liên tục! Cố gắng duy trì nhé 💪.';
  }

  @override
  String get homeStreak => 'Chuỗi ngày';

  @override
  String get homeNotifications => 'Thông báo';

  @override
  String get homeMarkAllRead => 'Đọc tất cả';

  @override
  String get homeAllRead => 'Đã xem hết';

  @override
  String get homeAllMarkedRead => 'Đã đánh dấu toàn bộ thông báo là đã đọc';

  @override
  String get activitySedentary => 'Ít vận động (ngồi nhiều)';

  @override
  String get activityLight => 'Vận động nhẹ (1-3 buổi/tuần)';

  @override
  String get activityModerate => 'Vận động vừa (3-5 buổi/tuần)';

  @override
  String get activityActive => 'Vận động nhiều (6-7 buổi/tuần)';

  @override
  String get activityVeryActive => 'Rất nhiều / lao động nặng';

  @override
  String get goalLose => 'Giảm cân';

  @override
  String get goalMaintain => 'Giữ cân';

  @override
  String get goalGain => 'Tăng cân';

  @override
  String get termsHeaderTitle => 'Điều khoản sử dụng & Chính sách bảo mật';

  @override
  String get termsLastUpdated => 'Cập nhật lần cuối: Tháng 5/2026';

  @override
  String get termsThankYou => 'Cảm ơn bạn đã tin dùng HealthAI!';

  @override
  String get termsSection1Title =>
      'Mục đích sử dụng và Miễn trừ trách nhiệm y tế';

  @override
  String get termsSection1Body =>
      'HealthAI cung cấp thông tin thống kê, theo dõi calo và phân tích thói quen luyện tập. Chúng tôi không cung cấp lời khuyên y tế chuyên nghiệp. Vui lòng tham khảo ý kiến bác sĩ trước khi thay đổi chế độ dinh dưỡng hoặc tập luyện.';

  @override
  String get termsSection2Title => 'Thu thập và Xử lý Dữ liệu';

  @override
  String get termsSection2Body =>
      'Ứng dụng thu thập thông tin về chiều cao, cân nặng, giới tính và tuổi của bạn để cá nhân hóa chỉ số BMI và mức năng lượng tiêu hao. Dữ liệu tập luyện được nhập thủ công hoặc đồng bộ hóa trực tiếp qua Google Fit API.';

  @override
  String get termsSection3Title =>
      'Cam kết Bảo mật của bên thứ 3 (Google API Services)';

  @override
  String get termsSection3Body =>
      'Thông tin truy cập Google Fit tuân thủ hoàn toàn Chính sách dữ liệu người dùng của Google API Services. Chúng tôi không chia sẻ dữ liệu sức khỏe của bạn cho bất kỳ bên thứ ba nào ngoại trừ việc xử lý cục bộ trên thiết bị và máy chủ bảo mật của ứng dụng.';

  @override
  String get termsSection4Title => 'Quyền kiểm soát của Người dùng';

  @override
  String get termsSection4Body =>
      'Bạn có quyền ngắt kết nối Google Fit, sửa đổi hoặc xóa hoàn toàn thông tin cá nhân của mình bất kỳ lúc nào thông qua cài đặt ứng dụng.';

  @override
  String get termsSection5Title => 'Liên hệ & Đóng góp ý kiến';

  @override
  String get termsSection5Body =>
      'Mọi phản hồi xin gửi về email hỗ trợ: support@healthai.vn hoặc qua mục Đóng góp ý kiến trong ứng dụng.';

  @override
  String get historyTitle => 'Lịch sử tập luyện';

  @override
  String get historySearchHint => 'Tìm kiếm bài tập...';

  @override
  String get historyFilterByDate => 'Lọc theo ngày';

  @override
  String historyDateLabel(Object date) {
    return 'Ngày: $date';
  }

  @override
  String historyDurationLine(Object duration, Object info) {
    return '$duration phút • $info';
  }

  @override
  String get historyEmpty => 'Chưa có dữ liệu tập luyện';

  @override
  String get historyNoResults => 'Không tìm thấy kết quả phù hợp';

  @override
  String get onboardingWelcome => 'Chào mừng đến với HealthAI!';

  @override
  String get onboardingSubtitle =>
      'Cho chúng tôi biết một vài thông tin để cá nhân hóa mục tiêu calo và kế hoạch sức khỏe của bạn.';

  @override
  String get onboardingHeightHint => 'Nhập chiều cao 50 - 260 cm';

  @override
  String get onboardingHeightRange => 'Chiều cao phải từ 50 - 260 cm';

  @override
  String get onboardingWeightHint => 'Nhập cân nặng 20 - 400 kg';

  @override
  String get onboardingWeightRange => 'Cân nặng phải từ 20 - 400 kg';

  @override
  String get onboardingYourGoal => 'Mục tiêu của bạn';

  @override
  String get onboardingStart => 'BẮT ĐẦU';

  @override
  String get onboardingSaveError =>
      'Không thể lưu thông tin. Vui lòng thử lại.';

  @override
  String get recordsTitle => 'Hồ sơ Sức khỏe';

  @override
  String get recordsBmiUndefined => 'Không xác định';

  @override
  String get recordsBmiUnderweight => 'Thiếu cân';

  @override
  String get recordsBmiNormal => 'Bình thường';

  @override
  String get recordsBmiOverweight => 'Thừa cân';

  @override
  String get recordsBmiObeseI => 'Béo phì độ I';

  @override
  String get recordsBmiObeseII => 'Béo phì độ II';

  @override
  String get recordsUpdateWeight => 'Cập nhật cân nặng';

  @override
  String get recordsCurrentWeight => 'Cân nặng hiện tại';

  @override
  String get recordsNoData => 'Chưa có';

  @override
  String get recordsCalorieTarget => 'Mục tiêu calo nạp / ngày';

  @override
  String get recordsWeightTrendKg => 'Xu hướng cân nặng (kg)';

  @override
  String get recordsNeedTwo => 'Cần ít nhất 2 lần đo để hiển thị biểu đồ.';

  @override
  String recordsHistoryCount(int count) {
    return 'Lịch sử đo ($count)';
  }

  @override
  String get recordsEmpty =>
      'Chưa có dữ liệu đo. Nhấn \"Cập nhật cân nặng\" để bắt đầu theo dõi.';

  @override
  String get recordsDeleteTitle => 'Xóa bản ghi?';

  @override
  String get recordsDeleteConfirm => 'Bạn có chắc muốn xóa mốc đo này không?';

  @override
  String get recordsSavedWeight => 'Đã lưu cân nặng!';

  @override
  String get recordsErrorFallback => 'Lỗi';

  @override
  String get recordsEnterValidNumber => 'Nhập số hợp lệ';

  @override
  String get recordsWeightRange => 'Từ 20 đến 400 kg';

  @override
  String get recordsHeightRange => 'Từ 50 đến 260 cm';

  @override
  String get registerTitle => 'Tạo tài khoản';

  @override
  String get registerSubtitle => 'Tham gia cộng đồng HealthAI ngay hôm nay';

  @override
  String get registerFullName => 'Họ và tên';

  @override
  String get registerConfirmPassword => 'Nhập lại mật khẩu';

  @override
  String get registerSubmit => 'ĐĂNG KÝ';

  @override
  String get registerHaveAccount => 'Đã có tài khoản? Đăng nhập ngay';

  @override
  String get registerBirthDate => 'Ngày sinh';

  @override
  String get registerBirthDateRequired => 'Vui lòng chọn ngày sinh';

  @override
  String get registerGenderRequired => 'Vui lòng chọn giới tính';

  @override
  String registerFieldRequired(Object field) {
    return 'Vui lòng nhập $field';
  }

  @override
  String get registerPasswordMismatch => 'Mật khẩu nhập lại không khớp!';

  @override
  String get registerSuccess => 'Đăng ký thành công! Hãy đăng nhập.';

  @override
  String get registerUnknownError => 'Lỗi không xác định';

  @override
  String get walkTitle => 'Bắt đầu đi bộ';

  @override
  String get walkSubtitle =>
      'Chỉ đếm được khi màn hình này đang mở (không chạy nền). Hãy giữ điện thoại bên người trong lúc đi.';

  @override
  String get walkPermissionDenied =>
      'Trình duyệt từ chối quyền đọc cảm biến chuyển động. Trên iPhone: vào Cài đặt > Safari > bật \"Chuyển động & Định hướng\", rồi thử lại.';

  @override
  String get walkStepsUnit => 'bước';

  @override
  String get walkTime => 'Thời gian';

  @override
  String get walkDistance => 'Quãng đường';

  @override
  String get walkCalories => 'Calo';

  @override
  String get walkStart => 'Bắt đầu';

  @override
  String get walkFinishSave => 'Kết thúc & Lưu';

  @override
  String get walkNoSteps =>
      'Chưa ghi nhận được bước nào, hãy đi bộ rồi thử lại.';

  @override
  String walkActivityName(Object steps) {
    return 'Đi bộ ($steps bước, đếm qua cảm biến)';
  }

  @override
  String walkSavedResult(Object steps, Object calories) {
    return 'Đã lưu buổi đi bộ: $steps bước, $calories kcal!';
  }

  @override
  String walkSaveError(Object error) {
    return 'Lỗi khi lưu: $error';
  }

  @override
  String get healthPlanTitle => 'Kế hoạch Cá nhân AI';

  @override
  String get healthPlanEmpty => 'Chưa có kế hoạch nào';

  @override
  String get healthPlanEmptySubtitle => 'Hãy yêu cầu AI tạo kế hoạch cho bạn.';

  @override
  String get healthPlanCreateNow => 'Tạo kế hoạch ngay';

  @override
  String get healthPlanTab7DayMenu => 'Thực đơn 7 ngày';

  @override
  String get healthPlanTabWorkout => 'Lịch tập luyện';

  @override
  String healthPlanAdvice(Object status) {
    return 'Lời khuyên: $status';
  }

  @override
  String get healthPlanDefaultAdvice =>
      'Dựa trên chỉ số cơ thể của bạn, AI đã thiết kế một kế hoạch tối ưu.';

  @override
  String get healthPlanDisclaimer =>
      'Thực đơn do AI gợi ý chỉ mang tính tham khảo, không thay thế tư vấn của bác sĩ hoặc chuyên gia dinh dưỡng. Hãy điều chỉnh theo tình trạng sức khỏe cá nhân.';

  @override
  String healthPlanDayLabel(Object day) {
    return 'Ngày $day';
  }

  @override
  String get healthPlanViewDetail => 'Xem thực đơn chi tiết';

  @override
  String get healthPlanBreakfast => 'Sáng';

  @override
  String get healthPlanLunch => 'Trưa';

  @override
  String get healthPlanSnack => 'Snack';

  @override
  String get healthPlanDinner => 'Tối';

  @override
  String get healthPlanExerciseFallback => 'Bài tập';

  @override
  String healthPlanSetsReps(Object sets, Object reps, Object benefit) {
    return '$sets hiệp x $reps lần • $benefit';
  }

  @override
  String get mainNavHome => 'Trang chủ';

  @override
  String get mainNavMenu => 'Thực đơn';

  @override
  String get mainNavStats => 'Thống kê';

  @override
  String get mainNavProfile => 'Cá nhân';

  @override
  String get mainClearChatTooltip => 'Xóa hội thoại';

  @override
  String get mainWelcomeBody =>
      'Xin chào 👋 Mình là Trợ lý Sức khỏe AI của bạn!\n\nMình có thể tư vấn dinh dưỡng, gợi ý bài tập, hoặc ghi lại buổi tập giúp bạn (ví dụ: \"Tôi vừa chạy bộ 30 phút\"). Bạn cần mình giúp gì hôm nay?';

  @override
  String get mainQuickSuggestions => 'Gợi ý nhanh:';

  @override
  String get mainSuggestion1 => 'Tôi nên ăn gì để giảm cân?';

  @override
  String get mainSuggestion2 => 'Gợi ý bài tập cho người mới';

  @override
  String get mainSuggestion3 => 'Tôi vừa chạy bộ 30 phút';

  @override
  String get mainAssistantReplying => 'Trợ lý đang trả lời...';

  @override
  String get mainChatHint => 'Hỏi AI...';

  @override
  String get menuGenerate7DayWithAI => 'Tạo thực đơn 7 ngày bằng AI';

  @override
  String menuBannerBmiAdvice(String bmi) {
    return 'Đang đề xuất dựa trên BMI hiện tại của bạn: $bmi';
  }

  @override
  String get menuBannerNoPlanAdvice =>
      'Hãy tạo thực đơn cá nhân bằng cách nhấn nút \"Tạo thực đơn AI\" bên dưới!';

  @override
  String get menuBannerTitle => 'Thực đơn Dinh dưỡng AI';

  @override
  String get menuToday => 'Hôm nay';

  @override
  String get menuThisWeek => 'Tuần này';

  @override
  String get menuNoMealsToday => 'Chưa có thực đơn cho hôm nay.';

  @override
  String get menuNoMealsTodayHint => 'Hãy nhấn Tạo Thực Đơn AI ở góc dưới nhé!';

  @override
  String get menuMealPlanTitle => 'Kế hoạch Ăn uống';

  @override
  String menuPlanTotalKcal(int calories) {
    return 'Tổng kế hoạch: $calories kcal';
  }

  @override
  String get menuRegeneratingMeals => 'AI đang tạo lại thực đơn...';

  @override
  String get menuRegenerateRemaining => 'Tạo lại thực đơn cho các bữa còn lại';

  @override
  String get menuAllMealsLogged =>
      'Bạn đã ghi nhận đủ các bữa hôm nay, không còn bữa nào để tạo lại!';

  @override
  String menuRegeneratingFor(String meals) {
    return 'AI đang tạo lại thực đơn cho: $meals...';
  }

  @override
  String get menuRegenerateSuccess =>
      'Đã tạo lại thực đơn cho các bữa còn lại!';

  @override
  String menuRegenerateError(Object error) {
    return 'Lỗi tạo lại thực đơn: $error';
  }

  @override
  String get menuNoWeeklyPlan => 'Bạn chưa tạo thực đơn 7 ngày từ AI';

  @override
  String get menuCreateMenuNow => 'Tạo Thực Đơn Ngay';

  @override
  String get menuWeeklyPlanTitle => 'Thực đơn 7 ngày AI';

  @override
  String get menuNutritionMenu => 'Thực đơn dinh dưỡng';

  @override
  String menuMacros(Object carbs, Object protein, Object fat) {
    return 'Carb: ${carbs}g • Protein: ${protein}g • Fat: ${fat}g';
  }

  @override
  String get menuMacrosUpdating => 'Thông tin dinh dưỡng đang cập nhật';

  @override
  String get menuMealDefault => 'Bữa ăn';

  @override
  String get menuDishDefault => 'Món ăn';

  @override
  String menuServingSize(Object size) {
    return '⚖️ Định lượng: $size';
  }

  @override
  String get menuDeleteDishTitle => 'Xóa món ăn';

  @override
  String menuDeleteDishConfirmDay(Object mealType, Object dayName) {
    return 'Bạn có chắc chắn muốn xóa bữa $mealType này của $dayName?';
  }

  @override
  String menuDeleteDishConfirm(Object mealType) {
    return 'Bạn có chắc chắn muốn xóa bữa $mealType này?';
  }

  @override
  String get menuSelectDishFirst =>
      'Vui lòng tùy chỉnh chọn món trước khi thêm vào nhật ký!';

  @override
  String menuLoggingMeal(Object name) {
    return 'Đang ghi nhận \"$name\" vào nhật ký ăn uống hôm nay...';
  }

  @override
  String menuLoggedMeal(Object mealType, Object name) {
    return 'Đã ghi nhận bữa $mealType: $name vào nhật ký hôm nay!';
  }

  @override
  String menuLogMealError(Object error) {
    return 'Lỗi ghi nhận bữa ăn: $error';
  }

  @override
  String get menuCustomizeMealTitle => 'Tùy chỉnh bữa ăn';

  @override
  String menuChangeMealFor(Object mealType) {
    return 'Thay đổi món ăn cho bữa $mealType:';
  }

  @override
  String get menuEnterDishHint => 'Nhập tên món ăn...';

  @override
  String get menuAiAnalyzing => '🤖 AI đang phân tích dinh dưỡng...';

  @override
  String menuAnalysisComplete(Object name) {
    return '✅ Phân tích hoàn tất: $name';
  }

  @override
  String get menuActualServing => 'Khẩu phần thực tế:';

  @override
  String get menuPortionHalf => 'x0.5 (Nửa)';

  @override
  String get menuPortionStandard => 'x1.0 (Chuẩn)';

  @override
  String get menuPortionMore => 'x1.5 (Nhiều)';

  @override
  String get menuPortionDouble => 'x2.0 (Gấp đôi)';

  @override
  String menuOriginalServing(Object size) {
    return 'Định lượng gốc: $size';
  }

  @override
  String menuEnergyKcal(int calories) {
    return 'Năng lượng: $calories kcal';
  }

  @override
  String menuMacrosDecimal(Object carbs, Object protein, Object fat) {
    return 'Carb: ${carbs}g • Protein: ${protein}g • Fat: ${fat}g';
  }

  @override
  String get menuNotValidFood =>
      'Đây không phải là thức ăn hoặc đồ uống hợp lệ. Vui lòng nhập lại!';

  @override
  String get menuCannotAnalyze =>
      'Không thể phân tích món ăn này. Vui lòng thử lại!';

  @override
  String get menuCheckWithAI => 'Kiểm tra AI';

  @override
  String get menuUpdatingSyncing =>
      'Đang cập nhật thực đơn và đồng bộ dữ liệu...';

  @override
  String menuSyncedMealUpdated(Object mealType, Object name) {
    return 'Đã đồng bộ và cập nhật bữa $mealType thành món \"$name\"!';
  }

  @override
  String menuSyncError(Object error) {
    return 'Lỗi đồng bộ thực đơn: $error';
  }

  @override
  String get menuAiAssistantTitle => 'Trợ lý thiết lập Thực đơn AI';

  @override
  String get menuProfileAnalysis => 'Phân tích hồ sơ của bạn';

  @override
  String get menuCurrentBmi => 'Chỉ số BMI hiện tại';

  @override
  String menuBmiBalanced(Object bmi) {
    return '$bmi · Cân đối';
  }

  @override
  String get menuSuggestedGoal => 'Mục tiêu đề xuất';

  @override
  String get menuGoalMaintain => 'Duy trì & tăng cơ giảm mỡ';

  @override
  String get menuAllergyPrompt =>
      'Bạn có bị dị ứng hay cần kiêng cữ món ăn nào không? Cho AI biết để thiết kế thực đơn 7 ngày phù hợp nhất.';

  @override
  String get menuAllergyHint =>
      'VD: \"Tôi dị ứng hải sản\", \"Tôi ăn chay\"...';

  @override
  String get menuDesigningPlan =>
      'AI đang thiết kế thực đơn 7 ngày phù hợp với bạn...';

  @override
  String get menuPlanCreatedSuccess =>
      'Thực đơn 7 ngày của bạn đã được AI tạo thành công!';

  @override
  String menuCreatePlanError(Object error) {
    return 'Lỗi tạo thực đơn: $error';
  }

  @override
  String get guideTitle => 'Hướng dẫn sử dụng';

  @override
  String get guideQuickTourButton => 'Khám phá nhanh (Interactive Tour)';

  @override
  String get guideCard1Title => '1. Trợ lý Sức khỏe AI';

  @override
  String get guideCard1Desc => 'Trò chuyện, phân tích & ghi chép bằng AI';

  @override
  String get guideCard1Step1 =>
      'Trò chuyện trực tiếp: Nhấn bong bóng Robot tròn ở góc màn hình để hỏi đáp về sức khỏe, dinh dưỡng, tập luyện.';

  @override
  String get guideCard1Step2 =>
      'Ghi buổi tập bằng lời: Gõ \"Tôi vừa chạy bộ 30 phút\", AI tự tính calo đã đốt và cho nút \"Lưu\" vào nhật ký.';

  @override
  String get guideCard1Step3 =>
      'Lưu nhật ký: Bấm \"Lưu\" trên bong bóng của AI để đồng bộ calo vào biểu đồ thống kê.';

  @override
  String get guideCard2Title => '2. Dinh dưỡng: Phân tích & Thực đơn AI';

  @override
  String get guideCard2Desc => 'Đếm calo món ăn và lập thực đơn 7 ngày';

  @override
  String get guideCard2Step1 =>
      'Phân tích món ăn: Ở thẻ \"Nhật ký dinh dưỡng AI\", nhập tên món hoặc tải ẢNH món ăn lên, AI sẽ ước tính calo và các chất (đạm, tinh bột, béo).';

  @override
  String get guideCard2Step2 =>
      'Tạo thực đơn 7 ngày: Vào tab Thực đơn, bấm \"Tạo thực đơn AI\" và mô tả nhu cầu (ví dụ: \"Ăn chay giảm cân 1800kcal\").';

  @override
  String get guideCard2Step3 =>
      'Chỉnh sửa món: Nhấn biểu tượng cây bút ở mỗi món để thay thế; AI cảnh báo nếu vượt calo mục tiêu.';

  @override
  String get guideCard3Title => '3. Mục tiêu Calo cá nhân (TDEE) & BMI';

  @override
  String get guideCard3Desc => 'Mục tiêu calo tính riêng cho bạn';

  @override
  String get guideCard3Step1 =>
      'Đặt mục tiêu: Vào Cá nhân → \"Mục tiêu & Mức vận động\" chọn Giảm/Giữ/Tăng cân và mức vận động.';

  @override
  String get guideCard3Step2 =>
      'Mục tiêu calo tự động: Hệ thống tính lượng calo nạp mỗi ngày (TDEE) dựa trên cân nặng, chiều cao, tuổi, giới tính và mục tiêu — thay cho con số cố định.';

  @override
  String get guideCard3Step3 =>
      'BMI chuẩn Châu Á: Chỉ số BMI phân loại theo mốc Việt Nam (Thiếu cân → Béo phì độ II), hiển thị trực quan trên thẻ ở Trang chủ.';

  @override
  String get guideCard4Title => '4. Hồ sơ Sức khỏe & Dự đoán ML';

  @override
  String get guideCard4Desc => 'Theo dõi cân nặng và dự đoán calo tiêu hao';

  @override
  String get guideCard4Step1 =>
      'Ghi cân nặng: Vào Cá nhân → \"Hồ sơ sức khỏe\", bấm \"Cập nhật cân nặng\" để lưu số đo; app vẽ biểu đồ xu hướng cân nặng & BMI thật theo thời gian.';

  @override
  String get guideCard4Step2 =>
      'Dự đoán calo (AI/ML): Vào \"Dự đoán calo tiêu hao\", chọn bài tập và nhập thời gian — mô hình Học máy sẽ ước tính lượng calo đốt (các chỉ số cơ thể tự điền từ hồ sơ).';

  @override
  String get guideCard5Title => '5. Nước uống & Bước chân (Google Fit)';

  @override
  String get guideCard5Desc => 'Theo dõi vận động và nước uống hằng ngày';

  @override
  String get guideCard5Step1 =>
      'Uống nước: Trên Trang chủ, dùng thẻ \"Nước uống\" với nút nhanh +250ml / +500ml; mục tiêu nước tính theo cân nặng.';

  @override
  String get guideCard5Step2 =>
      'Đồng bộ Google Fit: Đăng nhập bằng Google (có Google Fit) — app tự động lấy SỐ BƯỚC hằng ngày và hiển thị trên thẻ \"Bước chân hôm nay\".';

  @override
  String get guideCard5Step3 =>
      'Đồng bộ lại: Nếu phiên Google hết hạn, bấm \"ĐĂNG NHẬP LẠI\" trên thông báo để kết nối lại.';

  @override
  String get guideCard6Title => '6. Tài khoản & Cài đặt';

  @override
  String get guideCard6Desc => 'Quản lý hồ sơ và bảo mật';

  @override
  String get guideCard6Step1 =>
      'Sửa hồ sơ: Nhấn thẻ tên ở đầu trang Cá nhân để sửa Tên, Giới tính, Chiều cao, Cân nặng, Tuổi cùng lúc.';

  @override
  String get guideCard6Step2 =>
      'Bảo mật: Đổi mật khẩu trong mục \"Tài khoản & Bảo mật\"; nếu quên mật khẩu, dùng \"Quên mật khẩu?\" ở màn đăng nhập để nhận mã OTP qua email.';

  @override
  String get guideCard6Step3 =>
      'Giao diện & Dữ liệu: Bật/tắt Chế độ tối; có thể xóa tài khoản vĩnh viễn trong \"Vùng nguy hiểm\".';
}
