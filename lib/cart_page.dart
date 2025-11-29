import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app/cart_provider.dart';
import 'package:shopping_app/global_variables.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart=Provider.of<CartProvider >(context).cart;
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('Cart'))),
      body: ListView.builder(
        itemCount: cart.length,
        itemBuilder: (context, index) {
          final cartItem = cart[index];
          return 
          ListTile(
            leading: CircleAvatar(
              backgroundImage:AssetImage(cartItem['imageUrl']as String) ,
              radius: 30,
            ),

            trailing: IconButton(onPressed: (){
              showDialog(
                // barrierDismissible: false,//if you do not want the user to exit without choosinhg.
                context: context,
               builder: (context){
                return AlertDialog(
                  title: Text('Delete product',
                  style: Theme.of(context).textTheme.titleMedium,
                  ),
                  content: 
                  Text(
                    'Are you sure you want to delete this product?'
                  ),

                 actions: [
                  TextButton(
                    onPressed:(){
                    Navigator.of(context).pop();
                  }, child: const Text('No',
                  style: TextStyle(color: Colors.blueAccent,fontWeight: FontWeight.bold),
                  ),
                  ),

                  
                  TextButton(
                    onPressed:(){
                      Provider.of<CartProvider>(context,listen: false).removeProduct(cartItem);
                       Navigator.of(context).pop();

                  }, child: const Text('Yes',
                  style: TextStyle(color: Colors.redAccent,fontWeight: FontWeight.bold),
                  ),
                  ),
                 ],
                );
               },
              );
            }, icon: const Icon(Icons.delete_rounded,color: Colors.red,)),
            title: 
            Text(cartItem['title'].toString(),
          style: Theme.of(context).textTheme.bodySmall,
          ),
          
          subtitle: Text('Size:${cartItem['size']}'),
            );
        },
      ),
    );
  }
}
