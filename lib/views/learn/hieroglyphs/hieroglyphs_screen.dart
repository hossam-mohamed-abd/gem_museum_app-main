import 'package:flutter/material.dart';
import 'package:gem_museum_app/core/routes/app_routes.dart';
import 'package:gem_museum_app/widgets/layout/main_layout.dart';
import 'package:provider/provider.dart';

import '../../../controllers/hieroglyph_controller.dart';
import 'widgets/hieroglyph_card.dart';

class HieroglyphsScreen extends StatefulWidget {
  const HieroglyphsScreen({super.key});

  @override
  State<HieroglyphsScreen> createState() => _HieroglyphsScreenState();
}

class _HieroglyphsScreenState extends State<HieroglyphsScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final controller = Provider.of<HieroglyphController>(
        context,
        listen: false,
      );

      controller.loadHieroglyphs();
    });
  }

  final FocusNode _searchFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<HieroglyphController>();

    return MainLayout(
      currentRoute: AppRoutes.learn,
      child: Scaffold(
        backgroundColor: Colors.black,

        appBar: AppBar(
          title: const Text("Hieroglyph Explorer"),
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),

        body: GestureDetector(
          onTap: () {
            _searchFocusNode.unfocus();
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              /// HERO CARD
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1E1E),
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: const Row(
                    children: [
                      Icon(Icons.menu_book, color: Colors.amber, size: 28),

                      SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Explore Ancient Knowledge",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 6),

                            Text(
                              "Discover the ancient symbols of \nEgyptian hieroglyphs.",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              /// SEARCH + DISCOVER ROW
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 48,

                        child: TextField(
                          focusNode: _searchFocusNode,
                          onChanged: (value) {
                            controller.searchHieroglyphs(value);
                          },
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                          cursorColor: Colors.amber,
                          decoration: InputDecoration(
                            hintText: "Search symbols",

                            hintStyle: const TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                            ),

                            suffixIcon: const Icon(
                              Icons.search,
                              color: Colors.grey,
                            ),

                            filled: true,
                            fillColor: const Color(0xFF1E1E1E),

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Container(
                      height: 48,
                      width: 48,

                      decoration: BoxDecoration(
                        color: const Color(0xFF1E1E1E),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.amber.withAlpha(120)),
                      ),

                      child: IconButton(
                        onPressed: () {
                          _searchFocusNode.unfocus();

                          controller.discoverNewSymbols();
                        },
                        icon: const Icon(Icons.refresh, color: Colors.amber),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              /// CATEGORY CHIPS
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),

                child: SizedBox(
                  height: 36,

                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _buildChip("All"),
                      _buildChip("Human"),
                      _buildChip("Bird"),
                      _buildChip("Insect"),
                      _buildChip("Sky"),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 18),

              /// TAP HINT
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    SizedBox(width: 6),
                    Text(
                      "Tap a card to view details",
                      style: TextStyle(color: Colors.grey, fontSize: 15),
                    ),
                  ],
                ),
              ),

              // const SizedBox(height: 12),

              /// GRID
              Expanded(
                child: controller.isLoading
                    ? const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.search_off,
                              color: Colors.grey,
                              size: 40,
                            ),

                            SizedBox(height: 12),

                            Text(
                              "No symbols found",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            SizedBox(height: 6),

                            Text(
                              "Try searching another term",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.all(16),

                        itemCount: controller.visibleHieroglyphs.length,

                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 16,
                              crossAxisSpacing: 16,
                              childAspectRatio: 0.9,
                            ),

                        itemBuilder: (context, index) {
                          final glyph = controller.visibleHieroglyphs[index];

                          return HieroglyphCard(glyph: glyph);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// CATEGORY CHIP WIDGET
  Widget _buildChip(String label) {
    final controller = context.watch<HieroglyphController>();

    final isSelected = controller.selectedCategory == label;

    return Padding(
      padding: const EdgeInsets.only(right: 8),

      child: GestureDetector(
        onTap: () {
          controller.selectCategory(label);
        },

        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),

          decoration: BoxDecoration(
            color: isSelected
                ? Colors.amber.withAlpha(40)
                : const Color(0xFF1E1E1E),

            borderRadius: BorderRadius.circular(20),

            border: isSelected ? Border.all(color: Colors.amber) : null,
          ),

          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.amber : Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
