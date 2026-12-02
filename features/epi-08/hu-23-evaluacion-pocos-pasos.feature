Feature: Evaluación en pocos pasos

  Como usuario de obra
  Quiero completar una evaluación rápidamente
  Para no interrumpir mis actividades

#--------------------------------------------------

  Scenario Outline: Evaluación dentro del tiempo establecido
    Given el usuario participa en un prueba de uso 
    And dispone de los datos necesarios del residuo
    And desde evaluar <volumen> m3 de "<material>"
    When completa el registro y obtiene la recomendación
    Then el proceso utiliza un máximo de cuatro pantallas
    And el tiempo trancurrido es inferior a 180 segundos

    Examples:
      | material | voluemn |
      | Concreto | 4       |
      | Ladrillo | 6       |
      | madera   | 2       |

#--------------------------------------------------

  Scenario Outline: Evaluación desde un dispostivo móvil
    Given el usuario realiza una prueba de uso desde un teléfono móvil
    And dispone de los datos de <volumen> m3 de "<material>"
    When completa el flujo hasta visualizar la recomendación
    Then el proceso utliza un máximo de cuatro pantallas
    And el tiempo transcurrido es inferior a 180 segundos

    Examples:
      | material  | volumen |
      | Metales   | 0.5     |
      | Concreto  | 3       |
      | Cerámicos | 2       |

#--------------------------------------------------

  Scenario Outline: Evaluación con datos obligatorios incompletos
    Given el usuario ha iniciado una evaluación
    And no ha completado el campo obligatorio "<campo>"
    When intenta continuar hacia la recomendación
    Then el sistema señala el campo pendiente
    And no presenta la evaluación como completada

    Examples:
      | campo            |
      | Tipo de material |
      | Cantidad         |
      | Estado físico    |
      | Separación       |
