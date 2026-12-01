feature: Consulta del costo estimado
         Como usuario de obra
         Quiero consultar los costos estimados de cada alternativa
         Para comparar mis gastos

         Background:
           Given el catálogo de tarifas referenciales contiene:
             | MATERIAL | ALTERNATIVA           | Tarifa por m^3 |
             | Concreto | Reutilización en obra | 15.00          |
             | Concreto | Valorización en planta| 60.00          |
             | Concreto | Disposición final     | 80.00          |
             | Madera   | Reutilización en obra | 10.00          |
             | Madera   | Disposición final     | Sin tarifa     |
             | Cerámicos| Valorización en planta| Sin tarifa     |
             | Cerámicos| Disposición final     | Sin tarifa     |
------------------------------------------------------------------

Scenario Outline: Consulta existosa de costos estimados
         Given el usuario ha registrado volumen m^3 de concreto separado
         When solicita la comparación económica
         Then el sistema muestra S/ 
