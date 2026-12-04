import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  static const String collectionName = 'Events';
  int id;
  String eventId;
  String title;
  String desc;
  String imageDark;
  String imageLight;
  String eventName;
  DateTime eventDate;
  String eventTime;
  List<String> usersFav;

  Event({
    this.eventId = "",
    required this.id,
    required this.title,
    required this.desc,
    required this.imageLight,
    required this.imageDark,
    required this.eventName,
    required this.eventDate,
    required this.eventTime,
    this.usersFav = const [],
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      usersFav:
          (json["usersFav"]?.map<String>((e) {
            return e.toString();
          }).toList()) ??
          [],
      id: json["id"],
      title: json["title"],
      desc: json["desc"],
      imageDark: json["imageDark"],
      imageLight: json["imageLight"],
      eventName: json["eventName"],
      eventDate: (json["eventDate"] as Timestamp).toDate(),
      eventTime: json["eventTime"],
      eventId: json["eventId"],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "usersFav": usersFav,
      "id": id,
      "title": title,
      "desc": desc,
      "imageLight": imageLight,
      "imageDark": imageDark,
      "eventName": eventName,
      "eventDate": eventDate,
      "eventTime": eventTime,
      "eventId": eventId,
    };
  }
}
