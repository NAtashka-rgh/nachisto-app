import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserContactsRecord extends FirestoreRecord {
  UserContactsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "phone" field.
  String? _phone;
  String get phone => _phone ?? '';
  bool hasPhone() => _phone != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "city" field.
  String? _city;
  String get city => _city ?? '';
  bool hasCity() => _city != null;

  // "time_to_call" field.
  String? _timeToCall;
  String get timeToCall => _timeToCall ?? '';
  bool hasTimeToCall() => _timeToCall != null;

  // "about_me" field.
  String? _aboutMe;
  String get aboutMe => _aboutMe ?? '';
  bool hasAboutMe() => _aboutMe != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "created_by" field.
  DocumentReference? _createdBy;
  DocumentReference? get createdBy => _createdBy;
  bool hasCreatedBy() => _createdBy != null;

  void _initializeFields() {
    _phone = snapshotData['phone'] as String?;
    _name = snapshotData['name'] as String?;
    _city = snapshotData['city'] as String?;
    _timeToCall = snapshotData['time_to_call'] as String?;
    _aboutMe = snapshotData['about_me'] as String?;
    _createdAt = snapshotData['created_at'] as DateTime?;
    _createdBy = snapshotData['created_by'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('user_contacts');

  static Stream<UserContactsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UserContactsRecord.fromSnapshot(s));

  static Future<UserContactsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UserContactsRecord.fromSnapshot(s));

  static UserContactsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      UserContactsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UserContactsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UserContactsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UserContactsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UserContactsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUserContactsRecordData({
  String? phone,
  String? name,
  String? city,
  String? timeToCall,
  String? aboutMe,
  DateTime? createdAt,
  DocumentReference? createdBy,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'phone': phone,
      'name': name,
      'city': city,
      'time_to_call': timeToCall,
      'about_me': aboutMe,
      'created_at': createdAt,
      'created_by': createdBy,
    }.withoutNulls,
  );

  return firestoreData;
}

class UserContactsRecordDocumentEquality
    implements Equality<UserContactsRecord> {
  const UserContactsRecordDocumentEquality();

  @override
  bool equals(UserContactsRecord? e1, UserContactsRecord? e2) {
    return e1?.phone == e2?.phone &&
        e1?.name == e2?.name &&
        e1?.city == e2?.city &&
        e1?.timeToCall == e2?.timeToCall &&
        e1?.aboutMe == e2?.aboutMe &&
        e1?.createdAt == e2?.createdAt &&
        e1?.createdBy == e2?.createdBy;
  }

  @override
  int hash(UserContactsRecord? e) => const ListEquality().hash([
        e?.phone,
        e?.name,
        e?.city,
        e?.timeToCall,
        e?.aboutMe,
        e?.createdAt,
        e?.createdBy
      ]);

  @override
  bool isValidKey(Object? o) => o is UserContactsRecord;
}
