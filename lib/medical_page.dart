import 'package:flutter/material.dart';
import 'post.dart';
import 'role_dropdown.dart';
import 'type_radio.dart';
import 'urgent_checkbox.dart';

class MedicalPage extends StatefulWidget {
  const MedicalPage({super.key});

  @override
  State<MedicalPage> createState() => _MedicalPageState();
}

class _MedicalPageState extends State<MedicalPage> {
  late String selectedRole;
  String selectedType = "Question";
  bool urgent = false;

  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController postCtrl = TextEditingController();

  List<Post> posts = [];
  List<String> roles = ["Patient", "Doctor"];

  @override
  void initState() {
    super.initState();
    selectedRole = roles[0];       
    selectedType = "Question";    
  }
    //for the dropdown
   void updateRole(String role) {
    setState(() {
      selectedRole = role;

       if (role == "Patient") {
        selectedType = "Question";
      }
     });
  }
  //for the radio buttons
  void updateType(String type) {
    setState(() {
      selectedType = type;
    });
  }
  //for the urgent checkbox
  void updateUrgent(bool checked) {
    setState(() {
      urgent = checked;
    });
  }
  //to add a new post
  void addPost() {
    final name = nameCtrl.text.trim();
    final text = postCtrl.text.trim();

    if (name.isEmpty || text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter name and message")),
      );
      return;
    }

    final newPost =
        Post(name, selectedRole, selectedType, text, urgent, DateTime.now());

    setState(() {
      posts.insert(0, newPost);
      postCtrl.clear();
      urgent = false;  
    });
  }

  Color roleColor(String role) =>
      role == "Doctor" ? Colors.green : Colors.blue;

  @override
  void dispose() {
    nameCtrl.dispose();
    postCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        title: const Text("Dr Online"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 59, 158, 223),
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                children: [
                  RoleDropdown(roles: roles, updateRole: updateRole),
                  const SizedBox(height: 8),

                   TypeRadio(
                    role: selectedRole,
                    selectedType: selectedType,
                    updateType: updateType,
                  ),
                  const SizedBox(height: 6),

                   UrgentCheckbox(
                    urgent: urgent,
                    updateUrgent: updateUrgent,
                  ),
                  const SizedBox(height: 10),

                  TextField(
                    controller: nameCtrl,
                    decoration: InputDecoration(
                      labelText: "Your Name",
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: Color.fromARGB(255, 59, 158, 223),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  TextField(
                    controller: postCtrl,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: selectedRole == "Doctor"
                          ? "Write medical advice..."
                          : "Ask a question...",
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: Color.fromARGB(255, 59, 158, 223),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: addPost,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color.fromARGB(255, 59, 158, 223),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Post",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: posts.isEmpty
                  ? const Center(
                      child: Text(
                        "No posts yet",
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: posts.length,
                      itemBuilder: (context, i) {
                        final p = posts[i];
                        return Card(
                          elevation: 2,
                          margin:
                              const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: roleColor(p.role),
                              child: Text(
                                p.role[0],
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            title: Text(
                              "${p.author} • ${p.role}",
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 4),
                                Text(
                                  "Type: ${p.type}${p.urgent ? " • URGENT" : ""}",
                                  style: TextStyle(
                                    color: p.urgent
                                        ? Colors.red
                                        : Colors.black87,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(p.text),
                                const SizedBox(height: 6),
                                Text(
                                  "${p.time.hour.toString().padLeft(2, '0')}:${p.time.minute.toString().padLeft(2, '0')}",
                                  style: const TextStyle(
                                      fontSize: 12, color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
