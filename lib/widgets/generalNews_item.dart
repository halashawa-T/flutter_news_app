import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
class GeneralItem extends StatefulWidget{
  final int trim;
  final String id;
  final String imagePath;
  final String description;
  const GeneralItem({super.key, required this.id, required this.imagePath, required this.description, this.trim =2});

  @override
  State<GeneralItem> createState() => _GeneralItemState();
}

class _GeneralItemState extends State<GeneralItem> {
  bool isExpanded =false;
  @override
  Widget build(BuildContext context) {

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 6,
          )
        ],
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: CachedNetworkImage(
              imageUrl: widget.imagePath,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,

              placeholder: (context, url) => Container(
                height: 200,
                color: Colors.grey[300],
                child: const Center(
                  child: Icon(Icons.image, size: 40),
                ),
              ),

              errorWidget: (context, url, error) => Container(
                height: 200,
                color: Colors.grey[300],
                child: const Center(
                  child: Icon(Icons.cancel, size: 40),
                ),
              ),
            )
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [



                const SizedBox(height: 6),

                InkWell(
                  onTap:(){
                    setState(() {
                      isExpanded=!isExpanded;
                    });
                  },

                  child: Text(
                    widget.description,
                    maxLines: isExpanded? null : widget.trim,
                    overflow:isExpanded? TextOverflow.visible :  TextOverflow.ellipsis ,


                    style: const TextStyle(color: Colors.grey,height:2.5),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}