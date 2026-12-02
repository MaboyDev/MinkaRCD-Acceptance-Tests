Feature: Acceso desde un teléfono Android

  Como contratista independiente
  Quiero utilizar la plataforma desde mi teléfono Android
  Para evaluar residuos  en la obra

#------------------------------------------------------------------

  Scenario Outline: Registro de residuos desde Android
    Given el contratista accede a MinkaRCD desde un navegador Android
    And la pantalla tiene un ancho de <ancho> píxeles 
    When abre el regitro de residuos
    Then el sistema adapta los campos y botones a la pantalla
    And no presenta desplazamiento horizontal

    Examples:
      | ancho |
      | 360   |
      | 412   |

#------------------------------------------------------------------
  
  Scenario: Consulta de resultados desde Android
    Given el contratista ha completado una evaluación desde un teléfono Android 
    When abre la comparación y la recomendación
    Then el sistema muestra ek contenido legible
    And los controles permanecen utilizables

#------------------------------------------------------------------

  Scenario Outline: Registro con espacio de pantalla reducido 
    Given el contratista utliza un teléfono Android
    And la pantlla tiene una orientación "<orientación>"
    And un área visible de <ancho> por <alto> píxeles
    When abre el formulario de registro
    Then los campos obligatorios permanecen visibles al recorrer el formulario

    Examples:
      | orientación | ancho | alto |
      | vertical    | 320   | 568  |
      | horizontal  | 568   | 320  |
