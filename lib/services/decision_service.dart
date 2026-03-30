import 'package:flutter/foundation.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/decision_result.dart';

class DecisionService extends ChangeNotifier {

  DecisionResult? currentResult;
  bool isLoading = false;
  String? errorMessage;

  final String _apiKey = '';

  Future<void> analyzeDecision(String decisionPrompt) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final model = GenerativeModel(
          model: ('gemini-2.5-flash'), apiKey: _apiKey);
      final prompt = '''
     
     You are an expert decision-making. The user is trying to make decision; "$decisionPrompt".
     Please Provide exactly 3 section of markdown:
     1. ### Pros and Cons 
     Provide a detailed pros and cons list
     
     2. ### Comparison table 
     if Applicable, provide a comparison table comparing the main alternatives. 
     
     3. ###SWOT Analysis
     Provide SWOT (Strength, Weakness, Oppurturnity, Threats) Analysis for the decisiom
     
     Ensure the markdown is well-informed and easy to read
     Do not Include extra Text outside of these headers. 
     
    ''';

      final response = await model.generateContent([Content.text(prompt)]);
      currentResult = _parseResponse(response.text ?? '', decisionPrompt);


    } catch (e) {
      errorMessage = 'faile: $e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  DecisionResult _parseResponse(String text, String decision) {
    final parts = text.split('###');
    return DecisionResult(
        decision: decision,
        prosAndcons: parts.length > 1 ? parts[1]: text,
        comparisonTable: parts.length > 2 ? parts[2]: "NO TABLE",
        swotAnalysis: parts.length > 3 ? parts[3]: "NO SWOT",
    );
  }

}