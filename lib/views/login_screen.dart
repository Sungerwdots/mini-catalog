import 'package:material_ui/material_ui.dart';
import 'package:mini_catalog/views/home_screen.dart';
import 'package:mini_catalog/services/local_storage_service.dart';

class LoginScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  LocalStorageService lsService = LocalStorageService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Welcome Back!", style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold)
                ),
            
                SizedBox(height: 6),
            
                Text("Please login to your account", style: TextStyle(color:Colors.grey)
                ),
            
                SizedBox(height: 40),
            
                TextFormField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: "Username",
                    prefixIcon: Icon(Icons.person_outline),
                    filled: true,
                    fillColor: Colors.grey.shade200,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    
                    if (value == null || value.trim().isEmpty) {
                      return("İsim alanı boş geçilemez!");
                    }
                    return null;
                  },
                ),
                
                SizedBox(height: 20),
            
                TextFormField(
                  controller: passwordController,
                  decoration: InputDecoration(
                    labelText: "Password",
                    prefixIcon: Icon(Icons.person_outline),
                    filled: true,
                    fillColor: Colors.grey.shade200,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    
                    if (value == null || value.trim().isEmpty) {
                      return("Şifre alanı boş geçilemez!");
                    }
                    return null;
                  },
                ),
            
                SizedBox(height: 20),
            
                ElevatedButton(
                  onPressed: (){

                    if (formKey.currentState!.validate()) {
                      // İleri sayfaya geçiş yap
                      
                      lsService.saveData(nameController.text);

                      Navigator.push(context, 
                        MaterialPageRoute(builder: (context) => HomeScreen())
                      );
                    }
                      // Hata durumunu yönet  
                  }, 
                  
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                    minimumSize: Size(double.infinity, 45),
                  ),
                  
                  child: Text("login", style: TextStyle(color: Colors.white)),
                ),
            
                SizedBox(height: 20),
            
                Center(child: Text("2026")),
              ],
            ),
          ),
        ),
      ),
    );
  }
}