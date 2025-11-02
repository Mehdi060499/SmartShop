import 'package:flutter/material.dart';

class HomeProductList extends StatelessWidget {
  const HomeProductList({super.key});

  final List<Map<String, dynamic>> products = const [
    {
      "name": "Chrono Watch",
      "price": 299.99,
      "image": "https://lh3.googleusercontent.com/aida-public/AB6AXuDcls4uNzP69PXhpZatRJFFzpWzWbZMEW4n1rd72OW6KwwFwCnMjHEhuSThwhmPNHTsJQ8ouuAoy-LN7-9kvWb7V9lNMwT7eVyjPee3zFddBrq3AcdZhK6FgsYreCfV6L-ZmXkJUXvvTkpx-erezONyZGzl4V-7X6TqvJEUwg6Ld3bXqgXQT0dewuA2PPTve5j5tBUlLgD9foQIInJqPSzR3vwCjrY6FtcNnN0U0B0rI1PLpMQtvbNCtcpzNUG7yZS2V7tPugLQczJk",
    },
    {
      "name": "Aura Headphones",
      "price": 199.99,
      "image": "https://lh3.googleusercontent.com/aida-public/AB6AXuBV1bB8eCreHhbGJz9g_aFvTInBQcFXouLc9AMr7veHvImEyXUkhtoexGOPf1I4MdenNnhMyjTRM8mL-ToPVqj4qqk2Ca8UgSsw2U-d94di2jogXj0noKhaOtLj8LuauMkL4OmUKy-n78-zl36hCiV6EYLU_bNTOkHd7-oeEvw7VSpANunIWH8tDo5XBeIwTJt5CU80axwFR129Y6G87BYqmqK5EvklmHq4lHjJ9oYwpbdvhF6RglfQCw8rfk4VFy_y3Qk_mdUU4Ha5",
    },
    {
      "name": "Barista Pro",
      "price": 149.99,
      "image": "https://lh3.googleusercontent.com/aida-public/AB6AXuDDovFFox8g1ThqylQp-aN9iQJ3p1GAireAWnCZtBIFh2b9XB4BF7Q9seR5Ul-fvpUGoeONj9QWNN-Dqll5OR1pQ7qybXtIRSCuib-MEMwCu2Moyoep-bAPA6VTvt662qsVKRJa8EdarAV-vgmnmUyflE2gNRT3KkgsY2DrgJGl92cxmal94tk5hjgGek4DdOQk-zuL4L45tYxphAs7sQGpDncaN5chg5YU9zf-bALl1CutSjJsjA9jAO3MAAXbkfmLOPUi-CGhM4mT",
    },
    {
      "name": "VR Nexus",
      "price": 399.99,
      "image": "https://lh3.googleusercontent.com/aida-public/AB6AXuC5V6dHskECh8nMtbHGchLYfph2wnKmMkhypxm2oCdw3T3L9BwAd9un7-jE422LjtH5Cfp2y1QR9vbRVg1SxIvpMP5E8QqG9y0uh92D4gEImcZPNNskB1NNpo0j9bDvF-uEjHkq4y1fXdHeX4Ee-w0BS5eeaknncIbVJpXI-2HUfgrE17D5BEe4ZUBgb_qHDpdj9CZ3xVwWtSiPrEQ545TGubw76DrPcdf3o-oAhXvku_OtmBOrPQ5A0JcVAITF0HyyNvDX1KqVJLyx",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.7,
      ),
      itemBuilder: (context, index) {
        final product = products[index];
        return Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: NetworkImage(product['image']),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.3),
                          shape: BoxShape.circle,
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(4.0),
                          child: Icon(Icons.favorite_border, color: Colors.white, size: 20),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                product['name'],
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('\$${product['price']}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF5B13EC),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.add_shopping_cart, color: Colors.white, size: 20),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
