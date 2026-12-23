import 'package:flutter/material.dart';

void main() => runApp(const EntregaJaApp());

const navy = Color(0xFF102A43);
const orange = Color(0xFFFF8A34);
const cream = Color(0xFFF6F7F9);
const green = Color(0xFF168A68);

const brazilStates = <String>[
  'AC','AL','AP','AM','BA','CE','DF','ES','GO','MA','MT','MS',
  'MG','PA','PB','PR','PE','PI','RJ','RN','RS','RO','RR','SC','SP','SE','TO'
];

class EntregaJaApp extends StatelessWidget {
  const EntregaJaApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Entrega Já',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: cream,
      colorScheme: ColorScheme.fromSeed(seedColor: orange, primary: navy),
      appBarTheme: const AppBarTheme(backgroundColor: cream, foregroundColor: navy, elevation: 0),
    ),
    home: const WelcomePage(),
  );
}

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});
  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  String state = 'RJ';
  final cityController = TextEditingController(text: 'Nova Iguaçu');

  @override
  void dispose() {
    cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: ListView(padding: const EdgeInsets.all(24), children: [
      const SizedBox(height: 28),
      Container(height: 76, width: 76,
        decoration: BoxDecoration(color: orange, borderRadius: BorderRadius.circular(24)),
        child: const Icon(Icons.local_shipping_rounded, size: 42, color: navy)),
      const SizedBox(height: 22),
      const Text('Entrega Já', style: TextStyle(fontSize: 38, fontWeight: FontWeight.w900, color: navy)),
      const SizedBox(height: 8),
      const Text('Compras e entregas em todo o Brasil.', style: TextStyle(fontSize: 18, color: Colors.black54)),
      const SizedBox(height: 22),
      const Text('Escolha sua região', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: navy)),
      const SizedBox(height: 10),
      TextField(controller: cityController, decoration: InputDecoration(
        labelText: 'Cidade', hintText: 'Digite sua cidade', filled: true, fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none))),
      const SizedBox(height: 10),
      DropdownButtonFormField<String>(
        value: state,
        decoration: InputDecoration(labelText: 'Estado', filled: true, fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none)),
        items: brazilStates.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
        onChanged: (v) { if (v != null) setState(() => state = v); },
      ),
      const SizedBox(height: 8),
      const Text('A disponibilidade de lojas e entregadores varia conforme a cidade.',
        style: TextStyle(color: Colors.black54, fontSize: 12)),
      const SizedBox(height: 22),
      const Text('Como você quer entrar?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      RoleButton(title: 'Sou cliente', subtitle: 'Quero comprar e acompanhar pedidos',
        icon: Icons.shopping_bag_outlined, onTap: () => openRole(context, 'Cliente')),
      RoleButton(title: 'Tenho uma loja', subtitle: 'Quero anunciar produtos e receber pedidos',
        icon: Icons.storefront_outlined, onTap: () => openRole(context, 'Loja')),
      RoleButton(title: 'Sou entregador', subtitle: 'Quero visualizar oportunidades de entrega',
        icon: Icons.delivery_dining, onTap: () => openRole(context, 'Entregador')),
      const SizedBox(height: 10),
      const Center(child: Text('Protótipo inicial • produtos e pedidos demonstrativos',
        style: TextStyle(color: Colors.black45, fontSize: 11))),
    ])),
  );

  void openRole(BuildContext context, String role) {
    final city = cityController.text.trim().isEmpty ? 'Sua cidade' : cityController.text.trim();
    Navigator.push(context, MaterialPageRoute(builder: (_) => RoleHome(role: role, location: '$city - $state')));
  }
}

class RoleButton extends StatelessWidget {
  final String title, subtitle;
  final IconData icon;
  final VoidCallback onTap;
  const RoleButton({super.key, required this.title, required this.subtitle, required this.icon, required this.onTap});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Card(child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: CircleAvatar(backgroundColor: const Color(0xFFFFE7D5), child: Icon(icon, color: navy)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: navy)),
      subtitle: Text(subtitle), trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
      onTap: onTap,
    )),
  );
}

class RoleHome extends StatefulWidget {
  final String role, location;
  const RoleHome({super.key, required this.role, required this.location});
  @override
  State<RoleHome> createState() => _RoleHomeState();
}

