import 'package:cloud_firestore/cloud_firestore.dart';

class Message {
  final String message;
  final String email;
  final DateTime? time;

  Message({
    required this.message,
    required this.email,
    this.time,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      message: json['message'] ?? '',
      email: json['email'] ?? '',
      time: json['time'] != null ? (json['time'] as Timestamp).toDate() : null,
    );
  }
}
