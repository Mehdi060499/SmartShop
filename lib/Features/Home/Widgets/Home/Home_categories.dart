import 'package:flutter/material.dart';

class HomeCategories extends StatelessWidget {
  const HomeCategories({super.key});

  final List<Map<String, String>> categories = const [
    {"name": "Gadgets", "image": "https://lh3.googleusercontent.com/aida-public/AB6AXuD6A7biJ0Ort39FkM6lmCyjMcfDhDtt8QElxZ8rdIpNcgaCBfBKITp3B_mCNhJFx4aoRbJKiG4n8sC4vsabYIJvo6igyHZjtONOoQlXSaQksm4x80RJ9Ls4EjqVItUhf_KGXxsQlMvUioiqRiWUQxXafXoyfBeFAFipAfM4lybmOBs2utmPjNnjqEpfNxSHuTaNhhQHJDPh7-zXj9xttgYh2W9i2JLWKaVzkMNq5loxENTMPN-QExTI_1vWlxDx8b4U4_yNdZSo_LRv"},
    {"name": "Apparel", "image": "https://lh3.googleusercontent.com/aida-public/AB6AXuDU_OKzNObr7pU-ba60_jslJ9-YrLSK9M5RueZ6ENoK4Qz61-XeNB-k90pi7rKhknK_m-7L8sBqCW0dqZfQ7a8c7g6YEuiQw2Gfu_Axm33aFNdJs_LR8Lyrf5uBuWBMmifzQoCFYVlJ6pxa4XNDI7Muj_jte5vU22rxvI1sfULzP8K8t22LvsEpixbixqxpMZCCKafpwJeAbdt8j5KObDAul1839USS9LgGgPqgzzoYSLDW5-amB6gSbZTAEUTd0F_AQE56xUjS4P6n"},
    {"name": "Groceries", "image": "https://lh3.googleusercontent.com/aida-public/AB6AXuBEBk-blBTWmYA8TPomDXFXYci7qwZIup9cVnD6a41pBhg6fUlzYN-lyTlmeQSZPa9FhQXaXwt9xS3kRkrR8ML_N7QIdXmsHg7EGRaHXiotPbc0Tk9Ja_rNdEupzm28Y7pIhnAE01cl14J4F7qEDBbLW5Oy8ORVyAIMYuGWKQWslee-BGAeKWZpbYC3icdaTy5PjIA7Ajxt7V7Z3OetwTnTlDs6nEDUantaA2MvaHD2UTadpBF-NOc52mr-z3HbL_Bwgap0c13MA-9y"},
    {"name": "Decor", "image": "https://lh3.googleusercontent.com/aida-public/AB6AXuDjonWFsfEO0KOjqlJOOLWOg-AhRgz7yOrrsKa5oUqO_fbWtcqhRcUAxnXp-bgGOs2iPdPXjgA7jTifJbY6o0lQKNSzp7OeU2jZ23y0A0DLlkri2h9UGTLgZer--e5qlAcVOkYiDh6jXCxvFnwZjfg8yGpGXFwAm0VI1qZlGe7oJ-e0Pmd0roz7DrsfUuX0VS8d3NU-Xs0d5RvxH2a2yHLBtDa98Wqy-UF5EEDjgXxHpP6R7N9SdGhWbz1u-VccY7MT-7pYXBe34dVg"},
    {"name": "Beauty", "image": "https://lh3.googleusercontent.com/aida-public/AB6AXuDIesLIMtjjkLU0GaEBk6R1eMr13w6asuBI90IhGUI6Bwo7zdp4gw9re1kcXzcqzGPefI8_AFfLBEzwFfGm88PE3fiNRy9XhARObt2KsuHHvJ6_W5HwBSYS7z4mbC5UyXZURFrrO8gmfLBPmTCSk0P31F4xF_TSno-RKn2qXqAdJewzhoP4HfF3h_oBprmFB2ZcI2Xlqk-BX5C4n4dr9veifuFoqMCOOJavRjEp1m2UbvJTEpubpyziWVirkz5wDnytpna5VnrZAwrV"},
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Column(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      width: 2,
                      color: const Color(0xFF5B13EC),
                    ),
                    image: DecorationImage(
                      image: NetworkImage(category['image']!),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  category['name']!,
                  style: const TextStyle(
                      color: Colors.white, fontSize: 12, fontWeight: FontWeight.w400),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
