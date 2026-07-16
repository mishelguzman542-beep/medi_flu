// 📍 lib/widgets/medicamento_card.dart

import 'package:flutter/material.dart';
import 'package:medicamentos_flutter/models/medicamento.dart';

class MedicamentoCard extends StatelessWidget {
  // ✅ Propiedades del widget
  final Medicamento medicamento;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  // ✅ Constructor
  const MedicamentoCard({
    super.key,
    required this.medicamento,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ==========================================
            // 1. CABECERA: Nombre + Botones de acción
            // ==========================================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      // 🟢 Icono del medicamento
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.medication,
                          color: Colors.green,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      // 📝 Nombre y descripción
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              medicamento.nombre,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            if (medicamento.descripcion.isNotEmpty)
                              Text(
                                medicamento.descripcion,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey.shade600,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // 🔹 Botones de acción (Editar / Eliminar)
                Row(
                  children: [
                    // ✏️ Botón Editar
                    IconButton(
                      icon: Icon(Icons.edit, color: Colors.blue.shade700),
                      onPressed: onEdit,
                      tooltip: 'Editar',
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.blue.shade50,
                      ),
                    ),
                    const SizedBox(width: 4),
                    // 🗑️ Botón Eliminar
                    IconButton(
                      icon: Icon(Icons.delete, color: Colors.red.shade700),
                      onPressed: onDelete,
                      tooltip: 'Eliminar',
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.red.shade50,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            
            const Divider(height: 24),
            
            // ==========================================
            // 2. INFORMACIÓN: Precio, Stock, Fecha
            // ==========================================
            Row(
              children: [
                // 💰 Precio
                Expanded(
                  child: _infoItem(
                    icon: Icons.attach_money,
                    label: 'Precio',
                    value: '\$${medicamento.precio.toStringAsFixed(2)}',
                    color: Colors.green,
                  ),
                ),
                // 📦 Stock
                Expanded(
                  child: _infoItem(
                    icon: Icons.inventory,
                    label: 'Stock',
                    value: medicamento.stock.toString(),
                    color: Colors.orange,
                  ),
                ),
                // 📅 Fecha de caducidad
                Expanded(
                  child: _infoItem(
                    icon: Icons.calendar_today,
                    label: 'Caduca',
                    value: medicamento.fechaFormateada,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // 3. WIDGET INTERNO: Info Item
  // ==========================================
  Widget _infoItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey.shade500,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade800,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}