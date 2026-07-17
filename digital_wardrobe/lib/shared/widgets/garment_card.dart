import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../models/garment.dart';

class GarmentCard extends StatelessWidget {
  final Garment garment;
  final VoidCallback? onTap;

  const GarmentCard({super.key, required this.garment, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: garment.photoUrls.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: garment.photoUrls.first,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        placeholder: (_, _) => Container(color: const Color(0xFFF4F4F8)),
                        errorWidget: (_, _, _) => _placeholder(),
                      )
                    : _placeholder(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    garment.name,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFF1A1A2E)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      if (garment.colorHex != null)
                        Container(
                          width: 10, height: 10,
                          decoration: BoxDecoration(
                            color: Color(int.parse(garment.colorHex!.replaceFirst('#', '0xFF'))),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      if (garment.colorHex != null) const SizedBox(width: 4),
                      Text(garment.size ?? '', style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280))),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEDEAFD),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '${garment.wearCount}',
                          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Color(0xFF6C5CE7)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      color: const Color(0xFFF4F4F8),
      child: const Center(
        child: Icon(Icons.image_outlined, size: 32, color: Color(0xFFD1D5DB)),
      ),
    );
  }
}
