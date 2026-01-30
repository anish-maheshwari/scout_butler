import 'package:http/http.dart' as http;
import 'package:html/parser.dart' show parse;
import 'package:html/dom.dart';
import '../generated/protocol.dart';

class Scraper {
  static Future<CheckResult> checkMission(Mission mission) async {
    try {
      final response = await http.get(
        Uri.parse(mission.url),
        headers: {
          'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
          'Accept': 'text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/webp,image/apng,*/*;q=0.8',
          'Accept-Language': 'en-US,en;q=0.9',
        },
      );
      
      if (response.statusCode != 200) {
        return _createResult(
          mission, 
          false, 
          'Failed to load page: ${response.statusCode}'
        );
      }

      final document = parse(response.body);
      
      // Update Mission Metadata (Image, Price, etc.)
      _updateMetadata(mission, document);

      bool allConditionsMet = true;
      List<String> logs = [];

      // If no conditions, just return success for loading the page
      if (mission.conditions == null || mission.conditions!.isEmpty) {
        return _createResult(mission, true, 'Page loaded successfully. Metadata updated.');
      }

      for (var condition in mission.conditions!) {
         bool met = false;
         String log = '';

         switch (condition.type) {
           case ConditionType.status200:
             met = response.statusCode == 200;
             log = 'Status 200: $met';
             break;
           case ConditionType.textExists:
             met = document.body?.text.contains(condition.param) ?? false;
             log = 'Text "${condition.param}" exists: $met';
             break;
           case ConditionType.textNotExists:
             met = !(document.body?.text.contains(condition.param) ?? false);
             log = 'Text "${condition.param}" does NOT exist: $met';
             break;
           case ConditionType.selectorExists:
             met = document.querySelector(condition.param) != null;
             log = 'Selector "${condition.param}" exists: $met';
             break;
           case ConditionType.priceLessThan:
             final currentPrice = mission.lastPrice ?? 0.0;
             final targetPrice = double.tryParse(condition.param) ?? 0.0;
             met = currentPrice > 0 && currentPrice < targetPrice;
             log = 'Price ($currentPrice) < Target ($targetPrice): $met';
             break;
           case ConditionType.priceGreaterThan:
             final currentPrice = mission.lastPrice ?? 0.0;
             final targetPrice = double.tryParse(condition.param) ?? 0.0;
             met = currentPrice > 0 && currentPrice > targetPrice;
             log = 'Price ($currentPrice) > Target ($targetPrice): $met';
             break;
           case ConditionType.sizeEquals:
             met = mission.lastSize?.toLowerCase() == condition.param.toLowerCase();
             log = 'Size (${mission.lastSize}) == Target (${condition.param}): $met';
             break;
         }

         if (!met) allConditionsMet = false;
         logs.add(log);
      }

      return _createResult(
        mission, 
        allConditionsMet, 
        logs.join('\n')
      );

    } catch (e) {
      return _createResult(mission, false, 'Error: $e');
    }
  }

  static void _updateMetadata(Mission mission, Document document) {
    // 1. Extract Image
    mission.imageUri = document.querySelector('meta[property="og:image"]')?.attributes['content'] ??
                      document.querySelector('meta[name="twitter:image"]')?.attributes['content'] ??
                      document.querySelector('link[rel="image_src"]')?.attributes['href'];

    // 2. Extract Price (multiple site patterns)
    String? priceText = document.querySelector('meta[property="og:price:amount"]')?.attributes['content'] ??
                        document.querySelector('.a-price-whole')?.text ?? // Amazon
                        document.querySelector('._30jeq3')?.text ?? // Flipkart
                        _extractVijaySalesPrice(document) ?? // Vijay Sales (VSP ₹82900, vsprice, offerprice)
                        _extractPriceFromBody(document);   // Fallback: first ₹ number in body
    
    if (priceText != null) {
      final numericPart = priceText.replaceAll(RegExp(r'[^0-9.]'), '');
      mission.lastPrice = double.tryParse(numericPart);
    }

    // 3. Extract Size (Very site-specific, basic attempt)
    mission.lastSize = document.querySelector('.size-selection-value')?.text ?? 
                       document.querySelector('._1q87_H')?.text ?? // Flipkart size
                       document.querySelector('[class*="size"]')?.text;
  }

  /// Vijay Sales: look for vsprice, offerprice, VSP/MRP price text
  static String? _extractVijaySalesPrice(Document document) {
    // Selectors that often wrap price on Vijay Sales
    final selectors = [
      '[class*="vsprice"]',
      '[class*="offerprice"]',
      '[class*="vs-price"]',
      '.offerprice__logo',
      '[class*="MRP"]',
    ];
    for (final sel in selectors) {
      final el = document.querySelector(sel);
      if (el != null) {
        final text = el.text?.trim();
        if (text != null && text.isNotEmpty) {
          final match = RegExp(r'₹?\s*([0-9,]+(?:\.[0-9]+)?)').firstMatch(text);
          if (match != null) return match.group(1);
        }
      }
    }
    return null;
  }

  /// Fallback: find first price-like number (₹ 82900 or 82900) in main content
  static String? _extractPriceFromBody(Document document) {
    final body = document.body?.innerHtml ?? '';
    // Match ₹ followed by digits (with optional commas)
    final match = RegExp(r'₹\s*([0-9,]+(?:\.[0-9]+)?)').firstMatch(body);
    if (match != null) return match.group(1);
    // Match common price class patterns
    final priceEl = document.querySelector('[class*="price"]');
    if (priceEl != null) {
      final m = RegExp(r'([0-9,]+(?:\.[0-9]+)?)').firstMatch(priceEl.text ?? '');
      if (m != null) return m.group(1);
    }
    return null;
  }

  static CheckResult _createResult(Mission mission, bool success, String message) {
    return CheckResult(
      missionId: mission.id ?? 0, // Use 0 if ID not yet assigned
      timestamp: DateTime.now(),
      success: success,
      message: message,
    );
  }
}
