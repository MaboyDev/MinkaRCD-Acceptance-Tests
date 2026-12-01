Feature: Estimación del ahorro o retorno

  Como contratista independiente
  Quiero conocer el ahorro estimado al separar materiales valorizables
  Para reducir mis costos

  Background:
  Given el catálogo de tarifas de retiro contiene:
  | Material  | Separado S/ por m³ | Mezclado S/ por m³ |
  | Ladrillo  | 60.00              | 95.00              |
  | Concreto  | 60.00              | 95.00              |
  | Madera    | 100.00             | 95.00              |
  | Metales   | 95.00              | 95.00              |
  | Cerámicos | 70.00              | Sin tarifa         |

  #------------------------------------------------------------

  Scenario Outline: Balance positivo por separación
    Given el contratista ha evaluado <volumen> m³ de "<material>"
    And ha registrado un costo de separación de S/ <separacion>
    And el retorno por venta del material es S/ <retorno>
    When solicita estimar el ahorro
    Then el sistema muestra "Ahorro estimado: S/ <balance>"
    And muestra los valores utilizados en el cálculo

    Examples:
        | material | volumen | separacion | retorno | balance |
        | Ladrillo | 6       | 75.00      | 0.00    | 135.00  |
        | Concreto | 4       | 50.00      | 0.00    | 90.00   |
        | Metales  | 0.5     | 10.00      | 200.00  | 190.00  |
                                                                                                      
   #------------------------------------------------------------
                                                                                                      
   Scenario Outline: Balance nulo o negativo
      Given el contratista ha evaluado <volumen> m³ de "<material>"
      And ha registrado un costo de separación de S/ <separacion>
      And el retorno por venta del material es S/ 0.00
      When consulta el balance económico
      Then el sistema muestra "<resultado>"
      And no presenta el resultado como ganancia
                                                                                                                                
      Examples:
         | material | volumen | separacion | resultado                   |
         | Concreto | 1       | 35.00      | Ahorro nulo: S/ 0.00        |
         | Concreto | 1       | 50.00      | Pérdida estimada: S/ -15.00 |
         | Madera   | 2       | 25.00      | Pérdida estimada: S/ -35.00 |
                                                                                                                                                            
  #------------------------------------------------------------
                                                                                                                                                            
  Scenario Outline: Balance sin datos suficientes
    Given el contratista ha evaluado 2 m³ de "<material>"
    And la evaluación no tiene el dato "<dato_faltante>"
    When solicita estimar el ahorro
    Then el sistema muestra "El ahorro no puede calcularse con la información disponible"
                                                                                                                                                                              
     Examples:
          | material  | dato_faltante             |
          | Concreto  | Costo de separación       |
          | Cerámicos | Tarifa de retiro mezclado |
                                                                                                                                                                                                    
