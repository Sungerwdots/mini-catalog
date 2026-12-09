import 'dart:developer';

import 'package:material_ui/material_ui.dart';
import 'package:mini_catalog/components/product_card_tile.dart';
import 'package:mini_catalog/models/products_model.dart';
import 'package:mini_catalog/services/api_service.dart';
import 'package:mini_catalog/views/cart_screen.dart';
import 'package:mini_catalog/views/product_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ApiService apiService = ApiService();
  List<Data> allProducts = [];
  bool isLoading = false;
  String errorMessage = "";
  
  Set<int> cartIds = {};

  Future<void> loadProducts () async {
    try {
      setState(() {
        isLoading = true;
      });

      final allList = await apiService.fetchProducts();

      log("Ürünler başarıyla getirildi");

      setState(() {
        allProducts = allList.data ?? [];
      });
    } catch (e) {
      setState(() {
        errorMessage = "Failed to load products";

        log("Ürün getirme işlemi sırasında bir hata meydana geldi");
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    loadProducts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Discover",
                  style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
                  ),

                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context, 
                        MaterialPageRoute(
                          builder:(context) => CartScreen(
                            allProducts: allProducts, 
                            cartIds: cartIds,
                          ),
                        ), 
                      );
                    }, 
                    iconSize: 32,
                    icon: Icon(Icons.shopping_bag_outlined),
                  ),
                ],
              ),
          
              SizedBox(height: 8),
          
              Text("Find what you are looking for",
              style: TextStyle(fontSize: 16, color: Colors.grey),
             ),
          
              SizedBox(height: 14),
          
              Container(
                decoration: BoxDecoration(
                  color: Color(0xFFF5F5F6),
                  borderRadius: BorderRadius.circular(12),
                ),
                  child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search products...",
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                    prefixIcon: Icon(Icons.search),
                    contentPadding: EdgeInsets.symmetric(vertical: 14),                  
                  ),
                ),
              ),
            
              SizedBox(height: 16),

              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(12),
                child: Image.network(
                  "https://wantapi.com/assets/banner.png",
                  width: double.infinity,
                  height: 80,
                  fit: BoxFit.cover,
                  ),
              ),

              SizedBox(height: 16),

              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    setState(() {
                      loadProducts();
                    });
                  },
                  child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.7,
                    ),             
                    itemCount: allProducts.length,    
                    itemBuilder: (context, index) {
                      final findProduct = allProducts[index];
                                
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context, 
                            MaterialPageRoute(
                              builder: (context) => ProductDetailScreen(
                                findProduct: findProduct, 
                                cartIds: cartIds,
                              ),
                            ),
                          );
                        },
                        child: ProductCardTile(findProduct: findProduct),
                      );
                    },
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
