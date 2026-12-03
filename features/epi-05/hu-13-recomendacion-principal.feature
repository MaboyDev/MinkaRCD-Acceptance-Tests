# Archivo: features/epi-05/hu-13-recomendacion-principal.feature
@EPI-05 @HU-13
Feature: Obtención de la recomendación principal

  Como usuario de obra
  Quiero recibir una alternativa recomendada
  Para decidir qué hacer con mis residuos

  Background:
    Given la recomendación prioriza la reutilización en obra
    And luego prioriza la valorización en planta
    And por último considera la disposición final

#-----------------------------------------------------------------

  @normal @CA-01
  Scenario Outline: Recomendación entre varias alternativas
    Given el usuario completó la evaluación de 4 m³ de "<material>" <estado> separado
    When el usuario solicita una recomendación
    Then el sistema destaca "<recomendada>" como alternativa principal
    And el sistema muestra las demás alternativas como opciones secundarias

    Examples:
      | material  | estado      | recomendada            |
      | Concreto  | Fragmentado | Reutilización en obra  |
      | Concreto  | Contaminado | Valorización en planta |
      | Cerámicos | Entero      | Valorización en planta |

#-----------------------------------------------------------------

  @alternativo @CA-02
  Scenario: Única alternativa viable como principal
    Given el usuario completó la evaluación de 4 m³ de "Concreto" mezclado
    When el usuario solicita una recomendación
    Then el sistema presenta "Disposición final" como alternativa principal

#-----------------------------------------------------------------

  @excepcional @CA-03
  Scenario Outline: Evaluación incompleta
    Given la evaluación de "Concreto" no tiene registrado el dato "<dato_pendiente>"
    When el usuario solicita una recomendación
    Then el sistema señala "<dato_pendiente>" como dato pendiente
    And el sistema no emite una recomendación

    Examples:
      | dato_pendiente          |
      | Cantidad                |
      | Condición de separación |