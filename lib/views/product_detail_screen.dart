import 'package:material_ui/material_ui.dart';
import 'package:mini_catalog/models/products_model.dart';

class ProductDetailScreen extends StatefulWidget {
  final Data findProduct;
  final Set<int> cartIds;

  const new({super.key, required this.findProduct, required this.cartIds});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("Back"), backgroundColor: Colors.white),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                widget.findProduct.image!,
                width: double.infinity,
                height: 350,
                fit: BoxFit.cover,
              ),
          
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.findProduct.name!, 
                      style: TextStyle(
                        fontSize: 28, 
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                              
                    SizedBox(height: 4),
                              
                    Text(
                      widget.findProduct.tagline!, 
                      style: TextStyle(
                        fontSize: 14, 
                        fontStyle: FontStyle.italic, 
                        color: Colors.grey.shade800,
                      ),
                    ),
                    
                    SizedBox(height: 16),
                              
                    Text("Description", 
                      style: TextStyle(
                        fontSize: 28, 
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                              
                    SizedBox(height: 4),
                              
                    Text(widget.findProduct.description!, 
                      style: TextStyle(
                        fontSize: 16, 
                        fontWeight: FontWeight.normal,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                            
                    SizedBox(height: 16),
                            
                    Text(widget.findProduct.price!,
                      style: TextStyle(
                        fontSize: 28, 
                        color: Colors.green.shade800,
                      ),
                    ),
                            
                    SizedBox(height: 16),
                            
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          widget.cartIds.add(widget.findProduct.id!);
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Added to cart!"),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: Colors.green.shade700,
                            margin: EdgeInsets.only(
                              bottom: 80,
                              left: 20,
                              right: 20,
                            ),
                          ),
                        );
                      }, 
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        minimumSize: Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusDirectional.circular(12),
                        ),
                      ),
                    
                      child: Text(
                        "Buy Now",
                        style: TextStyle(
                          color: Colors.white, 
                          fontSize: 16
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}