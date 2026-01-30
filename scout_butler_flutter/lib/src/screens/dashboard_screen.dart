import 'package:flutter/material.dart';
import 'package:scout_butler_client/scout_butler_client.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../main.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<Mission> _missions = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMissions();
    _listenToUpdates();
  }

  Future<void> _loadMissions() async {
    try {
      final missions = await client.butler.getMissions();
      if (mounted) setState(() {
        _missions = missions;
        _isLoading = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading missions: $e')),
        );
      }
    }
  }

  void _listenToUpdates() {
    client.butler.stream.listen((message) {
      if (message is Mission && mounted) {
        setState(() {
          final index = _missions.indexWhere((m) => m.id == message.id);
          if (index != -1) {
            _missions[index] = message;
          } else {
            _missions.add(message);
          }
        });
        // Server only sends stream when condition is met
        _showConditionMetDialog(message);
      }
    });
  }

  void _showConditionMetDialog(Mission mission) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        backgroundColor: const Color(0xFF1E293B),
        title: Row(
          children: [
            Icon(Icons.celebration_rounded, color: Colors.amber.shade400, size: 32),
            const SizedBox(width: 12),
            const Text('Price alert!', style: TextStyle(color: Colors.white)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(mission.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
            const SizedBox(height: 12),
            if (mission.lastPrice != null)
              Text('Current price: ₹${mission.lastPrice!.toStringAsFixed(0)}', style: TextStyle(color: Colors.greenAccent, fontSize: 16)),
            const SizedBox(height: 8),
            Text('Your condition was met. Check the product page.', style: TextStyle(color: Colors.white.withOpacity(0.8))),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Dismiss')),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);
              _loadMissions();
            },
            style: FilledButton.styleFrom(backgroundColor: const Color(0xFF6366F1)),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Scout Dashboard',
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            onPressed: () async {
              await sessionManager.signOutDevice();
              if (mounted) Navigator.of(context).pushReplacementNamed('/');
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _missions.isEmpty
              ? _buildEmptyState()
              : _buildGrid(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddProductModal,
        backgroundColor: const Color(0xFF6366F1),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Track Product'),
      ).animate().scale(delay: 500.ms),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.track_changes_rounded, size: 80, color: Colors.white.withOpacity(0.25)),
            const SizedBox(height: 24),
            Text(
              'No products tracked yet',
              style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              'Tap "Track Product" to add a URL and get alerts when the price hits your target.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: _missions.length,
      itemBuilder: (context, index) {
        return ProductCard(mission: _missions[index]);
      },
    );
  }

  void _showAddProductModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const AddProductSheet(),
    ).then((_) => _loadMissions());
  }
}

class ProductCard extends StatelessWidget {
  final Mission mission;
  const ProductCard({super.key, required this.mission});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Section
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                mission.imageUri != null
                    ? Image.network(
                        mission.imageUri!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: const Color(0xFF334155),
                          child: const Center(child: Icon(Icons.broken_image_outlined, color: Colors.white24)),
                        ),
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Container(
                            color: const Color(0xFF334155),
                            child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                          );
                        },
                      )
                    : Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              const Color(0xFF6366F1).withOpacity(0.1),
                              const Color(0xFF818CF8).withOpacity(0.05),
                            ],
                          ),
                        ),
                        child: const Center(child: Icon(Icons.shopping_cart_outlined, size: 40, color: Colors.white10)),
                      ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: mission.isActive ? Colors.greenAccent : Colors.orangeAccent,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          mission.isActive ? 'Scouting' : 'Paused',
                          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Details Section
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  mission.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      mission.lastPrice != null 
                        ? '₹${mission.lastPrice!.toStringAsFixed(0)}' 
                        : 'Fetching...',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFF6366F1),
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const Spacer(),
                    if (mission.lastSize != null)
                      Text(
                        'Size: ${mission.lastSize}',
                        style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12),
                      ),
                  ],
                ),
                if (_targetPriceText(mission) != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    _targetPriceText(mission)!,
                    style: TextStyle(color: Colors.amber.shade300, fontSize: 12),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn().scale(duration: 400.ms);
  }

  static String? _targetPriceText(Mission mission) {
    if (mission.conditions == null || mission.conditions!.isEmpty) return null;
    for (var c in mission.conditions!) {
      if (c.type == ConditionType.priceLessThan && c.param.isNotEmpty) {
        return 'Alert below: ₹${c.param}';
      }
      if (c.type == ConditionType.priceGreaterThan && c.param.isNotEmpty) {
        return 'Alert above: ₹${c.param}';
      }
    }
    return null;
  }
}

class AddProductSheet extends StatefulWidget {
  const AddProductSheet({super.key});

  @override
  State<AddProductSheet> createState() => _AddProductSheetState();
}

class _AddProductSheetState extends State<AddProductSheet> {
  final _urlController = TextEditingController();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  bool _isSaving = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1E293B),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Track New Product',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: _nameController,
            decoration: InputDecoration(
              hintText: 'Product Name (e.g. Nike Sneakers)',
              filled: true,
              fillColor: Colors.black.withOpacity(0.2),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _urlController,
            decoration: InputDecoration(
              hintText: 'Product URL (Vijay Sales, Flipkart, Amazon…)',
              filled: true,
              fillColor: Colors.black.withOpacity(0.2),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _priceController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: 'Target Price (Alert if below this)',
              prefixText: '₹ ',
              filled: true,
              fillColor: Colors.black.withOpacity(0.2),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: _isSaving ? null : _save,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6366F1),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              child: _isSaving 
                ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                : const Text('Start Tracking', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _save() async {
    final url = _urlController.text.trim();
    final name = _nameController.text.trim();
    if (url.isEmpty || name.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enter name and URL')),
        );
      }
      return;
    }

    setState(() => _isSaving = true);
    try {
      final mission = Mission(
        name: name,
        url: url,
        frequency: 1,
        isActive: true,
        userInfoId: 0,
        conditions: _priceController.text.trim().isNotEmpty
            ? [
                Condition(
                  description: 'Price drop',
                  type: ConditionType.priceLessThan,
                  param: _priceController.text.trim(),
                  missionId: 0,
                )
              ]
            : [],
      );
      await client.butler.saveMission(mission);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      setState(() => _isSaving = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not add product: $e'),
            backgroundColor: Colors.red.shade700,
          ),
        );
      }
    }
  }
}
