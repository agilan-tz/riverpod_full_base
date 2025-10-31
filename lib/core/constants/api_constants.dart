class ApiConstants {
  static const String baseUrl = 'https://dev-telthcare.tamilzorous.com/';

  // Auth endpoints
  static var PRIVACY_POLICY = 'https://mytelth.com/privacy-policy.html';
  static var TERM_CONDITIONS = 'https://mytelth.com/terms-conditions.html';
  static var REFUND_POLICY =
      'https://mytelth.com/cancellation-and-refund-policy.html';

  // API prefix
  static const String _baseApi = "api/";

  static const String PROVIDER = "${_baseApi}provider";
  static const String COMPLAINT = "${_baseApi}complaint";
  static const String USER_UPDATE = "${_baseApi}user_update/";
  static const String HEALTH_REPORT = "${_baseApi}health_report";
  static const String PROFILE = "${_baseApi}profile";
  static const String FAQ = "${_baseApi}faq";
  static const String HEALTH_RESULT = "${_baseApi}health_result";
  static const String APPOINTMENT = "${_baseApi}appointment";
  static const String NOTIFICATION = "${_baseApi}notification";
  static const String APPOINTMENT_REVIEW = "${_baseApi}appointment_review";
  static const String SUPPORT_INFO = "${_baseApi}supportinfo";
  static const String CLINIC = "${_baseApi}clinic";
  static const String V2_PROVIDER = "${_baseApi}v2/provider";
  static const String city = "${_baseApi}city";

  static const String appointments = "/appointments";
  static const String list = "/list";
  static const String request = "/request";
  static const String check_already_exist = "/check_already_exist";
  static const String send_otp = "/send-otp";
  static const String documents = "/documents";
  static const String login = "/login";
  static const String register = "/register";
  static const String update = "/update";
  static const String signup = "/signup";
  static const String upload = "/upload";
  static const String update_document = "/update_document";
  static const String earnings = "/earnings";
  static const String send = "/send";
  static const String profile = "/profile";
  static const String profile_image = "/profile_image";
  static const String update_status = "/update_status";
  static const String read = "/read";
  static const String report = "/report";

  static const String PROVIDER_PROFILE = "$PROVIDER$profile";
  static const String PROVIDER_PROFILE_UPDATE = "$PROVIDER$profile$update";
  static const String PROVIDER_PROFILE_IMAGE = "$PROVIDER$profile_image";
  static const String PROVIDER_REPORT = "$V2_PROVIDER$report";

  static const String PROVIDER_CHECK_ALREADY_EXIST =
      "$PROVIDER$check_already_exist";
  static const String PROVIDER_SEND_OTP = "$PROVIDER$send_otp";
  static const String PROVIDER_LOGIN = "$PROVIDER$login";
  static const String PROVIDER_SIGN_UP = "$PROVIDER$signup";

  static const String PROVIDER_DOCUMENTS = "$PROVIDER$documents";
  static const String PROVIDER_UPLOAD_DOCUMENTS = "$PROVIDER$upload$documents";
  static const String PROVIDER_UPDATE_DOCUMENT = "$PROVIDER$update_document";
  static const String PROVIDER_UPDATE_STATUS = "$PROVIDER$update_status";

  static const String PROVIDER_EARNINGS = "$PROVIDER$earnings";
  static const String PROVIDER_TODAYS_SCHEDULE = "$PROVIDER$request$list";

  static const String PROVIDER_APPOINTMENTS = "$PROVIDER$appointments";

  static const String NOTIFICATION_LIST = "$NOTIFICATION$list";
  static const String NOTIFICATION_READ = "$NOTIFICATION$read";

  static const String PROVIDER_REQUEST_LIST = "$PROVIDER$request$list";

  static const String PROVIDER_REQUEST_SEND = "$PROVIDER$request$send";

  static const String CITY_LIST = "$city$list";

}
