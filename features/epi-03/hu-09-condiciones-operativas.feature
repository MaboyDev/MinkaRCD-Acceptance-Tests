Feature: Condiciones operativas de las alternativas

  Como responsable de RCD
  Quiero conocer los requisitos de cada alternativa
  Para determinar si puedo aplicarla en mi obra

  Background:
    Given el catálogo de requisitos operativos contiene:
      | Alternativa           | Separación           | Espacio           | Personal   |
      | Valorización en planta| Por tipo de material | Acopio de 6 m²    | 1 operario |
      | Reutilización en obra | Por tipo de material | Acopio de 4 m²    | 2 operarios|
      | Disposición final     | No requerida         | (sin información) | 1 operario |
    And la responsable "Carla Mendoza Ríos" evaluó 6 m³ de "Concreto" separado

#------------------------------------------------------------

  Scenario: Requisitos de la valorización en planta
    When la responsable abre el detalle de "Valorización en planta"
    Then el sistema muestra la separación "Por tipo de material"
    And el sistema muestra el espacio "Acopio de 6 m²"
    And el sistema muestra el personal "1 operario"

#------------------------------------------------------------

  Scenario: Cambio de alternativa consultada
    Given la responsable revisa el detalle de "Valorización en planta"
    When la responsable selecciona "Reutilización en obra"
    Then el sistema muestra el espacio "Acopio de 4 m²"
    And el sistema muestra el personal "2 operarios"
    And el detalle ya no muestra los requisitos de "Valorización en planta"

#------------------------------------------------------------

  Scenario: Requisito operativo sin información
    When la responsable abre el detalle de "Disposición final"
    Then el sistema muestra el espacio como "No disponible"
    And el espacio no figura entre los requisitos confirmados
