class ApiStrings {
  //
  static ApiStrings instance = ApiStrings.init();

  ApiStrings.init();

  ApiStrings? apiStrings;

  //
  anUnexpectedErrorOccurred() {
    return "An unexpected error occurred.";
  }

  errorOccurredWithCode() {
    return "Error occurred with code";
  }

  requestTimedOutPleaseTryAgain() {
    return "Request timed out. Please try again.";
  }

  serverTookTooLongToRespond() {
    return "Server took too long to respond.";
  }

  requestTookTooLongToSend() {
    return "Request took too long to send.";
  }

  noInternetConnection() {
    return "No Internet connection";
  }

  badResponseFromServer() {
    return "Bad response from server.";
  }

  badRequest() {
    return "Bad Request";
  }

  unableToProcess() {
    return "Unable to process";
  }

  apiNotRespondedInTime() {
    return "Api not responded in time";
  }

  unAuthorizedRequest() {
    return "UnAuthorized request";
  }
}
