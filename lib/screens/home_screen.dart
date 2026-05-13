import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/task_card.dart';
import 'add_task_screen.dart';
import 'detail_task_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Task> _tasks = [
    Task(
      id: '1',
      judul: 'Tugas Pemrograman Flutter',
      deskripsi: 'Membuat aplikasi Reminder Tugas',
      deadline: DateTime(2024, 5, 25, 23, 59),
      prioritas: 'Tinggi',
      selesai: false,
    ),
    Task(
      id: '2',
      judul: 'Tugas Basis Data',
      deskripsi: 'Membuat ERD dan normalisasi',
      deadline: DateTime(2024, 5, 20, 23, 59),
      prioritas: 'Sedang',
      selesai: true,
    ),
    Task(
      id: '3',
      judul: 'Tugas Jaringan Komputer',
      deskripsi: 'Membuat laporan topologi jaringan',
      deadline: DateTime(2024, 5, 30, 23, 59),
      prioritas: 'Sedang',
      selesai: false,
    ),
    Task(
      id: '4',
      judul: 'Tugas UI/UX',
      deskripsi: 'Membuat desain aplikasi mobile',
      deadline: DateTime(2024, 5, 18, 23, 59),
      prioritas: 'Rendah',
      selesai: true,
    ),
  ];

  String _filterAktif = 'Semua';

  List<Task> get _tasksTerfilter {
    if (_filterAktif == 'Belum Selesai') {
      return _tasks.where((t) => !t.selesai).toList();
    } else if (_filterAktif == 'Selesai') {
      return _tasks.where((t) => t.selesai).toList();
    }
    return _tasks;
  }

  void _bukaAddTaskScreen() async {
    final Task? taskBaru = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddTaskScreen()),
    );
    if (taskBaru != null) {
      setState(() {
        _tasks.add(taskBaru);
      });
    }
  }

  void _bukaDetailScreen(Task task) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailTaskScreen(task: task),
      ),
    );
    if (result == 'hapus') {
      setState(() {
        _tasks.removeWhere((t) => t.id == task.id);
      });
    } else {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: const Icon(Icons.menu, color: Colors.black87),
        title: const Text(
          'Reminder Tugas',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Text(
                      'Halo, Mahasiswa! ',
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text('👋', style: TextStyle(fontSize: 18)),
                  ],
                ),
                const SizedBox(height: 4),
                const Text(
                  'Jangan lupa selesaikan tugas hari ini 🔥',
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(height: 16),
                Row(
                  children: ['Semua', 'Belum Selesai', 'Selesai'].map((label) {
                    final bool isAktif = _filterAktif == label;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() => _filterAktif = label);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                          isAktif ? Colors.indigo : Colors.white,
                          foregroundColor:
                          isAktif ? Colors.white : Colors.black54,
                          elevation: isAktif ? 2 : 0,
                          side: BorderSide(
                            color: isAktif
                                ? Colors.indigo
                                : Colors.grey[300]!,
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: Text(label,
                            style: const TextStyle(fontSize: 13)),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _tasksTerfilter.isEmpty
                ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inbox, size: 60, color: Colors.grey),
                  SizedBox(height: 12),
                  Text('Tidak ada tugas',
                      style: TextStyle(
                          color: Colors.grey, fontSize: 16)),
                ],
              ),
            )
                : ListView.builder(
              itemCount: _tasksTerfilter.length,
              padding:
              const EdgeInsets.only(top: 4, bottom: 80),
              itemBuilder: (context, index) {
                final task = _tasksTerfilter[index];
                return TaskCard(
                  task: task,
                  onTap: () => _bukaDetailScreen(task),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _bukaAddTaskScreen,
        backgroundColor: Colors.indigo,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}