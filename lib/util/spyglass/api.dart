import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

import 'package:kalium_wallet_flutter/service_locator.dart';
import 'package:kalium_wallet_flutter/util/sharedprefsutil.dart';
import 'package:kalium_wallet_flutter/util/spyglass/representative_node.dart';

class SpyglassAPI {
  static const String API_URL = 'https://spyglass-api.prussia.dev/banano/v1';
  static const double minimumDaysTracked = 30;
  static const double minimumSemiAnnualUptime = 90;

  static Future<String?> getAndCacheAPIResponse() async {
    try {
      http.Response response =
          await http.get(Uri.parse(API_URL + '/representatives/scores'));
      if (response.statusCode != 200) {
        return null;
      }
      _trustedNodes(response.body);
      await sl.get<SharedPrefsUtil>().setRepresentativesCache(response.body);
      return response.body;
    } catch (e) {
      sl.get<Logger>().w("Failed to fetch representatives: $e");
      return null;
    }
  }

  static Future<List<RepresentativeNode>?> getVerifiedNodes() async {
    String? responseBody = await getAndCacheAPIResponse();
    if (responseBody == null) {
      return null;
    }
    return _trustedNodes(responseBody);
  }

  static Future<List<RepresentativeNode>?> getCachedVerifiedNodes() async {
    String? cachedResponse =
        await sl.get<SharedPrefsUtil>().getRepresentativesCache();
    if (cachedResponse == null) {
      return null;
    }
    return _trustedNodes(cachedResponse);
  }

  static List<RepresentativeNode> _trustedNodes(String scoresJson) {
    return (json.decode(scoresJson) as List)
        .map((e) => RepresentativeNode.fromJson(e))
        .where((node) =>
            node.online &&
            node.daysAge > minimumDaysTracked &&
            node.uptimePercentSemiAnnual >= minimumSemiAnnualUptime)
        .toList();
  }
}
