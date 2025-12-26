class ApisEndPoints {
  // app end points
  static String sendVerificationCode(String baseUrl) =>
      "$baseUrl/send-verification-code";
}

class ApisParameters {
  // app parameters
  dynamic noParameters() {
    return {};
  }

  dynamic sendVerificationCode({
    String? isoCode,
    String? phoneNumber,
    String? username,
  }) {
    return {
      if (isoCode != null) 'iso_code': isoCode,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (username != null) 'username': username,
    };
  }
}
