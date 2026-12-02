Feature: Consulta de usos de reutilización

  Como contratista independiente
  Quiero consultar posibles usos de reutilización
  Para aprovechar los materiales en mi obra

  Background:
    Given el catálogo de reutilización contiene:
      | Material | Estado      | Usos                                     | Condición de uso                   |
      | Concreto | Fragmentado | Relleno de zanjas, Base para veredas      | Libre de yeso, madera y plástico   |
      | Madera   | Entero      | Encofrado provisional, Tarimas de acopio  | Sin clavos expuestos ni humedad    |
      | Ladrillo | Entero      | Muros no portantes, Cercos provisionales | Piezas sin fisuras                 |

#------------------------------------------------------------

  Scenario: Usos del concreto fragmentado
    Given el contratista evaluó 4 m³ de "Concreto" en estado "Fragmentado"
    When el contratista consulta los usos de reutilización
    Then el sistema muestra los usos "Relleno de zanjas" y "Base para veredas"
    And el sistema muestra la condición "Libre de yeso, madera y plástico"

#------------------------------------------------------------

  Scenario Outline: Usos según el material registrado
    Given el contratista evaluó 2 m³ de "<material>" en estado "Entero"
    When el contratista consulta los usos de reutilización
    Then el sistema muestra los usos "<usos>"

    Examples:
      | material | usos                                     |
      | Madera   | Encofrado provisional, Tarimas de acopio  |
      | Ladrillo | Muros no portantes, Cercos provisionales |

#------------------------------------------------------------

  Scenario Outline: Material sin usos aplicables
    Given el contratista evaluó 3 m³ de "<material>" en estado "Contaminado"
    When el contratista consulta los usos de reutilización
    Then el sistema muestra el mensaje "No existen usos aplicables a las características ingresadas"

    Examples:
      | material |
      | Concreto |
      | Madera   |
