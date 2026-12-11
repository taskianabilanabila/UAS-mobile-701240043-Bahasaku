import 'package:flutter/material.dart';
import '../models/kosakata_model.dart';

class KosakataCard extends StatelessWidget {
  final Kosakata item;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final bool showActions;

  const KosakataCard({
    super.key,
    required this.item,
    this.onEdit,
    this.onDelete,
    this.showActions = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: const Color(0xFFFFF7FC),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0xFFF3D9EB)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(item.kata,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF713B83),
                      )),
                ),
                if (showActions) ...[
                  IconButton(
                    tooltip: 'Edit',
                    onPressed: onEdit,
                    icon: const Icon(Icons.edit_outlined, color: Color(0xFF9B59B6)),
                  ),
                  IconButton(
                    tooltip: 'Hapus',
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                  ),
                ],
              ],
            ),
            Text(item.arti, style: const TextStyle(fontSize: 15)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              children: [
                Chip(
                  label: Text(item.kategori),
                  backgroundColor: const Color(0xFFF1E2FA),
                  visualDensity: VisualDensity.compact,
                  side: BorderSide.none,
                ),
              ],
            ),
            if (item.contoh.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text('Contoh: ${item.contoh}',
                  style: const TextStyle(color: Colors.black54, fontStyle: FontStyle.italic)),
            ],
          ],
        ),
      ),
    );
  }
}
