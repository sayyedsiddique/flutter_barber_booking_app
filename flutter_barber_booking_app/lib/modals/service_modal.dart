// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ServiceModal {
  final String id;
  final String service;
  final String amount;
  final String date;
  final String time;
  final String userName;

  ServiceModal({
    required this.id,
    required this.service,
    required this.amount,
    required this.date,
    required this.time,
    required this.userName,
  });

  

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'service': service,
      'amount': amount,
      'date': date,
      'time': time,
      'userName': userName,
    };
  }

  factory ServiceModal.fromMap(Map<String, dynamic> map) {
    return ServiceModal(
      id: map['id'] as String,
      service: map['service'] as String,
      amount: map['amount'] as String,
      date: map['date'] as String,
      time: map['time'] as String,
      userName: map['userName'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory ServiceModal.fromJson(String source) => ServiceModal.fromMap(json.decode(source) as Map<String, dynamic>);
}
