class Task {
  String id;
  String judul;
  String deskripsi;
  DateTime deadline;
  String prioritas;
  bool selesai;

  Task({
    required this.id,
    required this.judul,
    required this.deskripsi,
    required this.deadline,
    required this.prioritas,
    this.selesai = false,
  });
}