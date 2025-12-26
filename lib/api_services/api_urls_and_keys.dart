class AppApiUrlsAndKeys {
  //
  static AppApiUrlsAndKeys instance = AppApiUrlsAndKeys.init();

  AppApiUrlsAndKeys.init();

  AppApiUrlsAndKeys? appApiUrlsAndKeys;

  // base urls
  var baseUrl = "";

  // x-timezone
  String xTimezone = "Asia/Karachi";

  // google base urls
  var googleBaseUrl = "https://maps.googleapis.com/maps/api";

  // google maps key
  String googleMapsKey = "";

  // open ai base urls
  var openAiBaseUrl = "https://api.openai.com/v1";

  // open ai key
  String openAiApiKey = "";

  // payment urls
  var paymentUrl = "";

  // x-access-token
  String xAccessToken = "";

  // time zone urls
  var timeZoneUrl = "http://ip-api.com";

  // pico voice key
  String picoVoiceIosKey = "";

  String picoVoiceAndroidKey = "";

  // gemini ai key
  String geminiAiApiKey = "";
}
