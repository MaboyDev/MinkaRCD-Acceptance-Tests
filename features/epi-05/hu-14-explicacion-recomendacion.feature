# Archivo: features/epi-05/hu-14-explicacion-recomendacion.feature
@EPI-05 @HU-14
Feature: Explicación de la recomendación

  Como usuario de obra
  Quiero conocer los motivos de la recomendación
  Para tomar una decisión informada

#-----------------------------------------------------------------

  @normal @CA-01
  Scenario: Factores de una recomendación con costo
    Given el usuario evaluó 4 m³ de "Concreto" fragmentado separado
    And el sistema recomendó "Reutilización en obra" con costo de S/ 60.00
    When el usuario abre la explicación de la recomendación
    Then el sistema muestra los factores:
      | factor  | valor considerado                                      |
      | Estado  | Fragmentado, apto para relleno de zanjas               |
      | Volumen | 4 m³                                                   |
      | Costo   | S/ 60.00, menor que valorización en planta (S/ 240.00) |

#-----------------------------------------------------------------

  @alternativo @CA-02
  Scenario: Recomendación sin costo calculado
    Given el usuario evaluó 3 m³ de "Madera" contaminada separada
    And el sistema recomendó "Disposición final" sin tarifa registrada
    When el usuario abre la explicación de la recomendación
    Then el sistema muestra la advertencia "El costo de esta alternativa no fue calculado"
    And el costo no figura entre los factores de la recomendación

#-----------------------------------------------------------------

  @excepcional @CA-03
  Scenario: Explicación sin recomendación previa
    Given el residuo aún no tiene una recomendación
    When el usuario intenta abrir la explicación
    Then el sistema muestra el mensaje "Completa la evaluación para obtener un resultado"