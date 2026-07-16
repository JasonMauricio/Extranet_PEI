import 'package:flutter/material.dart';

class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Datos estructurados: Incluye montos, fechas y estados
    final List<Map<String, dynamic>> pagos = [
      {"concepto": "Matrícula 2026", "monto": 350.00, "vencimiento": "15 Ene 2026", "estado": "Pagado"},
      {"concepto": "Pensión Marzo", "monto": 250.00, "vencimiento": "05 Mar 2026", "estado": "Pagado"},
      {"concepto": "Pensión Abril", "monto": 250.00, "vencimiento": "05 Abr 2026", "estado": "Pagado"},
      {"concepto": "Pensión Mayo", "monto": 250.00, "vencimiento": "05 May 2026", "estado": "Pagado"},
      {"concepto": "Pensión Junio", "monto": 250.00, "vencimiento": "05 Jun 2026", "estado": "Pendiente"},
      {"concepto": "Pensión Julio", "monto": 250.00, "vencimiento": "05 Jul 2026", "estado": "Pendiente"},
    ];

    // 2. Cálculo automático de la deuda total
    // Recorre la lista, filtra los pendientes y suma los montos
    final double deudaTotal = pagos
        .where((p) => p["estado"] == "Pendiente")
        .fold(0, (suma, item) => suma + item["monto"]);

    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),

      appBar: AppBar(
        title: const Text("Estado de Cuenta"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: Column(
        children: [
          // 3. Cabecera con el resumen de deuda
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 25, top: 10),
            decoration: const BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                const Text(
                  "Deuda Total Pendiente",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 5),
                Text(
                  "S/ ${deudaTotal.toStringAsFixed(2)}", // Muestra el total con 2 decimales
                  style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 15),
                ElevatedButton.icon(
                  onPressed: () {
                    // Acción simulada de pago total
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Redirigiendo a pasarela de pago...')),
                    );
                  },
                  icon: const Icon(Icons.payment, color: Colors.green),
                  label: const Text(
                    "Pagar Todo",
                    style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // 4. Lista de Pagos
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              itemCount: pagos.length,
              itemBuilder: (context, index) {
                final pago = pagos[index];
                final bool estaPagado = pago["estado"] == "Pagado";

                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Fila superior: Icono, Concepto y Estado
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: estaPagado ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                estaPagado ? Icons.receipt_long : Icons.warning_amber_rounded,
                                color: estaPagado ? Colors.green : Colors.orange,
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    pago["concepto"],
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "Vence: ${pago["vencimiento"]}",
                                    style: TextStyle(color: Colors.grey[600], fontSize: 13),
                                  ),
                                ],
                              ),
                            ),
                            
                            // Etiqueta visual de estado (Chip)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: estaPagado ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                pago["estado"],
                                style: TextStyle(
                                  color: estaPagado ? Colors.green : Colors.orange[800],
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        
                        const Divider(height: 25, thickness: 1, color: Colors.black12),
                        
                        // Fila inferior: Monto y botón de acción
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "S/ ${pago["monto"].toStringAsFixed(2)}",
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextButton(
                              onPressed: () {},
                              child: Text(
                                estaPagado ? "Ver Recibo" : "Pagar Ahora",
                                style: TextStyle(
                                  color: estaPagado ? Colors.blue : Colors.orange[800],
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}