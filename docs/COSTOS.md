# Estimacion de costos mensuales (USD) - Google Cloud
Precios oficiales leidos el 28/11/2026. Region Iowa (us-central1), 730 h/mes. Es una estimacion, no una cotizacion.

| Componente | Servicio | Cantidad | Rol | USD/mes |
| --- | --- | --- | --- | --- |
| Cluster | GKE Autopilot | 1 | Ejecuta la aplicacion | 0 (tarifa 73 cubierta por credito de 74,40) |
| Pods | GKE Autopilot | 3 por ambiente | Gateway y microservicio | 6 por ambiente |
| Base de datos | Cloud SQL SQL Server 2022 Express (1 vCPU, 3,75 GiB, 20 GiB) | 1 por instancia | Pacientes y turnos | 57 por instancia |
| Balanceador | Cloud Load Balancing | 1 (2 reglas; 6 para tres ambientes) | Entrada publica HTTPS | 18 (26 para tres) |
| Imagenes | Artifact Registry | 1 | Imagenes Docker | 0 (0,5 GB gratis) |
| Logs y metricas | Cloud Observability | 1 | Monitoreo | 0 (50 GiB gratis) |

Escenario A (un ambiente): ~81 USD/mes (243 en 90 dias). Escenario B (tres ambientes, 2 bases): ~157 USD/mes (470 en 90 dias, supera los 300 de credito).
Recomendado: un ambiente 1-2 semanas (~40 USD) y destruir con Terraform.

Sin verificar: otras regiones; minimos de recursos de Autopilot (si suben, ~30 USD por ambiente); precio del registro sobre el gratis; salida de datos, NAT, dominio y certificado; HA de Express en Cloud SQL (probablemente no); datos personales reales.
Express: max 10 GB por base y 1410 MB de memoria para el motor.
La cuenta de prueba no se factura mientras no se pase a cuenta paga (boton Activate): NO hacerlo.
