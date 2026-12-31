import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:donate_app/core/models/user_model.dart';
import 'package:flutter/material.dart';

class ElegantHorizontalCharityDesign extends StatefulWidget {
  const ElegantHorizontalCharityDesign({super.key});

  @override
  State<ElegantHorizontalCharityDesign> createState() => _ElegantHorizontalCharityDesignState();
}

class _ElegantHorizontalCharityDesignState extends State<ElegantHorizontalCharityDesign> {
    Future<List<UserModel>> getAllDataCharity() async {
      try {
        QuerySnapshot querySnapshot = await FirebaseFirestore.instance
            .collection('users')
            .where('userType', isEqualTo: 'charity')
            .get();

        return querySnapshot.docs
            .map((doc) => UserModel.fromMap(
                  doc.data() as Map<String, dynamic>..['id'] = doc.id,
                ))
            .toList();
      } catch (e) {
        print("Error fetching charities: $e");
        return [];
      }
    }

    List<UserModel> charities=[];

    @override
    void initState() {
      super.initState();
      _loadCharities();
    }

    Future<void> _loadCharities() async {
      charities = await getAllDataCharity();
      setState(() {});
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: _buildAppBar(),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        itemCount: charities.length,
        itemBuilder: (context, index) {
          return _buildCharityCard(charities[index]);
        },
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: const Text(
        "الجمعيات الخيرية",
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
      centerTitle: true,
      elevation: 0,
      backgroundColor: Colors.transparent,
      actions: [
        IconButton(
          icon: const Icon(Icons.filter_list, color: Colors.grey),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildCharityCard(UserModel charity) {
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.only(bottom: 20),
      height: 180,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 12,
            spreadRadius: 4,
          ),
        ],
      ),
      child: Row(
        children: [
          // Image Section
          ClipRRect(
            borderRadius:  BorderRadius.circular(10),
            child: Container(
              width: 120,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/image/Picsart_25-04-15_22-16-01-030.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            
            ),
          ),
          // Info Section
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and Verification
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          charity.name??'',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      const Icon(Icons.verified, color: Colors.blue, size: 20),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Description
                  Expanded(
                    child: Text(
                      charity.description??'',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                        height: 1.4,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Stats
                  const SizedBox(width: 15),
                  _buildStatItem(
                    icon: Icons.work_outline,
                    value: "${10} مشروع",
                  ),
                  const SizedBox(height: 12),
                  // Donate Button
              
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({required IconData icon, required String value}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: Colors.grey),
        const SizedBox(width: 5),
        Text(
          value,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case "إغاثة":
        return const Color(0xFF2E7D32);
      case "أيتام":
        return const Color(0xFFD32F2F);
      case "صحة":
        return const Color(0xFF1976D2);
      default:
        return const Color(0xFF7B1FA2);
    }
  }
}

class CharityOrganization {
  final String name;
  final String description;
  final String image;
  final String category;
  final int since;
  final int projects;

  CharityOrganization({
    required this.name,
    required this.description,
    required this.image,
    required this.category,
    required this.since,
    required this.projects,
  });
}