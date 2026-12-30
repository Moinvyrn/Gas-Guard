import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gas_guard/models/notification.dart';

void main() {
  test('reads a stored notification', () {
    final sentAt = DateTime(2025, 1, 2, 3, 4);

    final notification = NotificationModel.fromMap({
      'title': 'Gas Leak Detected!',
      'body': 'Gas Level: 900',
      'timestamp': Timestamp.fromDate(sentAt),
    });

    expect(notification.title, 'Gas Leak Detected!');
    expect(notification.body, 'Gas Level: 900');
    expect(notification.data, isEmpty);
    expect(notification.timestamp, sentAt);
  });
}
