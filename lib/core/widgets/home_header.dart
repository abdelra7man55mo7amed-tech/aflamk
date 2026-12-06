
import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset("assets/imgs/logo.png" , width: 50,height: 50,),
        const SizedBox(width: 8),
        const Text(
          'Aflamk',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Spacer(),
        IconButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Notifications coming soon'),
              ),
            );
          },
          icon: const Icon(
            Icons.notifications_none,
            color: Colors.white,
          ),
        ),
        const CircleAvatar(
          radius: 17,
          backgroundColor: Color(0xFF30303A),
          child: Icon(
            Icons.person,
            color: Colors.white,
            size: 19,
          ),
        ),
      ],
    );
  }
}