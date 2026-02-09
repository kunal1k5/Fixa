class AiService {
  const AiService();

  Future<Map<String, dynamic>> detectDamage({
    required String imagePath,
    required String deviceModel,
  }) async {
    return <String, dynamic>{
      'deviceModel': deviceModel,
      'imagePath': imagePath,
      'detectedIssues': <String>['Screen damage'],
      'confidence': 'High',
      'source': 'ui-placeholder',
    };
  }

  Future<Map<String, dynamic>> suggestPrice({
    required String deviceModel,
    required List<String> issues,
    required String shopId,
  }) async {
    return <String, dynamic>{
      'deviceModel': deviceModel,
      'issues': issues,
      'shopId': shopId,
      'minPrice': 1500,
      'maxPrice': 1800,
      'currency': 'INR',
      'source': 'ui-placeholder',
    };
  }

  Future<Map<String, dynamic>> predictDuration({
    required String deviceModel,
    required List<String> issues,
  }) async {
    return <String, dynamic>{
      'deviceModel': deviceModel,
      'issues': issues,
      'etaHours': 6,
      'source': 'ui-placeholder',
    };
  }

  Future<Map<String, dynamic>> checkFraudDuplicate({
    required String customerId,
    required Map<String, dynamic> device,
    required List<String> issues,
  }) async {
    return <String, dynamic>{
      'customerId': customerId,
      'device': device,
      'issues': issues,
      'isDuplicate': false,
      'riskScore': 0.1,
      'source': 'ui-placeholder',
    };
  }
}
