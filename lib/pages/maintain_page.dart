// pages/maintain_page.dart
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'maintenance_history_page.dart';

class MaintainPage extends StatefulWidget {
  const MaintainPage({super.key});

  @override
  State<MaintainPage> createState() => _MaintainPageState();
}

class _MaintainPageState extends State<MaintainPage> {
  // Sample tree data with enhanced properties
  final List<Map<String, dynamic>> trees = [
    {
      'name': 'Mango Tree',
      'id': '001',
      'age': '6 month old',
      'status': 'Update Ready!',
      'lastUpdate': '6 Month Update Ready!',
      'nextUpdate': DateTime.now().add(const Duration(days: 30)),
      'growthStage': 2, // 0-4 stages
      'health': 'Good',
      'maintenanceHistory': [],
    },
    {
      'name': 'Coconut Tree',
      'id': '002', 
      'age': '20 days old',
      'status': 'Update Ready!',
      'lastUpdate': '1 Month Update in 10 days',
      'nextUpdate': DateTime.now().add(const Duration(days: 10)),
      'growthStage': 1,
      'health': 'Excellent',
      'maintenanceHistory': [],
    },
  ];

  final ImagePicker _picker = ImagePicker();

  void _showUpdateDialog(int index) {
    final tree = trees[index];
    String selectedHealth = tree['health'];
    String notes = '';
    String maintenanceType = 'Watering';
    File? selectedImage;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: Text(
                'Update ${tree['name']}',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Photo Upload Section
                    const Text(
                      'Add Photo (Optional)',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: () async {
                        final XFile? image = await _picker.pickImage(
                          source: ImageSource.camera,
                          imageQuality: 80,
                        );
                        if (image != null) {
                          setDialogState(() {
                            selectedImage = File(image.path);
                          });
                        }
                      },
                      child: Container(
                        width: double.infinity,
                        height: 120,
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey[300]!),
                        ),
                        child: selectedImage != null
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.file(
                                  selectedImage!,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.camera_alt, 
                                       color: Colors.grey, size: 32),
                                  SizedBox(height: 8),
                                  Text(
                                    'Tap to take photo',
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ],
                              ),
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Maintenance Type
                    const Text(
                      'Maintenance Type',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: maintenanceType,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      items: ['Watering', 'Pruning', 'Fertilizing', 'General Check']
                          .map((type) => DropdownMenuItem(
                                value: type,
                                child: Text(type),
                              ))
                          .toList(),
                      onChanged: (value) {
                        setDialogState(() {
                          maintenanceType = value!;
                        });
                      },
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Health Status
                    const Text(
                      'Tree Health Status',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: selectedHealth,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      items: ['Excellent', 'Good', 'Fair', 'Needs Care']
                          .map((health) => DropdownMenuItem(
                                value: health,
                                child: Row(
                                  children: [
                                    Icon(
                                      _getHealthIcon(health),
                                      color: _getHealthColor(health),
                                      size: 16,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(health),
                                  ],
                                ),
                              ))
                          .toList(),
                      onChanged: (value) {
                        setDialogState(() {
                          selectedHealth = value!;
                        });
                      },
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Notes
                    const Text(
                      'Notes (Optional)',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: 'Add any notes about the tree condition...',
                        contentPadding: const EdgeInsets.all(12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onChanged: (value) {
                        notes = value;
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    _updateTree(index, selectedHealth, maintenanceType, notes, selectedImage);
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF8F00),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Update Tree'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _updateTree(int index, String health, String maintenanceType, String notes, File? image) {
    final tree = trees[index];
    final now = DateTime.now();
    
    setState(() {
      // Update tree data
      trees[index]['health'] = health;
      trees[index]['status'] = 'Recently Updated ✓';
      trees[index]['lastUpdate'] = 'Updated just now';
      trees[index]['nextUpdate'] = now.add(const Duration(days: 30));
      
      // Increase growth stage (max 4)
      if (trees[index]['growthStage'] < 4) {
        trees[index]['growthStage']++;
      }
      
      // Add to maintenance history
      trees[index]['maintenanceHistory'].add({
        'date': now,
        'type': maintenanceType,
        'health': health,
        'notes': notes,
        'imagePath': image?.path,
      });
    });

    // Show success message with coin reward
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${tree['name']} updated successfully! +20 EcoCoins earned'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'View History',
          textColor: Colors.white,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MaintenanceHistoryPage(
                  treeName: tree['name'],
                  history: List<Map<String, dynamic>>.from(tree['maintenanceHistory']),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  IconData _getHealthIcon(String health) {
    switch (health) {
      case 'Excellent': return Icons.eco;
      case 'Good': return Icons.check_circle;
      case 'Fair': return Icons.warning;
      case 'Needs Care': return Icons.healing;
      default: return Icons.help;
    }
  }

  Color _getHealthColor(String health) {
    switch (health) {
      case 'Excellent': return Colors.green;
      case 'Good': return Colors.lightGreen;
      case 'Fair': return Colors.orange;
      case 'Needs Care': return Colors.red;
      default: return Colors.grey;
    }
  }

  Widget _buildProgressBar(int growthStage) {
    return Row(
      children: [
        Expanded(
          child: LinearProgressIndicator(
            value: (growthStage + 1) / 5,
            backgroundColor: Colors.grey[200],
            valueColor: AlwaysStoppedAnimation<Color>(Colors.green[400]!),
            minHeight: 4,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          'Stage ${growthStage + 1}/5',
          style: const TextStyle(
            fontSize: 10,
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 241, 234, 210),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header section - Title and back arrow aligned left
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(
                        Icons.arrow_back,
                        size: 28,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(width: 20),
                    const Text(
                      "Maintain",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Subtitle
                const Text(
                  "Maintain your plants to earn more coins",
                  style: TextStyle(
                    fontSize: 14,
                    color: Color.fromARGB(255, 62, 44, 44),
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Tree Cards
                ...trees.asMap().entries.map((entry) {
                  final index = entry.key;
                  final tree = entry.value;
                  
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Tree name and ID
                                  Row(
                                    children: [
                                      Text(
                                        tree['name'],
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: Colors.grey[200],
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: Text(
                                          tree['id'],
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: Colors.grey[600],
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  
                                  const SizedBox(height: 4),
                                  
                                  // Age and Health
                                  Row(
                                    children: [
                                      Text(
                                        tree['age'],
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Icon(
                                        _getHealthIcon(tree['health']),
                                        size: 12,
                                        color: _getHealthColor(tree['health']),
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        tree['health'],
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: _getHealthColor(tree['health']),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                  
                                  const SizedBox(height: 8),
                                  
                                  // Growth Progress Bar
                                  _buildProgressBar(tree['growthStage']),
                                  
                                  const SizedBox(height: 8),
                                  
                                  // Status
                                  Text(
                                    tree['lastUpdate'],
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: Colors.orange[700],
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            
                            // Tree icon and buttons
                            Column(
                              children: [
                                // Image without background container
                                Image.asset(
                                  'assets/images/coin01.png',
                                  width: 45,
                                  height: 45,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(Icons.eco, color: Colors.green, size: 32);
                                  },
                                ),
                                
                                const SizedBox(height: 8),
                                
                                // Update button
                                ElevatedButton(
                                  onPressed: () => _showUpdateDialog(index),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFFFF8F00),
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    elevation: 0,
                                    minimumSize: const Size(60, 32),
                                  ),
                                  child: const Text(
                                    "Update",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        
                        // History button
                        if (tree['maintenanceHistory'].isNotEmpty) ...[
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => MaintenanceHistoryPage(
                                      treeName: tree['name'],
                                      history: List<Map<String, dynamic>>.from(tree['maintenanceHistory']),
                                    ),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.history, size: 16),
                              label: const Text('View History'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: const Color(0xFFFF8F00),
                                side: const BorderSide(color: Color(0xFFFF8F00)),
                                padding: const EdgeInsets.symmetric(vertical: 8),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  );
                }).toList(),
                
                const SizedBox(height: 16),
                
                // Maintenance Rewards Section
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF8E1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFFFE082)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "💡 Maintenance Rewards",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      
                      const SizedBox(height: 15),
                      
                      // Reward items
                      ...[
                        "• 1 Month Update: +20 coins",
                        "• 3 Month Update: +30 coins", 
                        "• 6 Month Update: +40 coins",
                        "• 1 Year Update: +50 coins",
                      ].map((reward) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          reward,
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.black87,
                          ),
                        ),
                      )).toList(),
                      
                      const SizedBox(height: 16),
                      
                      // Reward icons without background containers
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/coin07.png',
                            width: 45,
                            height: 45,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(Icons.monetization_on, color: Colors.orange, size: 32);
                            },
                          ),
                          const SizedBox(width: 16),
                          Image.asset(
                            'assets/images/coin01.png',
                            width: 45,
                            height: 45,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(Icons.eco, color: Colors.green, size: 32);
                            },
                          ),
                          const SizedBox(width: 16),
                          Image.asset(
                            'assets/images/coin08.png',
                            width: 45,
                            height: 45,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(Icons.park, color: Colors.green, size: 32);
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}