import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SponsorsRecord extends FirestoreRecord {
  SponsorsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "clean_time" field.
  String? _cleanTime;
  String get cleanTime => _cleanTime ?? '';
  bool hasCleanTime() => _cleanTime != null;

  // "age" field.
  String? _age;
  String get age => _age ?? '';
  bool hasAge() => _age != null;

  // "experience" field.
  String? _experience;
  String get experience => _experience ?? '';
  bool hasExperience() => _experience != null;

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
    _name = snapshotData['name'] as String?;
    _cleanTime = snapshotData['clean_time'] as String?;
    _age = snapshotData['age'] as String?;
    _experience = snapshotData['experience'] as String?;
    _aboutMe = snapshotData['about_me'] as String?;
    _createdAt = snapshotData['created_at'] as DateTime?;
    _createdBy = snapshotData['created_by'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('sponsors');

  static Stream<SponsorsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SponsorsRecord.fromSnapshot(s));

  static Future<SponsorsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SponsorsRecord.fromSnapshot(s));

  static SponsorsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SponsorsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SponsorsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SponsorsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SponsorsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SponsorsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSponsorsRecordData({
  String? name,
  String? cleanTime,
  String? age,
  String? experience,
  String? aboutMe,
  DateTime? createdAt,
  DocumentReference? createdBy,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'clean_time': cleanTime,
      'age': age,
      'experience': experience,
      'about_me': aboutMe,
      'created_at': createdAt,
      'created_by': createdBy,
    }.withoutNulls,
  );

  return firestoreData;
}

class SponsorsRecordDocumentEquality implements Equality<SponsorsRecord> {
  const SponsorsRecordDocumentEquality();

  @override
  bool equals(SponsorsRecord? e1, SponsorsRecord? e2) {
    return e1?.name == e2?.name &&
        e1?.cleanTime == e2?.cleanTime &&
        e1?.age == e2?.age &&
        e1?.experience == e2?.experience &&
        e1?.aboutMe == e2?.aboutMe &&
        e1?.createdAt == e2?.createdAt &&
        e1?.createdBy == e2?.createdBy;
  }

  @override
  int hash(SponsorsRecord? e) => const ListEquality().hash([
        e?.name,
        e?.cleanTime,
        e?.age,
        e?.experience,
        e?.aboutMe,
        e?.createdAt,
        e?.createdBy
      ]);

  @override
  bool isValidKey(Object? o) => o is SponsorsRecord;
}