class _RoleHomeState extends State<RoleHome> {
  int selected = 0;
  final products = const [
    Product('Kit de pulseiras', 'Acessórios', 'R\$ 19,90', Icons.watch_outlined),
    Product('Camiseta básica', 'Moda', 'R\$ 39,90', Icons.checkroom_outlined),
    Product('Garrafa térmica', 'Casa e utilidades', 'R\$ 29,90', Icons.local_drink_outlined),
    Product('Fone de ouvido', 'Eletrônicos', 'R\$ 49,90', Icons.headphones_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final pages = widget.role == 'Cliente'
      ? [customerPage(), simplePage('Meus pedidos', Icons.receipt_long, 'Seus pedidos aparecerão aqui.'), simplePage('Minha conta', Icons.person_outline, 'Cadastro e endereços serão configurados na próxima etapa.')]
      : widget.role == 'Loja'
      ? [simplePage('Painel da loja', Icons.storefront, 'Cadastre seus produtos e acompanhe novos pedidos.'), simplePage('Produtos', Icons.inventory_2_outlined, 'Seus produtos cadastrados aparecerão aqui.'), simplePage('Pedidos', Icons.receipt_long, 'Os pedidos da sua loja aparecerão aqui.')]
      : [simplePage('Entregas disponíveis', Icons.delivery_dining, 'As ofertas de entrega aparecerão aqui.'), simplePage('Minhas entregas', Icons.route, 'Seu histórico de entregas aparecerá aqui.'), simplePage('Meu perfil', Icons.person_outline, 'Seus dados e veículo serão configurados aqui.')];

    return Scaffold(
      appBar: AppBar(title: Text('Entrega Já • ${widget.role}'),
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context))),
      body: pages[selected],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected, onDestinationSelected: (v) => setState(() => selected = v),
        destinations: widget.role == 'Cliente'
          ? const [NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Início'), NavigationDestination(icon: Icon(Icons.receipt_long), label: 'Pedidos'), NavigationDestination(icon: Icon(Icons.person_outline), label: 'Conta')]
          : widget.role == 'Loja'
          ? const [NavigationDestination(icon: Icon(Icons.dashboard_outlined), label: 'Painel'), NavigationDestination(icon: Icon(Icons.inventory_2_outlined), label: 'Produtos'), NavigationDestination(icon: Icon(Icons.receipt_long), label: 'Pedidos')]
          : const [NavigationDestination(icon: Icon(Icons.delivery_dining), label: 'Disponíveis'), NavigationDestination(icon: Icon(Icons.route), label: 'Entregas'), NavigationDestination(icon: Icon(Icons.person_outline), label: 'Perfil')],
      ),
    );
  }

  Widget customerPage() => ListView(padding: const EdgeInsets.all(18), children: [
    Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: navy, borderRadius: BorderRadius.circular(22)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Sua região, suas lojas.', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6), const Text('Encontre produtos e receba em casa.', style: TextStyle(color: Colors.white70)),
        const SizedBox(height: 14), Row(children: [
          const Icon(Icons.location_on, color: orange, size: 18), const SizedBox(width: 5),
          Expanded(child: Text(widget.location, style: const TextStyle(color: Colors.white, fontSize: 12))),
        ]),
      ])),
    const SizedBox(height: 18),
    TextField(decoration: InputDecoration(hintText: 'O que você está procurando?', prefixIcon: const Icon(Icons.search),
      filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none))),
    const SizedBox(height: 22), const Text('Categorias', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: navy)),
    const SizedBox(height: 10), const Wrap(spacing: 8, runSpacing: 8, children: [
      CategoryPill('Moda', Icons.checkroom), CategoryPill('Acessórios', Icons.watch),
      CategoryPill('Eletrônicos', Icons.headphones), CategoryPill('Casa', Icons.chair_alt),
    ]),
    const SizedBox(height: 22), const Text('Destaques', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: navy)),
    const SizedBox(height: 8), ...products.map((p) => ProductTile(product: p)),
    const SizedBox(height: 12), const Text('Produtos de exemplo para demonstração. A operação ainda não está ativa.',
      style: TextStyle(color: Colors.black45, fontSize: 11)),
  ]);

  Widget simplePage(String title, IconData icon, String description) => Center(
    child: Padding(padding: const EdgeInsets.all(28), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      CircleAvatar(radius: 38, backgroundColor: const Color(0xFFFFE7D5), child: Icon(icon, size: 38, color: navy)),
      const SizedBox(height: 18), Text(title, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: navy)),
      const SizedBox(height: 8), Text(description, textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54)),
    ])),
  );
}

class CategoryPill extends StatelessWidget {
  final String label; final IconData icon;
  const CategoryPill(this.label, this.icon, {super.key});
  @override
  Widget build(BuildContext context) => Chip(avatar: Icon(icon, size: 17, color: navy), label: Text(label),
    backgroundColor: Colors.white, side: BorderSide.none);
}

class Product {
  final String name, category, price; final IconData icon;
  const Product(this.name, this.category, this.price, this.icon);
}

class ProductTile extends StatelessWidget {
  final Product product;
  const ProductTile({super.key, required this.product});
  @override
  Widget build(BuildContext context) => Card(margin: const EdgeInsets.only(bottom: 9), child: ListTile(
    contentPadding: const EdgeInsets.all(12),
    leading: Container(width: 54, height: 54, decoration: BoxDecoration(color: const Color(0xFFFFE7D5), borderRadius: BorderRadius.circular(14)),
      child: Icon(product.icon, color: navy, size: 28)),
    title: Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold, color: navy)),
    subtitle: Text(product.category),
    trailing: Text(product.price, style: const TextStyle(fontWeight: FontWeight.w800, color: green)),
    onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Compra será ativada na próxima etapa.'))),
  ));
}
