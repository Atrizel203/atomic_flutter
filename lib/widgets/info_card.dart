import 'package:flutter/material.dart';

class UserInfoCard extends StatelessWidget {
  

  final String imageUrl;
  final String name;
  final String detail;

  const UserInfoCard({
    Key? key,
    required this.imageUrl,
    required this.name,
    required this.detail,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
          
            CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(imageUrl), 
              backgroundColor: Colors.grey[200], 
            ),
            
            const SizedBox(width: 16.0),

            Expanded(
              
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, 
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis, 
                  ),
                  const SizedBox(height: 4.0), 
                  Text(
                    detail,
                    style: TextStyle(
                      fontSize: 14.0,
                      color: Colors.grey[600],
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}