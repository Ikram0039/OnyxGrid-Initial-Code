// lib/models/product.dart

class Product {
  final int id;
  final String name;
  final String category;
  final double price;
  final String imageUrl;
  final String description;
  final String specs;
  final double rating;
  final bool isFeatured;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.imageUrl,
    required this.description,
    required this.specs,
    required this.rating,
    this.isFeatured = false,
  });
}

// ─── Local Data Repository ───────────────────────────────────────────────────
class ProductRepository {
  static const String _img = 'assets/images/products';

  static const List<Product> products = [
    // ── Mechanical Keyboards ──────────────────────────────────────────────
    Product(
      id: 1,
      name: 'Keychron Q1 Pro',
      category: 'Mechanical Keyboard',
      price: 199.99,
      imageUrl: '$_img/01_keychron_q1_pro.jpg',
      description:
          'A premium 75% layout wireless mechanical keyboard featuring QMK/VIA support, hot-swappable PCB, and a solid aluminium CNC body. Designed for the discerning typist who demands both performance and elegance.',
      specs:
          'Layout: 75% | Switch: Gateron G Pro | Connectivity: Bluetooth 5.1 / USB-C | Material: Aluminium',
      rating: 4.9,
      isFeatured: true,
    ),
    Product(
      id: 5,
      name: 'GMMK Pro Barebones',
      category: 'Mechanical Keyboard',
      price: 169.99,
      imageUrl: '$_img/05_gmmk_pro.webp',
      description:
          'The Glorious GMMK Pro is a 75% layout gasket-mounted keyboard offering an unmatched typing experience. Ships barebones — bring your own switches and keycaps for ultimate personalization.',
      specs:
          'Layout: 75% | Mount: Gasket | Connectivity: USB-C | Material: Aluminium CNC',
      rating: 4.8,
      isFeatured: true,
    ),
    Product(
      id: 7,
      name: 'NuPhy Air75 V2',
      category: 'Mechanical Keyboard',
      price: 109.99,
      imageUrl: '$_img/07_nuphy_air75.jpg',
      description:
          'Ultra-slim low-profile mechanical keyboard with a 75% layout. Features NuPhy\'s signature low-profile switches, tri-mode connectivity, and a sleek aluminium frame under 17mm thick.',
      specs:
          'Layout: 75% | Switch: Low-Profile | Connectivity: BT / 2.4GHz / USB-C | Height: 16.5mm',
      rating: 4.7,
    ),
    Product(
      id: 8,
      name: 'Akko MOD 007B',
      category: 'Mechanical Keyboard',
      price: 149.99,
      imageUrl: '$_img/08_akko_mod007.png',
      description:
          'A 75% gasket-mounted keyboard with a polycarbonate top case and aluminium bottom. Hot-swappable PCB with south-facing RGB and a satisfying flex typing experience.',
      specs:
          'Layout: 75% | Mount: Gasket | PCB: Hot-swap | Material: PC + Aluminium',
      rating: 4.6,
    ),
    Product(
      id: 9,
      name: 'Epomaker TH80 V2',
      category: 'Mechanical Keyboard',
      price: 89.99,
      imageUrl: '$_img/09_epomaker_th80_v2.png',
      description:
          'Compact 75% wireless mechanical keyboard with rotary knob, PBT keycaps, and tri-mode connectivity. An excellent entry point into premium mechanical keyboards.',
      specs:
          'Layout: 75% | Switch: Gateron Pro | Connectivity: BT / 2.4GHz / USB-C | Knob: Rotary',
      rating: 4.5,
    ),

    // ── Desk Mats ─────────────────────────────────────────────────────────
    Product(
      id: 2,
      name: 'Deskr Dark Mode Deskpad',
      category: 'Desk Mat',
      price: 79.99,
      imageUrl: '$_img/02_deskr_dark_mode.png',
      description:
          'A 900×400mm deskpad with a deep charcoal surface and minimalist dark-mode aesthetic. Stitched edges and a non-slip rubber base protect your desk while providing smooth mouse tracking.',
      specs:
          'Size: 900×400mm | Surface: Microfiber | Base: Anti-slip rubber | Edge: Stitched',
      rating: 4.7,
      isFeatured: true,
    ),
    Product(
      id: 3,
      name: 'Deskr Mist Deskpad',
      category: 'Desk Mat',
      price: 69.99,
      imageUrl: '$_img/03_deskr_mist.png',
      description:
          'Soft mist-grey deskpad with a calming neutral palette. Ideal for clean, minimal setups that need subtle texture without visual noise.',
      specs:
          'Size: 900×400mm | Surface: Microfiber | Base: Anti-slip rubber | Color: Mist Grey',
      rating: 4.6,
    ),
    Product(
      id: 10,
      name: 'Deskr Black Waves Deskpad',
      category: 'Desk Mat',
      price: 59.99,
      imageUrl: '$_img/10_deskr_black_waves.png',
      description:
          'Bold wave-pattern deskpad in deep black tones. Adds visual depth to your workspace while maintaining a professional, premium look.',
      specs:
          'Size: 900×400mm | Surface: Microfiber | Pattern: Black Waves | Base: Rubber',
      rating: 4.8,
    ),
    Product(
      id: 11,
      name: 'Deskr Great Wave Deskpad',
      category: 'Desk Mat',
      price: 59.99,
      imageUrl: '$_img/11_deskr_great_wave.png',
      description:
          'Japanese-inspired great wave artwork on a full-size deskpad. A statement piece for creators who want art and function on the same surface.',
      specs:
          'Size: 900×400mm | Surface: Microfiber | Design: Great Wave | Base: Rubber',
      rating: 4.9,
    ),
    Product(
      id: 12,
      name: 'Deskr Cybertokyo Deskpad',
      category: 'Desk Mat',
      price: 54.99,
      imageUrl: '$_img/12_deskr_cybertokyo.png',
      description:
          'Neon-lit cyberpunk cityscape deskpad for gaming and creative setups. High-contrast pixel art that pops against a dark workspace.',
      specs:
          'Size: 900×400mm | Surface: Microfiber | Design: Cybertokyo | Base: Rubber',
      rating: 4.5,
    ),
    Product(
      id: 14,
      name: 'Deskr Fujiyoshida Deskpad',
      category: 'Desk Mat',
      price: 54.99,
      imageUrl: '$_img/14_deskr_fujiyoshida.png',
      description:
          'Pixel-art Fujiyoshida cityscape deskpad with rich color and fine detail. Perfect for enthusiasts who want a scenic backdrop at their desk.',
      specs:
          'Size: 900×400mm | Surface: Microfiber | Design: Fujiyoshida | Base: Rubber',
      rating: 4.7,
    ),
    Product(
      id: 16,
      name: 'Deskr Pixel Palace Deskpad',
      category: 'Desk Mat',
      price: 54.99,
      imageUrl: '$_img/16_deskr_pixel_palace.png',
      description:
          'Vibrant pixel palace artwork on a wide-format deskpad. Combines retro gaming aesthetics with everyday desk protection.',
      specs:
          'Size: 900×400mm | Surface: Microfiber | Design: Pixel Palace | Base: Rubber',
      rating: 4.6,
    ),

    // ── Desk Accessories ────────────────────────────────────────────────────
    Product(
      id: 4,
      name: 'Keychron Resin Palm Rest',
      category: 'Desk Accessory',
      price: 49.99,
      imageUrl: '$_img/04_keychron_palm_rest.jpg',
      description:
          'Resin palm rest designed for Keychron 75% and 65% keyboards. Ergonomic support with a smooth finish that complements aluminium keyboard frames.',
      specs:
          'Material: Resin | Compatibility: 75%/65% Keyboards | Finish: Smooth | Base: Anti-slip',
      rating: 4.6,
    ),
    Product(
      id: 6,
      name: 'Deskr Gray Topo Keycaps',
      category: 'Desk Accessory',
      price: 64.99,
      imageUrl: '$_img/06_deskr_topo_keycaps.png',
      description:
          'PBT keycap set featuring a grey topo canyon colorway. Compatible with Cherry MX stems and most 60–100% layouts for a cohesive desk aesthetic.',
      specs:
          'Material: PBT | Profile: Cherry | Compatibility: MX Stem | Colorway: Gray Topo',
      rating: 4.5,
    ),
    Product(
      id: 13,
      name: 'BenQ ScreenBar Halo',
      category: 'Desk Accessory',
      price: 179.99,
      imageUrl: '$_img/13_benq_screenbar.png',
      description:
          'Monitor-mounted LED light bar with wireless controller and back ambient lighting. Eliminates screen glare while providing even, flicker-free illumination for late-night sessions.',
      specs:
          'Type: Monitor Light Bar | Control: Wireless Dial | Ambient: Rear LED | CRI: 95+',
      rating: 4.7,
      isFeatured: true,
    ),
    Product(
      id: 15,
      name: 'CalDigit TS4 Dock',
      category: 'Desk Accessory',
      price: 399.99,
      imageUrl: '$_img/15_caldigit_ts4.jpg',
      description:
          'Thunderbolt 4 docking station with 18 ports including 2.5GbE, SD 4.0, and 98W laptop charging. The ultimate single-cable solution for a clean, cable-managed desk.',
      specs:
          'Ports: 18 | Standard: Thunderbolt 4 | Charging: 98W | Ethernet: 2.5GbE',
      rating: 4.9,
      isFeatured: true,
    ),
  ];

  static const Map<String, String> categoryLabels = {
    'Mechanical Keyboard': 'KEYBOARDS',
    'Desk Mat': 'DESK MATS',
    'Desk Accessory': 'ACCESSORIES',
  };

  static List<String> get categories {
    final cats = products.map((p) => p.category).toSet().toList();
    cats.sort();
    return cats;
  }

  static List<Product> getByCategory(String category) =>
      products.where((p) => p.category == category).toList();

  static List<Product> getFeatured() =>
      products.where((p) => p.isFeatured).toList();

  static Product getById(int id) =>
      products.firstWhere((p) => p.id == id);
}
