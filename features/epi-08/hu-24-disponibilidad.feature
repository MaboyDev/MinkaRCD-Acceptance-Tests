Feature: Disponibilidad durante el horario de obra

  Como usuario de obra
  Quiero acceder a la plataforma durante mi jornada laboral
  Para gestionar residuos cuando lo necesite

#---------------------------------------------------------------

  Scenario Outline: Cumplimiento de la disponibilidad mensual
    Given existe un horario de obra acordado
    And el registro mensual de monitoreo contiene <total> horas de trabajo
    And se registraron <interrupcion> horas de indisponibilidad dentro del horario
    When se calcula la disponibilidad mensual
    When la disponibilidad mensual
    Then la disponibilidad mensual
    Then la disponibilidad calculada es de <disponibilidad> %
    And se verifica el cumplimiento del requisito de disponibilidad

    Examples:
      | total | interrupcion | disponibilidad |
      | 200   | 0            | 100.00         |
      | 200   | 0.5          | 99.75          |
      | 200   | 1            | 99.50          |

#---------------------------------------------------------------

  Scenario Outline: Interrupciones fuera del horario de obra
    Given el registro mensual contiene 200 horas de trabajo
    And se registraron <dentro> horas de interrupción dentro del horario
    And se registraron <fuera> horas de interrupción fuera del horario
    When se calcula la disponibilidad mensual
    Then el cálculo excluye las interrupciones fuera del horario de obra
    And la disponibilidad calculada es de <disponibilidad> %

    Examples:
      | dentro | fuera | disponibilidad |
      | 0      | 3     | 100.00         |
      | 0.5    | 4     | 99.75          |
      | 1      | 5     | 99.50          | 

#---------------------------------------------------------------

  Scenario Outline: Incumplimiento de la disponibilidad mínima
    Given el registro mensual contiene 200 horas de trabajo
    And se registraron <interrupcion> horas de indisponibilidad dentro del horario
    When se calcula la disponibilidad mensual
    Then la disponibilidad calculada es de <disponibilidad> %
    And se identifica el incumplimiento del requisito de disponibilidad

    Examples:
      | interrupcion | disponibilidad |
      | 2            | 99.00          |
      | 4            | 98.00          |
      | 10           | 95.00          | 
