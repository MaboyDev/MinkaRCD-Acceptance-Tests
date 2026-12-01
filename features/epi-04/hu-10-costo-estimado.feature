feature: Consulta del costo estimado
         Como usuario de obra
         Quiero consultar los costos estimados de cada alternativa
         Para comparar mis gastos

         Background:
           Given el catálogo de tarifas referenciales contiene:
             | MATERIAL | ALTERNATIVA 
             | Concreto | Reutilización en obra
             | Concreto | Valorización en planta
             | Concreto | Disposición final
             | Madera   |
             | Madera   |
             | Cerámicos|
             | Cerámicos|
