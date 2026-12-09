import 'package:material_ui/material_ui.dart';
import 'package:mini_catalog/components/empty_cart_box.dart';
import 'package:mini_catalog/components/mini_card_tile.dart';
import 'package:mini_catalog/models/products_model.dart';

class CartScreen extends StatefulWidget {
  final List<Data> allProducts;
  final Set<int> cartIds;

  const new({super.key, required this.allProducts, required this.cartIds});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {

    final cartProducts = widget.allProducts
      .where((element) => widget.cartIds.contains(element.id))
      .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("Cart"), backgroundColor: Colors.white),
      
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(
                child: cartProducts.isEmpty 
                ? EmptyCartBox()
                : ListView.builder(
                  itemCount: cartProducts.length,
                  itemBuilder: (context, index) {
                    final item = cartProducts[index];
          
                    return MiniCardTile(
                      name: item.name!, 
                      tagline: item.tagline!, 
                      price: item.price!, 
                      imageUrl: item.image!,
                      onRemove: () {
                        setState(() {
                          widget.cartIds.remove(item.id);
                        });
                      },
                    );
                  },
                ),
              ),
        
              SizedBox(height: 20),
        
              ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          minimumSize: Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusDirectional.circular(12),
                          ),
                        ),
                      
                        child: Text(
                          "Checkout",
                          style: TextStyle(
                            color: Colors.white, 
                            fontSize: 16
                          ),
                        ),
                      ),
            ],
          ),
        ),
      ),
    );
  }
}