import 'package:flutter/material.dart';

Widget buildActionButton(IconData data, String value)
{
 return Container(
 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
 decoration: BoxDecoration(
   color: Colors.grey.shade100,
   borderRadius: BorderRadius.circular(20),
 ),
 child: Row(
   children: [
     Icon(data, size: 20, color: Colors.black),
     const SizedBox(width: 6),
     Text(
       value,
       style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
     ),
   ],
 ),
 );
}

Widget suggestedVideo(
Color color, 
String title,
String logoUrl,
String thumbnailUrl,)
{
  return Padding(padding: EdgeInsets.only(bottom: 12),
   child: Column(
     children: [
       Container(
       height: 220, 
       width: double.infinity, 
        decoration: BoxDecoration(
         color: color,
         borderRadius: BorderRadius.circular(12),
         image: DecorationImage(
           image: NetworkImage(thumbnailUrl),
           fit: BoxFit.cover,
         ),
       ), 
       ),
       const SizedBox(height: 8),

       Row(
       children: [
        CircleAvatar(
          radius: 20,
          backgroundImage: NetworkImage(logoUrl),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              "1M views • 1 day ago",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),)
       ],
       ),
     ],
   ),
 );
}

