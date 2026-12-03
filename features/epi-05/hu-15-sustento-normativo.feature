# Archivo: features/epi-05/hu-15-sustento-normativo.feature
@EPI-05 @HU-15
Feature: Consulta del sustento normativo

  Como responsable de RCD
  Quiero consultar el sustento normativo de una alternativa
  Para verificar su cumplimiento

  Background:
    Given el catálogo normativo contiene:
      | código     | alternativa            | norma                    | lineamiento                           |
      | REF-VAL-01 | Valorización en planta | DS N.° 002-2022-VIVIENDA | Valorización de RCD en planta         |
      | REF-DIS-01 | Disposición final      | DS N.° 002-2022-VIVIENDA | Disposición en escombrera autorizada  |
      | REF-DIS-02 | Disposición final      | DS N.° 002-2022-VIVIENDA | Transporte por operador autorizado    |

#-----------------------------------------------------------------

  @normal @CA-01
  Scenario: Sustento de la valorización en planta
    Given la alternativa recomendada es "Valorización en planta"
    When la responsable consulta el sustento normativo
    Then el sistema muestra el lineamiento "Valorización de RCD en planta"
    And el sistema muestra la referencia "REF-VAL-01" del "DS N.° 002-2022-VIVIENDA"

#-----------------------------------------------------------------

  @alternativo @CA-02
  Scenario: Alternativa con varias referencias
    Given la alternativa recomendada es "Disposición final"
    When la responsable consulta el sustento normativo
    Then el sistema muestra las referencias "REF-DIS-01" y "REF-DIS-02"

#-----------------------------------------------------------------

  @excepcional @CA-03
  Scenario: Alternativa sin referencia registrada
    Given la alternativa recomendada es "Reutilización en obra"
    When la responsable consulta el sustento normativo
    Then el sistema muestra el mensaje "No se dispone de una referencia normativa para esta alternativa"
    And el sistema no muestra referencias de otras alternativas