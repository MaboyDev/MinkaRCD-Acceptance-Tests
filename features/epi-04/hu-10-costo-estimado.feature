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
         Given el usuario ha registrado <volumen> m^3 de concreto separado
         When solicita la comparación económica
         Then el sistema muestra S/ <reutilización >para reutilización en obra
         And muestra s/ <valorización> para valorización en planta
         And muestra S/ <disposición> para disposición final

         Examples:
             | Volumen | Reutilización | Valorización  | Disposición |
             | 0.5     | 7.50          | 30.00         | 40.00       |
             | 4       | 60.00         | 240.00        | 320.00      |
             | 12.75   | 191.25        | 765.00        | 1020.00     |
------------------------------------------------------------------

Scenario: Alternativa sin tarifa registrada
         Given el usuario ha registrado 3 m^3 de madera separada
         When solicita la comparación económica
         Then el sistema muestra S/ 30.00 para reutilización en obra
         And muestra "No disponible" para disposición final
         
------------------------------------------------------------------

Scenario: Ninguna alternativa con tarifa registrada
         Given el usuario ha registrado 2 m^3 de cerámicos separados
         When solicita la comparación económica
         Then el sistema muestra "No es posible estimar costos con la información disponible"
         And no muestra S/ 0.00 como estimado
           
