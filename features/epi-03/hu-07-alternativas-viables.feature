Feature: Comparación de alternativas viables

  Como usuario de obra
  Quiero comparar alternativas viables
  Para decidir qué hacer con mis residuos

  Background:
    Given el catálogo de compatibilidad contiene:
      | Material  | Condición | Alternativas compatibles                                          |
      | Concreto  | Separado  | Reutilización en obra, Valorización en planta, Disposición final |
      | Madera    | Separado  | Reutilización en obra, Disposición final                         |
      | Cerámicos | Separado  | Valorización en planta, Disposición final                        |
      | Todos     | Mezclado  | Disposición final                                                |

#------------------------------------------------------------

  Scenario Outline: Alternativas de un residuo separado
    Given el usuario completó la evaluación de 4 m³ de "<material>" separado
    When el usuario consulta las alternativas
    Then el sistema muestra las alternativas "<alternativas>"
    And el sistema no muestra alternativas fuera de esa lista

    Examples:
      | material  | alternativas                                                     |
      | Concreto  | Reutilización en obra, Valorización en planta, Disposición final |
      | Madera    | Reutilización en obra, Disposición final                         |
      | Cerámicos | Valorización en planta, Disposición final                        |

#------------------------------------------------------------

  Scenario: Residuo mezclado con una sola alternativa
    Given el usuario completó la evaluación de 4 m³ de "Concreto" mezclado
    When el usuario consulta las alternativas
    Then el sistema muestra únicamente la alternativa "Disposición final"

#------------------------------------------------------------

  Scenario Outline: Consulta con datos obligatorios pendientes
    Given que la evaluación de "Concreto" no tiene registrado el dato "<dato_pendiente>"
    When el usuario consulta las alternativas
    Then el sistema señala "<dato_pendiente>" como dato pendiente
    And el sistema no muestra alternativas evaluadas

    Examples:
      | dato_pendiente          |
      | Cantidad                |
      | Estado físico           |
      | Condición de separación |
