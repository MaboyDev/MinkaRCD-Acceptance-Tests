@EPI-05 @HU-13
Feature: ObtenciÃ³n de la recomendaciÃ³n principal

  Como usuario de obra
  Quiero recibir una alternativa recomendada
  Para decidir quÃ© hacer con mis residuos

  Background:
    Given la recomendaciÃ³n prioriza la reutilizaciÃ³n en obra
    And luego prioriza la valorizaciÃ³n en planta
    And por Ãºltimo considera la disposiciÃ³n final

#-----------------------------------------------------------------

  @normal @CA-01
  Scenario Outline: RecomendaciÃ³n entre varias alternativas
    Given el usuario completÃ³ la evaluaciÃ³n de 4 mÂ³ de "<material>" <estado> separado
    When el usuario solicita una recomendaciÃ³n
    Then el sistema destaca "<recomendada>" como alternativa principal
    And el sistema muestra las demÃ¡s alternativas como opciones secundarias

    Examples:
      | material  | estado      | recomendada            |
      | Concreto  | Fragmentado | ReutilizaciÃ³n en obra  |
      | Concreto  | Contaminado | ValorizaciÃ³n en planta |
      | CerÃ¡micos | Entero      | ValorizaciÃ³n en planta |

#-----------------------------------------------------------------

  @alternativo @CA-02
  Scenario: Ãšnica alternativa viable como principal
    Given el usuario completÃ³ la evaluaciÃ³n de 4 mÂ³ de "Concreto" mezclado
    When el usuario solicita una recomendaciÃ³n
    Then el sistema presenta "DisposiciÃ³n final" como alternativa principal

#-----------------------------------------------------------------

  @excepcional @CA-03
  Scenario Outline: EvaluaciÃ³n incompleta
    Given la evaluaciÃ³n de "Concreto" no tiene registrado el dato "<dato_pendiente>"
    When el usuario solicita una recomendaciÃ³n
    Then el sistema seÃ±ala "<dato_pendiente>" como dato pendiente
    And el sistema no emite una recomendaciÃ³n

    Examples:
      | dato_pendiente          |
      | Cantidad                |
      | CondiciÃ³n de separaciÃ³n |
