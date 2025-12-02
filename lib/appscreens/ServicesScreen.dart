import 'package:flutter/material.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  final List<Map<String, dynamic>> services = const [
    {
      "title": "Graphic Designing",
      "description": "Logos, posters, social media designs that build brand identity.",
      "tools": "Adobe Photoshop, Illustrator, Canva",
      "icon": Icons.palette,
      "color": Color(0xFFEF4444),
      "portfolio": [
        "assets/images/design1.jpg",
        "assets/images/design2.jpg",
        "assets/images/design3.jpg"
      ],
    },
    {
      "title": "Video Editing",
      "description": "Reels, ads, intros/outros crafted for engagement.",
      "tools": "Adobe Premiere Pro, After Effects, CapCut",
      "icon": Icons.videocam,
      "color": Color(0xFFF59E0B),
      "portfolio": [
        "assets/images/video1.jpg",
        "assets/images/video2.jpg",
      ],
    },
    {
      "title": "Content Writing",
      "description": "Blogs, product descriptions, and ad copies tailored for SEO.",
      "tools": "Grammarly, Hemingway, WordPress",
      "icon": Icons.edit,
      "color": Color(0xFF10B981),
      "portfolio": [
        "assets/images/content1.jpg",
        "assets/images/content2.jpg",
      ],
    },
    {
      "title": "Social Media Management",
      "description": "Boost brand visibility with planned content calendars & campaigns.",
      "tools": "Meta Business Suite, Buffer, Canva",
      "icon": Icons.share,
      "color": Color(0xFF3B82F6),
      "portfolio": [
        "assets/images/social1.jpg",
        "assets/images/social2.jpg",
      ],
    },
    {
      "title": "SEO & Paid Ads",
      "description": "Rank higher on Google and maximize ROI with ad campaigns.",
      "tools": "Google Ads, SEMrush, Facebook Ads",
      "icon": Icons.trending_up,
      "color": Color(0xFF8B5CF6),
      "portfolio": [
        "assets/images/seo1.jpg",
        "assets/images/seo2.jpg",
      ],
    },
    {
      "title": "Web & App Development",
      "description": "Responsive websites and mobile apps to grow your business.",
      "tools": "Flutter, WordPress, React",
      "icon": Icons.code,
      "color": Color(0xFF06B6D4),
      "portfolio": [
        "assets/images/web1.jpg",
        "assets/images/web2.jpg",
      ],
    },
    {
      "title": "UI/UX Design",
      "description": "User-friendly interfaces for apps and websites.",
      "tools": "Figma, Adobe XD, Sketch",
      "icon": Icons.design_services,
      "color": Color(0xFFEC4899),
      "portfolio": [
        "assets/images/ui1.jpg",
        "assets/images/ui2.jpg",
      ],
    },
    {
      "title": "Office Automation & Tech Support",
      "description": "Streamline workflows with MS Office & IT support.",
      "tools": "MS Word, Excel, PowerPoint, Google Workspace",
      "icon": Icons.business_center,
      "color": Color(0xFF84CC16),
      "portfolio": [
        "assets/images/office1.jpg",
        "assets/images/office2.jpg",
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        slivers: [
          // Header Section
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Our Services",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Professional solutions to elevate your business",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Stats Row
                  Row(
                    children: [
                      Expanded(
                        child: _buildQuickStat("8+", "Services", Icons.star),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildQuickStat("100+", "Projects", Icons.work),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildQuickStat("24/7", "Support", Icons.support_agent),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // Services List
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final service = services[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: _buildServiceCard(context, service),
                  );
                },
                childCount: services.length,
              ),
            ),
          ),

          // Bottom Spacing
          const SliverToBoxAdapter(
            child: SizedBox(height: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStat(String value, String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 0,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: const Color(0xFF6366F1),
            size: 20,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A1A),
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard(BuildContext context, Map<String, dynamic> service) {
    // ✅ Safe fallback for color and icon
    final Color serviceColor = (service["color"] as Color?) ?? Colors.blueGrey;
    final IconData serviceIcon = (service["icon"] as IconData?) ?? Icons.miscellaneous_services;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 0,
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          Container(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: serviceColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    serviceIcon,
                    color: serviceColor,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        service["title"] ?? "No Title",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A1A1A),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        service["description"] ?? "",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Tools Section
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: serviceColor.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.build_circle,
                    color: serviceColor,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      service["tools"] ?? "",
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w500,
                        height: 1.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Portfolio Section
          if (service["portfolio"] != null) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Portfolio Samples",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[800],
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 160,
              child: PageView.builder(
                controller: PageController(viewportFraction: 0.75),
                itemCount: (service["portfolio"] as List<String>).length,
                itemBuilder: (context, index) {
                  final images = service["portfolio"] as List<String>;
                  return Container(
                    margin: EdgeInsets.only(
                      left: index == 0 ? 20 : 8,
                      right: index == images.length - 1 ? 20 : 8,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          spreadRadius: 0,
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(images[index]),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withOpacity(0.3),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 12,
                            right: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.9),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                "${index + 1}/${images.length}",
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1A1A1A),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
          ],

          // Request Quote Button
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Container(
              width: double.infinity,
              height: 50,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    serviceColor,
                    serviceColor.withOpacity(0.8),
                  ],
                ),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: serviceColor.withOpacity(0.3),
                    spreadRadius: 0,
                    blurRadius: 15,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Request sent for ${service["title"]}",
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      backgroundColor: serviceColor,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.send_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      "Request a Quote",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
