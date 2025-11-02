import 'package:flutter/material.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  // Liste complète des catégories (nom, image, icône)
  final List<Map<String, dynamic>> categories = const [
    {
      "name": "Smart Lighting",
      "image": "https://lh3.googleusercontent.com/aida-public/AB6AXuCXoxrzbwtnBEAvWJCfYUWTWEN9REwsH-DNfsBvpeQ4ABghb3Xuzr7I0bVsevihVU00PpbJpiVr0ZEjECOGCscvgXMYJeR1UdKAcDEuApQghtmLYkWEElQETvFGGQ3LXemLKwOHtx0nnLFuTtRSrXvn6-HETITNp_qjogIk3xR4ayeI_EdKnAbEHZk4lZuzIwpmvnp-rqTlo0TqjzrGCmNoqVgceUo2qtzgCPbEsj_1CHiwB8k1lQtqXGhm8R7PJH6pl2FaQJcS-OlS",
      "icon": Icons.lightbulb,
      "iconColor": Colors.yellow
    },
    {
      "name": "Home Security",
      "image": "https://lh3.googleusercontent.com/aida-public/AB6AXuA6grHYvhiKAysjqCpTgy7LYSSKbiWCp1EoNmT326mLSNGvHU81LEzhq-gSL5OM8jFeFlaAHoObGPG-z1yS9j5iNrbNxAu8ynAou2EBrt9TuroyhGPfcdj7AExJ1NwZrc8A8X0Fgt6WVWzvZ6XudwsMgb55SjVuaSwjnfWJLhNun-J89SfGpj2PvKiYn5ILB02CdY7AGxQFW1SITNePwMh3YiL7klPZRiGxP10lGWtlpo9ViTpoWt1q6Xr8-SB5buLgSAeMKLXgMtVv",
      "icon": Icons.security,
      "iconColor": Colors.blue
    },
    {
      "name": "Smart Speakers",
      "image": "https://lh3.googleusercontent.com/aida-public/AB6AXuAXorCXTkRZh-z5GD1mpQ7Iug0YkYXdPCNz4IH7i-Gek2UJoQ8VZIhjt7EWpj4rBAUriCz8aD5aZEWPVdjhCHE_988Svo-h0KZpJfKe52USXunj3sR81GHNZhk57yX1luzHshIBpDZGqMIRKaWKtmO1B2msK_OoiBqeeguw1lN_c4uqRxVkfzsoWve8oQb1Ta5IMN_NgO17qwnIfrnuYbCUoEc4D8jylZNuM0jPApRzZgGn73OTYaX2ar57G_bcpG6FGX3jNYwQ-BFW",
      "icon": Icons.speaker,
      "iconColor": Colors.redAccent
    },
    {
      "name": "Thermostats",
      "image": "https://lh3.googleusercontent.com/aida-public/AB6AXuBWmf--P7lIojd4xqeCRTtdilzSt-iyM2eBXAkX00z5oMBuw9IzUOlYnFyBFMnVsA8fOQJ25QQTvgOYKK2qMdux9cVwPSuzUWFav6kj6M8zQrV_K4Mqeiutb9R0Rw9heRwoXeBlwsH96-F-XhsO1Tr7WEmwAt_Xio1j-tAiPAG0H2PhLLqAMjHTvbz_FNrXApbgGX66ot5ru_5L5cIx1kTkfmO13m2fhH30mCXa8jTLyosGgw1OVg2vNX8ngdeYeUAXKGo9z-x859FL",
      "icon": Icons.thermostat,
      "iconColor": Colors.cyan
    },
    {
      "name": "Kitchen",
      "image": "https://lh3.googleusercontent.com/aida-public/AB6AXuC0tQtud9FGSdNN83hzKeeE5Wl3ZgtwH-_7eClmGfRG24YKXouaza-57-NmjIe9V2AvZKysJNA7onCLkSWDL1SY8pEcW8JRokZDDCt1af1xWwtv_01Q1XKQvzdWhNsOy5KPsCKd5hTIfa9Mpexzw1RCZLlidGuzJo3ljeuUEKmaKdQcADxpbgQ6oJ3qvVh2wiRERPIrSVPPIjcPI9STSvMI1QI3_9sSiBzk-dgqwK0HY3_Vpo3jWGBBlOR72352_XrVxEMwJjj18wV4",
      "icon": Icons.blender,
      "iconColor": Colors.orange
    },
    {
      "name": "Health & Fitness",
      "image": "https://lh3.googleusercontent.com/aida-public/AB6AXuD4yBxgjuziwyiwgYBAzqgXG9eQeRb0ukdALU6C4LoEIkxb_ZlrH72smWe9iAZvoDC7mRopx5x9z4yGFLclNbwe9Sm_kC_4JKzQ1z-8hS8t35uNFd_5MBIUBJT2Pa9MGyz5GPDjHnKK72ZH4qAwHCQ1SLSNFPGDeoqR9MKsa9LpmGuSHCm3yUaevVmmWTfknV7F75k_jivoWqiY3IYdxFs8RJRrcmbW4VXenCC9j_4lSWp1jBF6ERL5vMq9wqkwgq8QoAQWxS9ATB6o",
      "icon": Icons.monitor_heart,
      "iconColor": Colors.lime
    },
    {
      "name": "Wearables",
      "image": "https://lh3.googleusercontent.com/aida-public/AB6AXuCdMy62NcJeeWS_XSKXHlX1zxob1WmbUNXgDE1z2H0OG-ky2DHZ9CxcFIcLk5NkSupdcslZCAu_QgtICN11aIePwp5C1bzpNUQGdqpOJfOBdhg3oWFh6avO1hMgDENZjWf3U62uMpCLXqoWTAbta4sxBOlGP8GPVMCyh5_uqULP3RdQpnKrck8J7tLocLyxha-NzLbmdqVTHCrCTz2rnroOSHoVm0lCQlvKCtrDXROqE4ABJgK_20Luba83oY9ynYcuY_UFN6-GeOuh",
      "icon": Icons.watch,
      "iconColor": Colors.purple
    },
    {
      "name": "Networking",
      "image": "https://lh3.googleusercontent.com/aida-public/AB6AXuCniWkzuACexzd8Q-smrv41OM-OtR5lzMjRpuWXny_vWDlP4407RCIe2lc4TPYe9lfaobu3IP0TqSOO_X1hOBnqgyUaEHEHSHkFyRwp78-kSilihpYuqHfZoY59QciBNVPFLx2O2EJzBMZuTTY1MknngKLNztKIntSyNuaDBAyFNQffAn_Iw034i5x8mGt_r5pw2pQHFqL0GmNe9Ggj656-nqDDAV0wOTnK9JPC6VkUSM1kN89Pp2cZ0gKOvFO91ngRnCx8VP61EvRR",
      "icon": Icons.router,
      "iconColor": Colors.teal
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF161022), // background-dark
      appBar: AppBar(
        backgroundColor: const Color(0xFF161022),
        title: const Text("Categories"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 1,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final category = categories[index];
            return GestureDetector(
              onTap: () {
                // naviguer vers les produits de la catégorie
              },
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      category['image']!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                      color: Colors.black.withOpacity(0.3),
                      colorBlendMode: BlendMode.darken,
                    ),
                  ),
                  Positioned(
                    bottom: 12,
                    left: 12,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: category['iconColor'].withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(category['icon'], color: category['iconColor'], size: 24),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          category['name']!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            );
          },
        ),
      ),

    );
  }
}
