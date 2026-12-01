Feature: Comparación entre residuos separados y mezclados

  Como responsable de RCD
  Quiero comparar los costos de retirar residuos separados y mezclados
  Para justificar su clasificación

  Background:
    Given el catálogo de tarifas de retiro contiene:
      | Material  | Separado S/ por m³ | Mezclado S/ por m³ |
      | Ladrillo  | 60.00              | 95.00              |
      | Concreto  | 60.00              | 95.00              |
      | Madera    | 100.00             | 95.00              |
      | Metales   | 95.00              | 95.00              |
      | Cerámicos | 70.00              | Sin tarifa         |

#------------------------------------------------------------

  Scenario Outline: Ahorro por retiro separado
    Given la responsable ha evaluado <volumen> m³ de "<material>"
    When compara el retiro separado con el mezclado
    Then el sistema muestra un costo de S/ <separado> para el retiro separado
    And muestra un costo de S/ <mezclado> para el retiro mezclado
    And muestra un ahorro de S/ <diferencia> al separar

    Examples:
      | material | volumen | separado | mezclado | diferencia |
      | Ladrillo | 6       | 360.00   | 570.00   | 210.00     |
      | Concreto | 4       | 240.00   | 380.00   | 140.00     |
      | Concreto | 1       | 60.00    | 95.00    | 35.00      |

#------------------------------------------------------------

  Scenario Outline: Retiro separado sin ahorro
    Given la responsable ha evaluado <volumen> m³ de "<material>"
    When compara el retiro separado con el mezclado
    Then el sistema muestra "<resultado>"
    And no presenta un ahorro positivo

    Examples:
      | material | volumen | resultado                             |
      | Madera   | 2       | El retiro separado cuesta S/ 10.00 más |
      | Madera   | 5       | El retiro separado cuesta S/ 25.00 más |
      | Metales  | 3       | No existe diferencia de costo         |

#------------------------------------------------------------

  Scenario: Comparación sin tarifa de retiro mezclado
    Given la responsable ha evaluado 2 m³ de cerámicos
    When compara el retiro separado con el mezclado
    Then el sistema muestra "No hay datos suficientes para calcular la diferencia"
