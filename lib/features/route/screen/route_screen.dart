import 'package:flutter/material.dart';
import '../../../core/api/api_client.dart';
import '../../../core/api/api_constants.dart';

class RouteScreen extends StatefulWidget {
  const RouteScreen({super.key});

  @override
  State<RouteScreen> createState() => _RouteScreenState();
}

class _RouteScreenState extends State<RouteScreen> {
  List routes = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchRoutes();
  }

  Future<void> fetchRoutes() async {
    try {
      final response = await ApiClient().dio.get(ApiConstants.routeList);

      setState(() {
        routes = response.data ?? [];
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Route List"),
        backgroundColor: const Color(0xFF0F3D2E),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : routes.isEmpty
              ? const Center(child: Text("No routes found"))
              : ListView.builder(
                  itemCount: routes.length,
                  itemBuilder: (context, index) {
                    final route = routes[index];

                    return Card(
                      margin: const EdgeInsets.all(10),
                      child: ListTile(
                        leading: const Icon(Icons.location_on,
                            color: Color(0xFF0F3D2E)),
                        title: Text(route["route_name"] ?? "Route"),
                        subtitle: Text(
                          route["description"] ?? "",
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
