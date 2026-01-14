// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:equatable/equatable.dart';

class Car extends Equatable {
  final String name;
  final String imageLink;
  const Car({
    required this.name,
    required this.imageLink,
  });

  Car copyWith({
    String? name,
    String? imageLink,
  }) {
    return Car(
      name: name ?? this.name,
      imageLink: imageLink ?? this.imageLink,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'imageLink': imageLink,
    };
  }

  factory Car.fromMap(Map<String, dynamic> map) {
    return Car(
      name: map['name'] as String,
      imageLink: map['imageLink'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Car.fromJson(String source) =>
      Car.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  bool get stringify => true;

  @override
  List<Object> get props => [name, imageLink];
}
