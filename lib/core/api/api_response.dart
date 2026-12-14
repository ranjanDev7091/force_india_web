class ApiResponse {
  final bool success;
  final String message;
  final dynamic data;
  final Map<String, dynamic> raw;

  const ApiResponse({
    required this.success,
    required this.message,
    this.data,
    this.raw = const {},
  });

  factory ApiResponse.fromJson(dynamic responseData, {int? statusCode}) {
    if (responseData is Map<String, dynamic>) {
      final dynamic statusVal = responseData['STATUS'] ??
          responseData['status'] ??
          responseData['success'];

      final bool isOk = statusVal is bool
          ? statusVal
          : statusVal is int
          ? statusVal == 1 || statusVal == 200
          : statusVal is String
          ? (statusVal.toUpperCase() == 'SUCCESS' ||
          statusVal.toLowerCase() == 'true' ||
          statusVal == '200' ||
          statusVal == '1')
          : (statusCode != null &&
          statusCode >= 200 &&
          statusCode < 300);

      final dynamic msgVal = responseData['MESSAGE'] ??
          responseData['message'] ??
          responseData['msg'] ??
          '';

      final dynamic dataVal = responseData.containsKey('DATA')
          ? responseData['DATA']
          : (responseData.containsKey('data')
          ? responseData['data']
          : responseData);

      return ApiResponse(
        success: isOk,
        message: msgVal.toString(),
        data: dataVal,
        raw: responseData,
      );
    }

    return ApiResponse(
      success: statusCode != null && statusCode >= 200 && statusCode < 300,
      message: '',
      data: responseData,
    );
  }

  factory ApiResponse.error(String msg) {
    return ApiResponse(success: false, message: msg);
  }
}