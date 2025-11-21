class Activity {
  final String id;
  final String name;
  final int count;
  final DateTime updatedAt;

  Activity({required this.id, required this.name, this.count = 0, DateTime? updatedAt})
      : updatedAt = updatedAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'count': count, 'updatedAt': updatedAt.millisecondsSinceEpoch};
  }

  factory Activity.fromMap(Map<String, dynamic> map, String documentId) {
    return Activity(
      id: map['id'] ?? documentId,
      name: map['name'] ?? '',
      count: map['count'] ?? 0,
      updatedAt: map['updatedAt'] != null ? DateTime.fromMillisecondsSinceEpoch(map['updatedAt']) : DateTime.now(),
    );
  }

  Activity copyWith({String? id, String? name, int? count, DateTime? updatedAt}) {
    return Activity(
      id: id ?? this.id,
      name: name ?? this.name,
      count: count ?? this.count,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}