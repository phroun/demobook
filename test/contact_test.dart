import 'package:flutter_test/flutter_test.dart';
import 'package:demobook/models/contact.dart';

void main() {
  group('Contact Model', () {
    test('creates contact with required fields', () {
      final contact = Contact(
        firstName: 'John',
        lastName: 'Doe',
      );

      expect(contact.firstName, 'John');
      expect(contact.lastName, 'Doe');
      expect(contact.fullName, 'John Doe');
      expect(contact.friendRating, 0);
      expect(contact.enemyRating, 0);
      expect(contact.hotnessRating, 0);
      expect(contact.isDTF, false);
    });

    test('creates contact with all fields', () {
      final contact = Contact(
        id: 1,
        firstName: 'Jane',
        lastName: 'Smith',
        email: 'jane@example.com',
        phone: '555-1234',
        address: '123 Main St',
        notes: 'Test notes',
        friendRating: 5,
        enemyRating: 1,
        hotnessRating: 8,
        isDTF: true,
      );

      expect(contact.id, 1);
      expect(contact.email, 'jane@example.com');
      expect(contact.phone, '555-1234');
      expect(contact.address, '123 Main St');
      expect(contact.notes, 'Test notes');
      expect(contact.friendRating, 5);
      expect(contact.enemyRating, 1);
      expect(contact.hotnessRating, 8);
      expect(contact.isDTF, true);
    });

    test('converts to and from map', () {
      final original = Contact(
        firstName: 'Test',
        lastName: 'User',
        email: 'test@test.com',
        friendRating: 3,
        hotnessRating: 7,
        isDTF: true,
      );

      final map = original.toMap();
      final restored = Contact.fromMap(map);

      expect(restored.firstName, original.firstName);
      expect(restored.lastName, original.lastName);
      expect(restored.email, original.email);
      expect(restored.friendRating, original.friendRating);
      expect(restored.hotnessRating, original.hotnessRating);
      expect(restored.isDTF, original.isDTF);
    });

    test('copyWith updates specified fields', () {
      final original = Contact(
        firstName: 'Original',
        lastName: 'Name',
        friendRating: 1,
      );

      final updated = original.copyWith(
        firstName: 'Updated',
        friendRating: 5,
      );

      expect(updated.firstName, 'Updated');
      expect(updated.lastName, 'Name'); // unchanged
      expect(updated.friendRating, 5);
    });

    test('fullName combines first and last name', () {
      final contact1 = Contact(firstName: 'John', lastName: 'Doe');
      expect(contact1.fullName, 'John Doe');

      final contact2 = Contact(firstName: 'John', lastName: '');
      expect(contact2.fullName, 'John');

      final contact3 = Contact(firstName: '', lastName: 'Doe');
      expect(contact3.fullName, 'Doe');
    });
  });
}
