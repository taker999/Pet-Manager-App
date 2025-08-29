class Pet {
  final String id;
  final String name;
  final String type;
  final int? age;
  final String? notes;


  Pet({required this.id, required this.name, required this.type, this.age, this.notes});


  factory Pet.fromJson(Map<String, dynamic> j) => Pet(
    id: j['id'] as String,
    name: j['name'] as String,
    type: j['type'] as String,
    age: j['age'] as int?,
    notes: j['notes'] as String?,
  );
}