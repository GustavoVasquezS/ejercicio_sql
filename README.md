# Actividad 4 - Finanzas Personales

Para ordenar mis finanzas, cargué la información de deudas en una tabla SQL llamada `finanzas_personales`, donde registré a cada persona con cuánto me debe, cuánto le debo, y en cuántas cuotas está pactado cada pago.

Las consultas SQL de todas las preguntas están disponibles en el archivo [respuestas.sql](respuestas.sql).

---

## Tabla inicial

La tabla se crea y carga con los datos desde `actividad4.sql`.

![Tabla inicial](capturas/creacion_tabla_0.png)

---

## 1. ¿A quién(es) le debo más dinero y cuánto?

Busco el mayor valor en la columna `le_debo` y muestro a quién pertenece.

Le debo más a **vicios varios**, con **$35.000**.

![Solicitud 1](capturas/solicitud_1.png)

---

## 2. ¿Quién(es) me debe(n) más dinero y cuánto?

Busco el mayor valor en la columna `me_debe` y muestro quién es.

Me debe más **compañero trabajo**, con **$50.000**.

![Solicitud 2](capturas/solicitud_2.png)

---

## 3. ¿Cuánto dinero debo en total?

Sumo todos los valores de `le_debo` para obtener el total de mis deudas.

Debo en total **$75.000**.

![Solicitud 3](capturas/solicitud_3.png)

---

## 4. ¿Cuánto dinero debo en promedio?

Calculo el promedio de `le_debo` considerando solo a quienes efectivamente les debo algo.

En promedio debo **$15.000** por persona.

![Solicitud 4](capturas/solicitud_4.png)

---

## 5. ¿Cuántos meses demoraría en saldar la deuda pagando máximo una cuota al mes?

Sumo todas las cuotas pactadas. Como pago una por mes, ese total equivale a los meses que necesito.

**Respuesta estándar:** 42 meses.

![Solicitud 5 estándar](capturas/solicitud_5_estandar.png)

**Respuesta experta:** 3 años y 6 meses.

![Solicitud 5 experta](capturas/solicitud_5_experta.png)

---

## 6. Si cobro todo lo que me deben y lo uso para pagar mi deuda, ¿cuánto queda y cuánto pago mensualmente?

Lo que me deben en total es $60.000. Si lo resto a mi deuda de $75.000, me quedan $15.000 por pagar. Dividido en las 42 cuotas ya acordadas, me da la cuota mensual.

La nueva deuda sería **$15.000** y debería pagar **$357 mensual**.

![Solicitud 6](capturas/solicitud_6.png)

---

## 7. Insertar nuevo registro: mi pareja

Me acordé de que le debo **$50.000** a mi pareja, pactado en 1 cuota. Lo agrego a la tabla.

![Solicitud 7](capturas/solicitud_7.png)

---

## 8. ¿Cuánto tendré que pagar este mes en total?

Sumo la cuota mensual de cada deuda (le_debo dividido en cuotas_pagar) para saber cuánto debo pagar este mes en total.

Este mes debo pagar **$74.500**.

![Solicitud 8](capturas/solicitud_8.png)

---

## 9. La señora del almacén me dio 13 cuotas

La dueña del almacén de la esquina me permitió pagar en 13 cuotas en vez de 2. Actualizo ese registro en la tabla.

![Solicitud 9](capturas/solicitud_9.png)

---

## 10. ¿Cuánto tendré que pagar este mes ahora con el ajuste del almacén?

Con el cambio de cuotas del almacén, la cuota mensual de esa deuda baja considerablemente.

Este mes debo pagar **$69.000**.

![Solicitud 10](capturas/solicitud_10.png)
