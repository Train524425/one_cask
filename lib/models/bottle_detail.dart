import 'package:equatable/equatable.dart';

class BottleDetail extends Equatable {
  final String id;
  final String name;
  final String year;
  final String number;
  final String series;
  final String imagePath;
  final String distillery;
  final String region;
  final String country;
  final String type;
  final String ageStatement;
  final String filled;
  final String bottled;
  final String caskNumber;
  final String abv;
  final String size;
  final String finish;
  final String tastingNotesVideo;
  final String tastingNotesBy;
  final String nose;
  final String palate;
  final String finishNotes;
  final List<HistoryEvent> history;

  const BottleDetail({
    required this.id,
    required this.name,
    required this.year,
    required this.number,
    required this.series,
    required this.imagePath,
    required this.distillery,
    required this.region,
    required this.country,
    required this.type,
    required this.ageStatement,
    required this.filled,
    required this.bottled,
    required this.caskNumber,
    required this.abv,
    required this.size,
    required this.finish,
    required this.tastingNotesVideo,
    required this.tastingNotesBy,
    required this.nose,
    required this.palate,
    required this.finishNotes,
    required this.history,
  });

  factory BottleDetail.fromJson(Map<String, dynamic> json) {
    return BottleDetail(
      id: json['id'] as String,
      name: json['name'] as String,
      year: json['year'] as String,
      number: json['number'] as String,
      series: json['series'] as String,
      imagePath: json['imagePath'] as String,
      distillery: json['distillery'] as String,
      region: json['region'] as String,
      country: json['country'] as String,
      type: json['type'] as String,
      ageStatement: json['ageStatement'] as String,
      filled: json['filled'] as String,
      bottled: json['bottled'] as String,
      caskNumber: json['caskNumber'] as String,
      abv: json['abv'] as String,
      size: json['size'] as String,
      finish: json['finish'] as String,
      tastingNotesVideo: json['tastingNotesVideo'] as String,
      tastingNotesBy: json['tastingNotesBy'] as String,
      nose: json['nose'] as String,
      palate: json['palate'] as String,
      finishNotes: json['finishNotes'] as String,
      history: (json['history'] as List)
          .map((e) => HistoryEvent.fromJson(e as Map<String, dynamic>))
          .toList(),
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
      'distillery': distillery,
      'region': region,
      'country': country,
      'type': type,
      'ageStatement': ageStatement,
      'filled': filled,
      'bottled': bottled,
      'caskNumber': caskNumber,
      'abv': abv,
      'size': size,
      'finish': finish,
      'tastingNotesVideo': tastingNotesVideo,
      'tastingNotesBy': tastingNotesBy,
      'nose': nose,
      'palate': palate,
      'finishNotes': finishNotes,
      'history': history.map((e) => e.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [
    id,
    name,
    year,
    number,
    series,
    imagePath,
    distillery,
    region,
    country,
    type,
    ageStatement,
    filled,
    bottled,
    caskNumber,
    abv,
    size,
    finish,
    tastingNotesVideo,
    tastingNotesBy,
    nose,
    palate,
    finishNotes,
    history,
  ];
}

class HistoryEvent extends Equatable {
  final String label;
  final String title;
  final String description;
  final List<String> attachments;

  const HistoryEvent({
    required this.label,
    required this.title,
    required this.description,
    required this.attachments,
  });

  factory HistoryEvent.fromJson(Map<String, dynamic> json) {
    return HistoryEvent(
      label: json['label'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      attachments: (json['attachments'] as List).cast<String>(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'label': label,
      'title': title,
      'description': description,
      'attachments': attachments,
    };
  }

  @override
  List<Object?> get props => [label, title, description, attachments];
}

