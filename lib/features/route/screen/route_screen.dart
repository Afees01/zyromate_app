import 'package:flutter/material.dart';
import 'package:zyromate_app/core/theme/app_colors.dart';
import 'package:zyromate_app/core/widgets/app_widgets.dart';
import '../../../core/api/api_client.dart';
import '../../../core/api/api_constants.dart';

class RouteScreen extends StatefulWidget {
  const RouteScreen({super.key});

  @override
  State<RouteScreen> createState() => _RouteScreenState();
}

class _RouteScreenState extends State<RouteScreen> {
  List routes = [];
  List filteredRoutes = [];
  bool isLoading = true;
  final searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchRoutes();
    searchController.addListener(_onSearch);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> fetchRoutes() async {
    try {
      final response = await ApiClient().get(ApiConstants.routeList);
      final data = response.data ?? [];
      setState(() {
        routes = data;
        filteredRoutes = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        routes = [];
        filteredRoutes = [];
        isLoading = false;
      });
    }
  }

  void _onSearch() {
    final query = searchController.text.toLowerCase();
    setState(() {
      filteredRoutes = routes.where((r) {
        final name = (r["route_name"] ?? "").toString().toLowerCase();
        return name.contains(query);
      }).toList();
    });
  }

  void _clearSearch() {
    searchController.clear();
    setState(() => filteredRoutes = routes);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFEAF2F1),
      appBar: AppBar(
        backgroundColor: const Color(0xFFEAF2F1),
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: const SizedBox.shrink(),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: CircleAvatar(
              backgroundColor: Colors.grey.shade800,
              radius: 18,
              child: Icon(Icons.person, color: AppColors.white, size: 20),
            ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Title ──
                const Text(
                  "My Route",
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontFamily: 'Inter',
                  ),
                ),

                const SizedBox(height: 14),

                // ── Search bar ──
                Row(
                  children: [
                    const SizedBox(width: 16),
                    Expanded(
                      child: TextField(
                        controller: searchController,
                        style: const TextStyle(fontSize: 14),
                        decoration: InputDecoration(
                          hintText: "Search",
                          hintStyle: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),

          // ── Route List ──
          Expanded(
            child: isLoading
                ? const Center(
                    child: CircularProgressIndicator(color: Color(0xFF0F3D2E)))
                : filteredRoutes.isEmpty
                    ? Center(
                        child: Text(
                          "No routes found",
                          style: TextStyle(
                              color: Colors.grey.shade500, fontSize: 14),
                        ),
                      )
                    : ListView.separated(
                        padding:
                            EdgeInsets.symmetric(horizontal: size.width * 0.05),
                        itemCount: filteredRoutes.length,
                        separatorBuilder: (_, __) => Divider(
                          height: 1,
                          color: Colors.grey.shade200,
                        ),
                        itemBuilder: (context, index) {
                          final route =
                              filteredRoutes[index] as Map<String, dynamic>?;
                          final name =
                              route?['route_name']?.toString() ?? 'Route';
                          final markedIn =
                              route?['marked_in']?.toString() ?? '';
                          final markedOut =
                              route?['marked_out']?.toString() ?? '';

                          return RouteRow(
                            name: name,
                            markedIn: markedIn,
                            markedOut: markedOut,
                          );
                        },
                      ),
          ),

          // ── Home indicator ──
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Center(
              child: Container(
                width: 120,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Single Route Row ──

