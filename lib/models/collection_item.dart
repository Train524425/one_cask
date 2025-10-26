import 'package:equatable/equatable.dart';

class CollectionItem extends Equatable {
  final String id;
  final String name;
  final String year;
  final String number;
  final String series;
  final String imagePath;

  const CollectionItem({
    required this.id,
    required this.name,
    required this.year,
    required this.number,
    required this.series,
    required this.imagePath,
  });

  factory CollectionItem.fromJson(Map<String, dynamic> json) {
    return CollectionItem(
      id: json['id'] as String,
      name: json['name'] as String,
      year: json['year'] as String,
      number: json['number'] as String,
      series: json['series'] as String,
      imagePath: json['imagePath'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'year': year,
      'number': number,
      'series': series,
      'imagePath': imagePath,
    };
  }

  @override
  List<Object?> get props => [id, name, year, number, series, imagePath];
}

