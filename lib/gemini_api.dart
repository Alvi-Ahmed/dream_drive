import 'package:car_selector/car.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiAPI {
  GeminiAPI();

  Future<String?> getCarDetails(String carName) async {
    final model = GenerativeModel(
        model: 'gemini-1.5-flash',
        apiKey: "Your-API-Key-Here",);
    final content = [Content.text('give me short details of the car $carName')];
    final response = await model.generateContent(content);
    print(response.text);
    return response.text;
  }

  Future<List<Car>> getCarSuggestions(String prompString) async {
    // Construct a Gemini prompt based on budget and car type
    String prompt =
        'List cars for a user with $prompString and great comfort, using this JSON schema:\n\n'
        'Car = {"name": string,"imageLink": string}\n'
        'Return: Array<Car>';

    // Create a Gemini model instance
    final model = GenerativeModel(
        model: 'gemini-1.5-flash-latest',
        apiKey: "Your-API-Key-Here",
        generationConfig:
            GenerationConfig(responseMimeType: 'application/json'));

    // Generate text using the model

    final response = await model.generateContent([Content.text(prompt)]);
    //
    // List<Map<String, dynamic>> jsonData = jsonDecode(response.text!).cast<Map<String, dynamic>>();
    List<Car> carList = [];
    List<dynamic> jsonData = jsonDecode(response.text!);
    for (dynamic carJson in jsonData) {
      Car car = Car.fromMap(carJson as Map<String, dynamic>);

      carList.add(car);
    }

    //

    // List<Car> carList = jsonDecode(response.text!)
    //     .map((carJson) => Car.fromMap(carJson))
    //     .toList();
    // List<Map<String, dynamic>> jsonData = jsonDecode(response.text!);
    // print(jsonData);

    // // Parse the response into a list of Car objects

    // List<Car> carList = [];
    // for (Map<String, dynamic> carJson in jsonData) {
    //   Car car = Car.fromMap(carJson);

    //   carList.add(car);
    // }
    print(carList[0].name);

    return carList;
  }
}
