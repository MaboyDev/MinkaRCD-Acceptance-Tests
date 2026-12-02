Feature: Registro del estado y la separación

 Como responsable del RCD
 Quiero registrar el estado y la separación del material
 Para conocer sus posibilidades de aprovechamiento

Background: 
  Given la responsable "Carla Mendoza Rios" caracterizada 6 m^3 de "Ladrillo"
  And la caracterización corresponde a la obra "Edificio Los Sauces"

#---------------------------------------------------------------------

 Scenario Outline: Residuo separado caracterizado
  When la responsable selecciona el estado físico "<estado>"
  And marca la condición "Separado"
  And presiona "Finalizar caracterización"
  Then la evaluación registra el estado "<estado>"
  And la evaluación registra la condición "Separado"

 Examples:
  | estado      |
  | Entero      |
  | Fragmentado |
  | Contaminado |

#---------------------------------------------------------------------
  Scenario: Residuo mezclado caracterizado
   When la responsable selecciona el estado físico "Fragmentado"
   And marca la condición "Mezclado"
   And presiona "Finalizar caracterización"
   Then la evaluación registra la condición "Mezclado"
   And la condición "Mezclado" forma parte de los datos de la evaluación

#---------------------------------------------------------------------
   Scenario: Caracterización sin condición de separación
    Given la responsable seleccionó el estado físico "Entero"
    And no ha indicado la condición de separación
    When presiona "Finalizar caracterización"
    Then el sistema muestra el mensaje "Indica si el residuo está separado o mezclado"
    And la caracterización permanece sin finalizar
